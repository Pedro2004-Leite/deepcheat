# DeepSeek + Claude Code

Proxy local que permite usar o Claude Code CLI com o DeepSeek como modelo.

## Pré-requisitos

- Windows 10/11
- [uv](https://docs.astral.sh/uv/getting-started/installation/) instalado e no PATH
- [Claude Code CLI](https://docs.anthropic.com/en/docs/claude-code) instalado (`npm install -g @anthropic-ai/claude-code`)
- API key do [DeepSeek](https://platform.deepseek.com/api_keys)

## Setup (uma vez)

Clona este repositório para `C:\DeepSeek`:

```powershell
git clone <url-deste-repo> C:\DeepSeek
cd C:\DeepSeek
```

Corre o script de setup como Administrador no PowerShell:

```powershell
.\setup.ps1
```

O script vai:
1. Clonar o `free-claude-code` para `C:\DeepSeek\free-claude-code`
2. Aplicar as correções ao provider DeepSeek
3. Instalar todas as dependências

Quando terminar, abre `http://127.0.0.1:8082/admin`, cola a tua **DeepSeek API key** e define:

```
MODEL = deepseek/deepseek-chat
```

Clica **Validate** → **Apply**.

## Fluxo de uso

### Janela 1 — Servidor (fica sempre aberta)

```
C:\DeepSeek\server.bat
```

Deixa esta janela aberta enquanto trabalhas. O servidor tem de estar ativo para o Claude Code funcionar.

### Janela 2 — Claude Code (por projeto)

```
C:\DeepSeek\ds.bat C:\MeusProjetos\ProjetoA
```

Abre uma janela por projeto. O argumento é o caminho da pasta do projeto.

Para correr sem confirmações de permissões (modo autónomo):

```
C:\DeepSeek\dsy.bat C:\MeusProjetos\ProjetoA
```
