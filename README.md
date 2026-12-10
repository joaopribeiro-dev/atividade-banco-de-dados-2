# Ô, Meu! Troca Esse Disco

> **Na Sé, até disco parado vira desconto.**

Projeto acadêmico de modelagem e implementação de um banco de dados relacional para um sebo fictício de CDs usados na região da Praça da Sé, São Paulo/SP. O projeto utiliza MySQL, SQL e Git para versionamento.

## Situação desta versão

Esta entrega contém uma implementação-base completa e reproduzível: modelo relacional, seis tabelas obrigatórias, carga **sintética de demonstração** com as mesmas quantidades informadas no briefing, validações, documentação e 20 consultas representativas.

**Atenção:** os arquivos originais de carga e o texto exato das 20 questões do professor não foram disponibilizados nesta conversa. Portanto, `02_carga_dados.sql` não substitui a massa oficial e `consultas.sql` contém 20 consultas elaboradas a partir dos requisitos, não uma transcrição garantida das questões da atividade. Antes da entrega definitiva, compare nomes de colunas, dados e enunciados com o material do Blackboard.

## Tecnologias

- MySQL 8.0.16+ ou MariaDB 10.4+ (utiliza `CHECK`, `SIGNAL` e triggers)
- MySQL Workbench ou cliente MySQL
- Visual Studio Code
- Git e GitHub
- Mermaid para visualizar os diagramas diretamente no GitHub

## Estrutura

```text
README.md
docs/
├── briefing.md
├── regras-de-negocio.md
├── mer.md
├── der.md
├── dicionario-de-dados.md
├── evidencias/
│   └── README.md
├── board-github.md
└── publicacao-github.md
database/
├── ddl/
│   └── 01_criar_estrutura.sql
├── dml/
│   ├── 02_carga_dados.sql
│   └── 03_validar_carga.sql
└── dql/
    └── consultas.sql
```

## Como executar

> Faça backup de qualquer banco que tenha o mesmo nome antes de executar. O script DDL cria o banco `oh_meu_troca_esse_disco` e suas tabelas, mas não apaga bancos existentes.

1. Abra o MySQL Workbench e conecte-se ao servidor MySQL 8.0+.
2. Execute integralmente `database/ddl/01_criar_estrutura.sql`.
3. Execute `database/dml/02_carga_dados.sql` para carregar a massa sintética de demonstração.
4. Execute `database/dml/03_validar_carga.sql` e confira as quantidades e integridade.
5. Execute `database/dql/consultas.sql` para testar as 20 consultas.

## Regras importantes implementadas

- `musica` tem chave primária composta (`id_cd`, `numero_musica`).
- O e-mail do cliente é único.
- Conservação: `REGULAR`, `BOM`, `OTIMO` ou `NOVO`.
- Status do exemplar: `DISPONIVEL` ou `TROCADO`.
- A troca não aceita o mesmo exemplar nos dois lados.
- O desconto depende da conservação do exemplar entregue: 5%, 10%, 15% ou 20%.
- O valor final é calculado sobre o preço-base do exemplar adquirido.
- Triggers calculam o valor final e atualizam o status do exemplar adquirido para `TROCADO` após registrar a troca.

## Decisões de modelagem

A entidade `cantor` é relacionada a `musica`, pois o requisito define o intérprete principal de cada faixa. Não foi criada uma tabela adicional de relacionamento para artistas de um álbum, respeitando o limite de seis tabelas obrigatórias. A troca guarda o percentual e o valor final como fotografia histórica da operação; assim, alterações futuras no cadastro do exemplar não reescrevem o histórico financeiro.

## Board de desenvolvimento

O roteiro de cartões, colunas e critérios de conclusão está em [`docs/board-github.md`](docs/board-github.md). Crie o GitHub Project no repositório e atualize os cartões conforme cada tarefa for realmente executada.

## Evidências

A pasta `docs/evidencias/` contém instruções para registrar capturas reais do MySQL Workbench. As imagens não foram fabricadas: devem ser incluídas após executar os scripts no seu computador.

## GitHub e Board

Sugestão de commits incrementais:

1. `docs: adiciona briefing e regras de negócio`
2. `docs: documenta MER DER e dicionário de dados`
3. `feat(db): cria estrutura relacional e restrições`
4. `feat(db): adiciona carga demonstrativa e validações`
5. `feat(sql): adiciona consultas DQL`
6. `docs: adiciona evidências e instruções de execução`

No GitHub Projects, crie colunas `Backlog`, `A fazer`, `Em andamento`, `Em revisão` e `Concluído`, e cartões para modelagem, DDL, DML, DQL, testes, documentação e entrega.

## Entrega no Blackboard

Ao finalizar a conferência da massa oficial, executar os scripts e registrar as evidências reais, envie **somente o link do repositório GitHub** no Blackboard. Não envie o ZIP nem links individuais dos arquivos.

## Autor

João Pedro — preencha turma e unidade curricular conforme orientação da disciplina.
