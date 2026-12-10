# Publicação e versionamento no GitHub

Repositório: https://github.com/joaopribeiro-dev/atividade-banco-de-dados-2

## Clonar

```powershell
git clone https://github.com/joaopribeiro-dev/atividade-banco-de-dados-2.git
cd atividade-banco-de-dados-2
```

## Commits semânticos sugeridos

```powershell
git add README.md docs/briefing.md docs/regras-de-negocio.md
git commit -m "docs: adiciona briefing e regras de negócio"

git add docs/mer.md docs/der.md docs/dicionario-de-dados.md
git commit -m "docs: documenta modelos e dicionário de dados"

git add database/ddl/01_criar_estrutura.sql
git commit -m "feat(db): cria estrutura relacional"

git add database/dml/
git commit -m "feat(db): adiciona carga e validações"

git add database/dql/consultas.sql
git commit -m "feat(sql): adiciona consultas DQL"
```

## Board de desenvolvimento

O planejamento está em [`board-github.md`](board-github.md). Crie um GitHub Project associado ao repositório e use as colunas `Backlog`, `A fazer`, `Em andamento`, `Em revisão` e `Concluído`. Avance cada cartão somente depois de cumprir o critério indicado.

## Verificação final

```powershell
git status
git log --oneline --decorate -10
```

Confira no GitHub se todos os arquivos e pastas solicitados aparecem. Execute os scripts em um banco vazio e registre capturas reais em `docs/evidencias/`.

## Blackboard

A orientação da atividade é enviar **somente o link do repositório**: https://github.com/joaopribeiro-dev/atividade-banco-de-dados-2

## Limitações da versão-base

A massa nesta versão é sintética e demonstrativa, com as quantidades informadas no briefing. Os arquivos originais de carga e os enunciados completos das 20 consultas não foram fornecidos nesta conversa. Compare os scripts com o material oficial antes da entrega e não declare a carga de demonstração como massa oficial.