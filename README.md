# git-setup

Configuração base de Git, um hook de pre-commit e um script para conferir
o histórico de um repositório.

| Arquivo | O que faz |
|---|---|
| `gitconfig.example` | Nome, e-mail noreply e GitHub sem credencial salva |
| `hooks/pre-commit` | Barra o commit se o e-mail não for noreply, se entrar `.env`, chave privada ou `credentials`, ou se uma linha nova tiver cara de token |
| `scripts/checar-historico.sh` | Lista e-mails fora do noreply e trailers `Co-authored-by` |

## Uso

Instalar o hook em um repositório:

```sh
cp hooks/pre-commit /caminho/do/repo/.git/hooks/pre-commit
```

Bloquear nomes extras só nessa máquina:

```sh
git -C /caminho/do/repo config hooks.bloquear "segredos.txt *.p12"
```

Conferir o histórico:

```sh
sh scripts/checar-historico.sh /caminho/do/repo
```

O hook é instalado por repositório, e não com `core.hooksPath` global,
para não passar por cima de projetos que já usam Husky ou outro gerenciador
de hooks.
