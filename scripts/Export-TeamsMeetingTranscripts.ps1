# Link completo da reunião recorrente do Teams
$JoinWebUrl = "COLE_AQUI_O_LINK_DA_REUNIAO"

# Pasta onde as transcrições serão gravadas
$OutputDirectory = "C:\Temp\TranscricoesTeams"

# Cria a pasta, caso ainda não exista
New-Item `
    -ItemType Directory `
    -Path $OutputDirectory `
    -Force | Out-Null

# Autenticação no Microsoft Graph
Connect-MgGraph -Scopes `
    "OnlineMeetings.Read",
"OnlineMeetingTranscript.Read.All"

# Codifica o filtro contendo o link da reunião
$Filter = [System.Uri]::EscapeDataString(
    "JoinWebUrl eq '$JoinWebUrl'"
)

# Localiza o OnlineMeeting por meio do link
$MeetingUri = "https://graph.microsoft.com/v1.0/me/onlineMeetings?`$filter=$Filter"

$MeetingResponse = Invoke-MgGraphRequest `
    -Method GET `
    -Uri $MeetingUri

$Meeting = @($MeetingResponse.value) | Select-Object -First 1

if (-not $Meeting) {
    throw "A reunião não foi encontrada. Verifique o link e confirme se ela está no seu calendário."
}

Write-Host "Reunião encontrada: $($Meeting.subject)"
Write-Host "Obtendo transcrições..."

# Lista todas as transcrições associadas à reunião
$NextLink = "https://graph.microsoft.com/v1.0/me/onlineMeetings/$($Meeting.id)/transcripts?`$top=100"

$Transcripts = @()

do {
    $Response = Invoke-MgGraphRequest `
        -Method GET `
        -Uri $NextLink

    $Transcripts += @($Response.value)
    $NextLink = $Response.'@odata.nextLink'

} while ($NextLink)

if ($Transcripts.Count -eq 0) {
    Write-Warning "Nenhuma transcrição foi encontrada para essa reunião."
    return
}

# Faz o download de cada transcrição no formato VTT
$Counter = 1

foreach ($Transcript in $Transcripts) {

    $CreatedDate = ([datetime]$Transcript.createdDateTime).ToLocalTime()
    $DateName = $CreatedDate.ToString("yyyy-MM-dd_HH-mm-ss")

    $FileName = "Transcricao_{0}_{1:D3}.vtt" -f $DateName, $Counter
    $OutputFile = Join-Path $OutputDirectory $FileName

    Write-Host "Baixando: $FileName"

    Invoke-MgGraphRequest `
        -Method GET `
        -Uri $Transcript.transcriptContentUrl `
        -Headers @{
        Accept = "text/vtt"
    } `
        -OutputFilePath $OutputFile

    $Counter++
}

Write-Host ""
Write-Host "$($Transcripts.Count) transcrição(ões) baixada(s)."
Write-Host "Pasta: $OutputDirectory"