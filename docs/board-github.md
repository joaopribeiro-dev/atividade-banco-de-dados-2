# Board de desenvolvimento — Ô, Meu! Troca Esse Disco

Crie um GitHub Project vinculado a este repositório. Use as colunas **Backlog**, **A fazer**, **Em andamento**, **Em revisão** e **Concluído**. Mantenha os cartões em andamento conforme o trabalho realmente executado; não marque como concluídas tarefas que ainda precisam de validação no MySQL.

## Cartões e critérios de conclusão

| # | Cartão | Critério de conclusão | Coluna inicial |
|---:|---|---|---|
| 1 | Analisar briefing e requisitos | Requisitos funcionais e restrições registrados em `briefing.md`. | Concluído |
| 2 | Documentar regras de negócio | Regras e fórmula de desconto revisadas com o material oficial. | Em revisão |
| 3 | Modelar MER | Entidades, relacionamentos e cardinalidades documentados. | Em revisão |
| 4 | Modelar DER | PKs, FKs, atributos e tipos alinhados ao DDL. | Em revisão |
| 5 | Criar dicionário de dados | Todas as colunas, tipos e restrições descritos. | Em revisão |
| 6 | Implementar DDL | Seis tabelas criadas em banco vazio sem erros. | A fazer |
| 7 | Implementar integridade | PK composta, FKs, UNIQUE, CHECK e regras de troca testadas. | A fazer |
| 8 | Carregar massa oficial | Scripts do professor executados e contagens conferidas. | Backlog |
| 9 | Validar dados | Quantidades e verificações de integridade sem inconsistências. | A fazer |
| 10 | Desenvolver consultas DQL | As 20 questões oficiais respondidas e resultados conferidos. | Backlog |
| 11 | Registrar evidências | Capturas reais armazenadas em `docs/evidencias/`. | Backlog |
| 12 | Revisar documentação | README, diagramas e instruções coerentes com a versão final. | A fazer |
| 13 | Revisar histórico Git | Commits semânticos e incrementais presentes no repositório. | A fazer |
| 14 | Preparar entrega | Repositório reproduzível e link pronto para Blackboard. | Backlog |

## Sugestão de commits semânticos

- `docs: adiciona briefing e regras de negócio`
- `docs: documenta MER DER e dicionário de dados`
- `feat(db): cria estrutura relacional e restrições`
- `feat(db): adiciona carga de demonstração e validações`
- `feat(sql): adiciona consultas DQL`
- `docs: adiciona evidências e instruções de execução`

## Atualização do Board

Ao iniciar uma tarefa, mova o cartão para **Em andamento**. Quando a implementação estiver pronta, mova para **Em revisão**. Somente após executar, conferir e registrar evidências, mova para **Concluído**.

**Nota:** este arquivo define o planejamento. O quadro interativo do GitHub Projects deve ser criado e atualizado na interface do GitHub; seu estado não é alterado por este documento.