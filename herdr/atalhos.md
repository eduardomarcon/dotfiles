# Atalhos do Herdr

Configuração ajustada para macOS.

## Prefixo

Todos os atalhos prefixados começam com:

```text
Ctrl+A
```

Pressione e solte `Ctrl+A`, depois pressione a próxima tecla.

## Interface

| Ação | Atalho |
| --- | --- |
| Workspace picker | `Ctrl+A W` |
| Session navigator | `Ctrl+A G` |
| Settings | `Ctrl+A S` |
| Mostrar atalhos | `Ctrl+A ?` |
| Recarregar configuração | `Ctrl+A Q` |
| Alternar sidebar | `Ctrl+A B` |
| Desanexar do Herdr | `Ctrl+A D` |
| Abrir histórico do Atuin | `Ctrl+A A` |

## Panes

| Ação | Atalho |
| --- | --- |
| Dividir horizontalmente | `Ctrl+A -` ou `Alt+Enter` |
| Dividir verticalmente | `Ctrl+A |` ou `Alt+Shift+Enter` |
| Fechar pane | `Ctrl+A X` ou `Alt+Esc` |
| Alternar zoom | `Ctrl+A M` |
| Pane anterior | `Ctrl+A ;` |
| Focar pane à esquerda | `Ctrl+A H` |
| Focar pane abaixo | `Ctrl+A J` |
| Focar pane acima | `Ctrl+A K` |
| Focar pane à direita | `Ctrl+A L` |
| Renomear pane | `Ctrl+A Shift+O` |
| Trocar panes | `Ctrl+A Shift+H/J/K/L` |

## Resize

Entrar no modo resize:

```text
Ctrl+A R
```

Depois use as setas para redimensionar. Pressione `Esc` para sair.

## Tabs

| Ação | Atalho |
| --- | --- |
| Nova tab | `Ctrl+A C` |
| Renomear tab | `Ctrl+A Shift+T` |
| Fechar tab | `Ctrl+A Shift+X` |
| Tab anterior | `Ctrl+A P` |
| Próxima tab | `Ctrl+A N` |
| Ir para tab 1 a 9 | `Ctrl+A 1..9` ou `Alt+1..9` |
| Mover tab para esquerda | `Alt+Shift+Left` |
| Mover tab para direita | `Alt+Shift+Right` |

## Workspaces

| Ação | Atalho |
| --- | --- |
| Novo workspace | `Ctrl+A Shift+C` |
| Renomear workspace | `Ctrl+A Shift+R` |
| Fechar workspace | `Ctrl+A Shift+K` |
| Workspace anterior | `Ctrl+A Shift+P` |
| Próximo workspace | `Ctrl+A Shift+N` |

## Copy mode

```text
Ctrl+A [
```

Use `h/j/k/l` para navegar, `v` para iniciar seleção e `y` ou `Enter` para copiar. Pressione `q` ou `Esc` para sair.

## Comandos úteis

```sh
herdr status
herdr agent list
herdr integration status
herdr server reload-config
herdr server stop
```

`herdr server stop` encerra o servidor e os panes ativos.

## Plugin Atuin

Após aplicar o pacote Stow em outro computador, registre o plugin local:

```sh
herdr plugin link "$HOME/dotfiles/herdr/.config/herdr/plugins/atuin.history-popup"
herdr server reload-config
```

Use `Ctrl+A A` para abrir o histórico do Atuin.
