# Teams Transcript Exporter

Script PowerShell para localizar uma reunião recorrente do Microsoft Teams e baixar suas transcrições por meio da Microsoft Graph API.

## Funcionalidades

- Localiza uma reunião do Microsoft Teams pelo link de participação.
- Lista as transcrições disponíveis para a reunião.
- Baixa todas as transcrições encontradas.
- Salva os arquivos no formato WebVTT (`.vtt`).
- Organiza os arquivos utilizando a data e o horário da transcrição.
- Suporta paginação da Microsoft Graph API.
- Cria automaticamente o diretório de saída.

## Estrutura do projeto

```text
teams-transcript-exporter/
├── README.md
├── LICENSE
├── .gitignore
└── scripts/
    └── Export-TeamsMeetingTranscripts.ps1
```

## Requisitos

- Windows PowerShell 5.1 ou PowerShell 7 ou superior.
- Conta Microsoft 365 com acesso à reunião.
- Permissão para acessar as transcrições da reunião.
- Módulo `Microsoft.Graph.Authentication`.
- Consentimento para as permissões necessárias da Microsoft Graph.

## Instalação

Clone o repositório:

```bash
git clone https://github.com/SEU-USUARIO/teams-transcript-exporter.git
cd teams-transcript-exporter
```

Instale o módulo de autenticação da Microsoft Graph:

```powershell
Install-Module Microsoft.Graph.Authentication -Scope CurrentUser
```

Caso o módulo já esteja instalado, atualize-o com:

```powershell
Update-Module Microsoft.Graph.Authentication
```

## Configuração

Abra o arquivo:

```text
scripts/Export-TeamsMeetingTranscripts.ps1
```

Informe o link completo da reunião recorrente na variável `$JoinWebUrl`:

```powershell
$JoinWebUrl = "COLE_AQUI_O_LINK_DA_REUNIAO"
```

Defina também o diretório em que as transcrições serão armazenadas:

```powershell
$OutputDirectory = "C:\Temp\TranscricoesTeams"
```

Não armazene links de reuniões, tokens, credenciais ou informações sensíveis diretamente no repositório.

## Execução

Execute o PowerShell e acesse o diretório do projeto:

```powershell
cd C:\Projetos\teams-transcript-exporter
```

Execute o script:

```powershell
.\scripts\Export-TeamsMeetingTranscripts.ps1
```

Caso a execução de scripts esteja bloqueada no computador, utilize temporariamente:

```powershell
Set-ExecutionPolicy -ExecutionPolicy Bypass -Scope Process
```

## Autenticação

Durante a execução, será aberta uma janela para autenticação na conta Microsoft 365.

O script solicita as seguintes permissões:

```text
OnlineMeetings.Read
OnlineMeetingTranscript.Read.All
```

Dependendo das políticas do Microsoft 365 da organização, poderá ser necessário que um administrador conceda consentimento para essas permissões.

## Arquivos gerados

As transcrições serão salvas no formato `.vtt`, utilizando o seguinte padrão:

```text
Transcricao_2026-07-15_14-30-00_001.vtt
Transcricao_2026-07-22_14-30-00_002.vtt
Transcricao_2026-07-29_14-30-00_003.vtt
```

## Segurança

Não envie para o Git:

- Links reais de reuniões.
- Tokens de acesso.
- Segredos de aplicação.
- Certificados.
- Credenciais.
- Transcrições baixadas.
- Arquivos de configuração locais.
- Dados pessoais ou informações institucionais.

As transcrições podem conter informações confidenciais. Armazene os arquivos em um diretório protegido e siga as políticas de segurança e retenção de dados da organização.

## Limitações

- Apenas transcrições já geradas e disponíveis no Microsoft Teams poderão ser baixadas.
- O usuário autenticado precisa ter permissão para acessar a reunião e suas transcrições.
- Reuniões recriadas podem possuir links e identificadores diferentes.
- Caso o link da série recorrente tenha mudado, o script deverá ser executado para cada link.
- Políticas administrativas do Microsoft Teams ou Microsoft Graph podem impedir o acesso.
- O script não inicia nem gera novas transcrições.

## Roadmap

- Receber o link da reunião por parâmetro.
- Receber o diretório de saída por parâmetro.
- Converter arquivos `.vtt` para `.txt`.
- Exportar metadados para CSV ou JSON.
- Filtrar transcrições por período.
- Baixar transcrições de todas as reuniões organizadas pelo usuário.
- Implementar autenticação por aplicação.
- Criar logs de execução.
- Evitar downloads duplicados.
- Adicionar suporte para execução agendada.

## Licença

Este projeto pode ser distribuído sob a licença MIT.

## Aviso

Este projeto não é um produto oficial da Microsoft.

Microsoft, Microsoft Teams, Microsoft 365 e Microsoft Graph são marcas registradas de seus respectivos proprietários.
