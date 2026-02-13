# Neovim Config - Plugins, Keymaps e Funcionalidades

> Leader key: `<Space>`

---

## Keymaps Globais (config/keymaps.lua)

### Movimentacao e Edicao

| Keymap | Modo | Acao |
|---|---|---|
| `<leader><leader>` | n | Recarregar config (`:so`) |
| `J` | v | Mover linhas selecionadas para baixo |
| `K` | v | Mover linhas selecionadas para cima |
| `J` | n | Juntar linhas mantendo cursor no lugar |
| `<C-d>` | n | Page down com cursor centralizado |
| `<C-u>` | n | Page up com cursor centralizado |
| `n` / `N` | n | Busca com cursor centralizado |
| `<` / `>` | v | Indentar mantendo selecao |
| `x` | n | Deletar caractere sem registrar no clipboard |
| `Q` | n | Desabilitado (ex mode) |
| `<C-c>` | i | Escape |
| `<C-c>` | n | Limpar highlight de busca |

### Clipboard

| Keymap | Modo | Acao |
|---|---|---|
| `<leader>p` | x | Colar sem sobrescrever clipboard |
| `p` | v | Colar sem perder clipboard |
| `<leader>Y` | n | Yank para clipboard do sistema |
| `<leader>d` | n, v | Deletar sem afetar clipboard |

### Busca e Substituicao

| Keymap | Modo | Acao |
|---|---|---|
| `<leader>s` | n | Substituir palavra sob cursor no arquivo inteiro |
| `<leader>s` | v | Substituir selecao no arquivo inteiro |

### Tabs

| Keymap | Modo | Acao |
|---|---|---|
| `<leader>to` | n | Nova tab |
| `<leader>tx` | n | Fechar tab atual |
| `<leader>tn` | n | Proxima tab |
| `<leader>tp` | n | Tab anterior |
| `<leader>tf` | n | Abrir arquivo atual em nova tab |

### Splits

| Keymap | Modo | Acao |
|---|---|---|
| `<leader>sv` | n | Split vertical |
| `<leader>sh` | n | Split horizontal |
| `<leader>se` | n | Igualar tamanho dos splits |
| `<leader>sx` | n | Fechar split atual |

### Outros

| Keymap | Modo | Acao |
|---|---|---|
| `<leader>fp` | n | Copiar path do arquivo para clipboard |
| `<leader>x` | n | Tornar arquivo executavel (`chmod +x`) |
| `<leader>lx` | n | Toggle visibilidade de diagnosticos LSP |
| `<C-f>` | n | Novo tmux session (tmux-sessionizer) |

### Temas (atalhos rapidos)

| Keymap | Tema |
|---|---|
| `<leader>th` | Seletor de temas (com autocomplete) |
| `<leader>t1` | Tokyonight |
| `<leader>t2` | Dracula |
| `<leader>t3` | Gruvbox |
| `<leader>t4` | Nord |
| `<leader>t5` | Catppuccin |
| `<leader>t6` | Everforest |
| `<leader>t7` | Kanagawa |
| `<leader>t8` | OneDark |
| `<leader>t9` | Nightfox |
| `<leader>t0` | Moonlight |

**Comandos:** `:Theme <nome>`, `:ThemeList`

---

## Plugins

### stevearc/oil.nvim - File Explorer

Explorador de arquivos estilo buffer. Editar arquivos = operacoes no filesystem.

| Keymap | Modo | Acao |
|---|---|---|
| `-` | n | Abrir diretorio pai |
| `<leader>-` | n | Toggle Oil em janela flutuante |

Keymaps dentro do Oil:
- `<M-h>` - Abrir em split horizontal
- `q` - Fechar Oil

**Config:** `delete_to_trash = true`, `show_hidden = true`

---

### nvim-telescope/telescope.nvim - Fuzzy Finder

Busca fuzzy para arquivos, texto e buffers.

| Keymap | Modo | Acao |
|---|---|---|
| `<leader>ff` | n | Buscar arquivos |
| `<leader>fg` | n | Live grep (busca em conteudo) |
| `<leader>fb` | n | Listar buffers abertos |

---

### folke/snacks.nvim - Utilitarios

Colecao de utilitarios: lazygit, picker, dashboard, renomear arquivos.

| Keymap | Modo | Acao |
|---|---|---|
| `<leader>lg` | n | Abrir Lazygit |
| `<leader>gl` | n | Lazygit logs |
| `<leader>rN` | n | Renomear arquivo atual |
| `<leader>dB` | n | Deletar/fechar buffer (com confirmacao) |
| `<leader>pc` | n | Buscar arquivos de config |
| `<leader>ps` | n | Grep por palavra |
| `<leader>pws` | n, x | Buscar selecao visual ou palavra |
| `<leader>pk` | n | Buscar keymaps |
| `<leader>gbr` | n | Trocar branch git |
| `<leader>th` | n | Seletor de colorschemes |
| `<leader>vh` | n | Buscar help pages |
| `<leader>pt` | n | Todos os TODOs do projeto |
| `<leader>pT` | n | TODOs principais (TODO, FORGETNOT, FIXME) |

