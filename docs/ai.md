# AI no Neovim — Guia de Configuração

O arquivo `lua/plugins/ai.lua` suporta dois cenários, alternados por
comentar/descomentar blocos.

## Cenários

### Computador pessoal (padrão)

| Funcionalidade       | Plugin    | Provider  |
| -------------------- | --------- | --------- |
| Inline autocomplete  | Supermaven| —         |
| Chat                 | Avante    | Claude    |

**Pré-requisitos:**

1. Criar conta e adicionar créditos em https://console.anthropic.com
2. Gerar uma API key em https://console.anthropic.com/settings/keys
3. Exportar a variável de ambiente:

```sh
# ~/.zshrc ou ~/.bashrc
export ANTHROPIC_API_KEY="sk-ant-..."
```

> **Nota:** A assinatura do Claude Pro (claude.ai) **não** fornece API key.
> É necessário ter créditos na Anthropic API separadamente.

**No arquivo `lua/plugins/ai.lua`:**
- Bloco PESSOAL (Supermaven): **descomentado** ✓
- Bloco TRABALHO (Copilot): **comentado** ✓

### Computador do trabalho

| Funcionalidade       | Plugin      | Provider  |
| -------------------- | ----------- | --------- |
| Inline autocomplete  | Copilot.vim | GitHub    |
| Chat                 | Avante      | Copilot   |

**Pré-requisitos:**

1. Ter acesso ao GitHub Copilot (fornecido pela empresa)
2. Autenticar com `:Copilot auth` no Neovim

**No arquivo `lua/plugins/ai.lua`:**
- Bloco PESSOAL (Supermaven): **comentar**
- Bloco TRABALHO (Copilot): **descomentar**

Não é necessário configurar variáveis de ambiente. O Avante detecta
automaticamente a ausência de `ANTHROPIC_API_KEY` e usa Copilot como provider.

## Keymaps

| Keymap       | Modo          | Ação                                    |
| ------------ | ------------- | --------------------------------------- |
| `<C-j>`      | Insert        | Aceitar sugestão inline                 |
| `<C-]>`      | Insert        | Dispensar sugestão inline               |
| `<C-k>`      | Insert        | Aceitar próxima palavra (só Supermaven) |
| `<leader>aa` | Normal/Visual | Toggle chat Avante                      |

## Verificação

1. Abrir Neovim e rodar `:Lazy` — verificar que os plugins instalaram sem erro
2. Entrar em insert mode e digitar código — sugestões devem aparecer em ghost-text
3. `<C-j>` aceita a sugestão
4. `<leader>aa` abre o chat
5. Selecionar código em visual mode + `<leader>aa` envia o contexto para o chat

### Verificação específica por cenário

**Pessoal:**
- `:SupermavenStatus` — deve estar ativo

**Trabalho:**
- `:Copilot status` — deve estar autenticado
