# Briefing — Ô, Meu! Troca Esse Disco

## Visão geral

A **Ô, Meu! Troca Esse Disco** é um sebo fictício de CDs usados localizado na região da Praça da Sé, em São Paulo/SP. Seu slogan é: **“Na Sé, até disco parado vira desconto.”**

## Objetivo do sistema

Construir um banco de dados relacional capaz de armazenar o catálogo musical, os intérpretes, as faixas, os clientes, os exemplares físicos disponíveis ou já trocados e o histórico de trocas realizadas.

## Escopo

O sistema contempla seis entidades obrigatórias: `cantor`, `cd`, `musica`, `cliente`, `exemplar` e `troca`. Deve permitir identificar títulos e suas faixas, controlar cada unidade física de CD e registrar as duas unidades envolvidas em cada operação.

## Requisitos funcionais

- Cadastrar e consultar cantores/intérpretes.
- Cadastrar CDs e suas músicas.
- Identificar o intérprete principal de cada música.
- Cadastrar clientes com e-mail não repetido.
- Controlar exemplares individualmente, incluindo conservação, status e preço-base.
- Registrar trocas vinculadas ao cliente e aos dois exemplares.
- Calcular desconto e valor final a partir da conservação do exemplar entregue.
- Consultar catálogo, estoque, clientes, trocas e indicadores por meio de SQL.

## Requisitos não funcionais

- Utilizar MySQL e recursos relacionais.
- Garantir integridade referencial por chaves estrangeiras.
- Garantir a unicidade do e-mail e a chave primária composta de `musica`.
- Permitir reprodução da estrutura e da carga por scripts versionados.
- Documentar decisões e preservar histórico de desenvolvimento no GitHub.

## Premissas desta implementação-base

O material original do professor (scripts oficiais de carga e enunciados completos das 20 questões) não foi disponibilizado nesta conversa. Por isso, foram adotados nomes de colunas explícitos e uma massa fictícia determinística para demonstração. Compare estrutura, dados e consultas com os arquivos oficiais antes da entrega final.