---

### thePrimeagen/harpoon - Marcacao Rapida de Arquivos

Marca arquivos para navegacao instantanea (ate 4 slots).

| Keymap | Modo | Acao |
|---|---|---|
| `<leader>ha` | n | Adicionar arquivo ao harpoon |
| `<leader>hm` | n | Abrir menu do harpoon |
| `<leader>h1` | n | Ir para arquivo 1 |
| `<leader>h2` | n | Ir para arquivo 2 |
| `<leader>h3` | n | Ir para arquivo 3 |
| `<leader>h4` | n | Ir para arquivo 4 |

---

### mbbill/undotree - Arvore de Undo

Visualiza historico de alteracoes como arvore.

| Keymap | Modo | Acao |
|---|---|---|
| `<leader>u` | n | Toggle undotree |

---

### echasnovski/mini.nvim - Colecao de Mini Plugins

#### mini.comment - Comentarios

Comenta/descomenta codigo com suporte a treesitter (TSX, JSX, HTML).

| Keymap | Modo | Acao |
|---|---|---|
| `gc` | n, v | Toggle comentario (motion/selecao) |
| `gcc` | n | Toggle comentario na linha |

#### mini.files - Explorador de Arquivos

| Keymap | Modo | Acao |
|---|---|---|
| `<leader>ee` | n | Toggle explorador |
| `<leader>ef` | n | Abrir explorador no arquivo atual |

Dentro do mini.files: `<CR>`/`L` entrar, `-`/`H` subir diretorio.

#### mini.surround - Surround

Adiciona, remove e substitui delimitadores ao redor de texto.

| Keymap | Modo | Acao |
|---|---|---|
| `sa` | n, v | Adicionar surround |
| `ds` | n | Deletar surround |
| `sr` | n | Substituir surround |
| `sf` / `sF` | n | Encontrar surround (direita/esquerda) |
| `sh` | n | Destacar surround |

#### mini.trailspace - Whitespace

| Keymap | Modo | Acao |
|---|---|---|
| `<leader>cw` | n | Remover trailing whitespace |

#### mini.splitjoin - Split/Join

| Keymap | Modo | Acao |
|---|---|---|
| `sj` | n, x | Juntar argumentos em uma linha |
| `sk` | n, x | Separar argumentos em varias linhas |

---

### tpope/vim-fugitive - Git

Interface Git dentro do Neovim.

| Keymap | Modo | Acao |
|---|---|---|
| `<leader>gg` | n | Abrir Fugitive em tab fullscreen |

Dentro do buffer Fugitive:

| Keymap | Modo | Acao |
|---|---|---|
| `<leader>P` | n | `git push` |
| `<leader>p` | n | `git pull --rebase` |
| `<leader>t` | n | `git push -u origin` (set upstream) |

---

### lewis6991/gitsigns.nvim - Git Signs

Mostra alteracoes git na sign column e opera sobre hunks.

| Keymap | Modo | Acao |
|---|---|---|
| `]h` / `[h` | n | Proximo/anterior hunk |
| `<leader>gs` | n | Stage hunk |
| `<leader>gr` | n | Reset hunk |
| `<leader>gs` | v | Stage linhas selecionadas |
| `<leader>gr` | v | Reset linhas selecionadas |
| `<leader>gS` | n | Stage buffer inteiro |
| `<leader>gR` | n | Reset buffer inteiro |
| `<leader>gu` | n | Desfazer stage do hunk |
| `<leader>gp` | n | Preview do hunk |
| `<leader>gbl` | n | Blame da linha (completo) |
| `<leader>gB` | n | Toggle blame inline |
| `<leader>gd` | n | Diff do arquivo |
| `<leader>gD` | n | Diff contra HEAD~ |
| `ih` | o, x | Text object: selecionar hunk |

---

### hrsh7th/nvim-cmp - Autocompletion

Engine de autocompletion com suporte a LSP, snippets e buffer.

| Keymap | Modo | Acao |
|---|---|---|
| `<C-Space>` | i | Abrir autocomplete |
| `<CR>` | i | Confirmar selecao |
| `<Tab>` | i, s | Proximo item / pular no snippet |
| `<C-e>` | i | Cancelar autocomplete |
| `<C-b>` / `<C-f>` | i | Scroll na documentacao |

**Sources:** LSP, LuaSnip, Buffer

**Snippets:** `L3MON4D3/LuaSnip` + `rafamadriz/friendly-snippets` (inclui snippets Go)

---

### neovim/nvim-lspconfig - LSP

Configuracao de Language Servers. Servidores: `gopls` (Go), `lua_ls` (Lua).

| Keymap | Modo | Acao |
|---|---|---|
| `gd` | n | Ir para definicao |
| `gD` | n | Ir para declaracao |
| `gi` | n | Ir para implementacao |
| `gr` | n | Ver referencias |
| `K` | n | Hover (documentacao) |
| `<leader>rn` | n | Renomear simbolo |
| `<leader>ca` | n | Code actions |
| `[d` / `]d` | n | Diagnostico anterior/proximo |
| `<leader>e` | n | Diagnostico em float |
| `<leader>q` | n | Enviar diagnosticos para loclist |
| `<leader>li` | n | Toggle inlay hints |
| `<leader>rv` | x | Extract variable |
| `<leader>rf` | x | Extract function |
| `<leader>ri` | n, x | Inline variable |

**gopls (Go):** gofumpt, auto-import, staticcheck, vulncheck, semantic tokens, inlay hints, code lenses (test, generate, tidy, govulncheck, gc_details), analyses (unusedparams, shadow, unusedwrite, unusedvariable, nilness, useany).

---

### stevearc/conform.nvim - Formatacao

Formatacao automatica ao salvar. Para Go executa: `goimports` -> `gofumpt` -> `golines`.

| Keymap | Modo | Acao |
|---|---|---|
| `<leader>f` | n, v | Formatar buffer |

**Comando:** `:ConformInfo` para ver status dos formatters.

Para outros filetypes: fallback para formatacao via LSP.

---

### mfussenegger/nvim-dap + rcarriga/nvim-dap-ui - Debugging

Debug adapter protocol com UI. Usa Delve para Go.

| Keymap | Modo | Acao |
|---|---|---|
| `<F8>` | n | Continue |
| `<F6>` | n | Step over |
| `<F7>` | n | Step into |
| `<F5>` | n | Step out |
| `<leader>db` | n | Toggle breakpoint |
| `<leader>du` | n | Toggle DAP UI |
| `<leader>dt` | n | Terminar debug |

**Configs Go:** debug arquivo atual, debug pacote inteiro.

---

### nvim-neotest/neotest - Test Runner

Roda e navega testes. Adapter: `neotest-golang` com integracao DAP.

| Keymap | Modo | Acao |
|---|---|---|
| `<leader>nr` | n | Rodar test mais proximo |
| `<leader>nf` | n | Rodar todos os tests do arquivo |
| `<leader>nd` | n | Debugar test mais proximo (Delve) |
| `<leader>ns` | n | Toggle painel de summary |
| `<leader>no` | n | Toggle painel de output |
| `]n` / `[n` | n | Proximo/anterior test que falhou |

---

### nvim-treesitter/nvim-treesitter - Syntax Highlighting

Parsing e highlighting avancado. Parsers instalados: `vimdoc`, `javascript`, `typescript`, `c`, `lua`, `rust`, `jsdoc`, `bash`, `go`, `gomod`, `gosum`, `templ`.

`auto_install = true` — parsers faltantes sao instalados automaticamente.

### nvim-treesitter/nvim-treesitter-context

Mostra o contexto do codigo (funcao/struct/bloco) fixo no topo da tela.

---

### folke/todo-comments.nvim - TODO Highlights

Destaca e navega comentarios TODO, FIXME, NOTE, etc.

| Keymap | Modo | Acao |
|---|---|---|
| `]t` / `[t` | n | Proximo/anterior TODO comment |

**Keywords:** `FIX`/`FIXME`/`BUG`, `TODO`, `HACK`, `WARN`/`WARNING`, `PERF`, `NOTE`/`INFO`, `TEST`, `FORGETNOT`

---

### windwp/nvim-autopairs - Auto Pairs

Fecha automaticamente `()`, `{}`, `[]`, `""`, `''` ao digitar. Integrado com nvim-cmp.

---

### nvim-lualine/lualine.nvim - Status Line

Barra de status customizada com: modo, branch git, diff, nome do arquivo, tipo do arquivo.

---

### folke/tokyonight.nvim - Tema Padrao

Tema padrao com persistencia entre sessoes. Colorscheme salvo em `~/.local/share/nvim/colorscheme.txt`.

**Temas disponiveis:** tokyonight, dracula, gruvbox, nord, catppuccin, everforest, kanagawa, onedark, nightfox, moonlight, solarized, oceanic-next, material.

---

## Go-Specific (after/ftplugin/go.lua)

Settings locais para arquivos `.go`:

- `textwidth = 0` — desabilita hard wrap
- `expandtab = false` — usa tabs (padrao Go)
- Remove `"t"` de formatoptions

| Keymap | Modo | Tool | Acao |
|---|---|---|---|
| `<leader>ge` | n | - | Inserir `if err != nil { return err }` |
| `<leader>gtf` | n | gotests | Gerar test para funcao sob cursor |
| `<leader>gtF` | n | gotests | Gerar tests para todas as funcoes |
| `<leader>gta` | n | gomodifytags | Adicionar struct tag (interativo) |
| `<leader>gtr` | n | gomodifytags | Remover struct tag (interativo) |

---

## Tools Instalados via Mason

| Tool | Funcao |
|---|---|
| gopls | Language server Go |
| lua_ls | Language server Lua |
| goimports | Organizar imports Go |
| gofumpt | Formatter Go (strict) |
| golines | Quebrar linhas longas Go |
| gotests | Gerar boilerplate de testes Go |
| gomodifytags | Manipular struct tags Go |
| delve (dlv) | Debugger Go |
