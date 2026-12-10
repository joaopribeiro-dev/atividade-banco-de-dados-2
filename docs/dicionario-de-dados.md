# Dicionário de dados

Tipos definidos para MySQL 8.0+. `PK` = chave primária; `FK` = chave estrangeira; `UK` = valor único; `NN` = obrigatório.

## `cantor`

| Campo | Tipo | Restrições | Descrição |
|---|---|---|---|
| `id_cantor` | INT UNSIGNED | PK, NN, AUTO_INCREMENT | Identificador do intérprete. |
| `nome` | VARCHAR(120) | NN, UNIQUE | Nome artístico ou nome do cantor/intérprete. |

## `cd`

| Campo | Tipo | Restrições | Descrição |
|---|---|---|---|
| `id_cd` | INT UNSIGNED | PK, NN, AUTO_INCREMENT | Identificador do título do CD. |
| `titulo` | VARCHAR(160) | NN | Nome do álbum. |
| `ano_lancamento` | SMALLINT UNSIGNED | NN, CHECK | Ano de lançamento do álbum. |
| `genero` | VARCHAR(60) | NN | Gênero musical principal usado para classificação. |

## `musica`

| Campo | Tipo | Restrições | Descrição |
|---|---|---|---|
| `id_cd` | INT UNSIGNED | PK composta, FK, NN | CD ao qual a faixa pertence. |
| `numero_musica` | SMALLINT UNSIGNED | PK composta, NN | Número/posição da faixa dentro do CD. |
| `titulo_musica` | VARCHAR(160) | NN | Título da música. |
| `duracao` | TIME | NN | Duração da faixa. |
| `id_cantor` | INT UNSIGNED | FK, NN | Intérprete principal da música. |

## `cliente`

| Campo | Tipo | Restrições | Descrição |
|---|---|---|---|
| `id_cliente` | INT UNSIGNED | PK, NN, AUTO_INCREMENT | Identificador do cliente. |
| `nome` | VARCHAR(120) | NN | Nome do cliente. |
| `email` | VARCHAR(160) | NN, UK | E-mail único para identificação/contato. |
| `telefone` | VARCHAR(25) | NULL | Telefone de contato. |

## `exemplar`

| Campo | Tipo | Restrições | Descrição |
|---|---|---|---|
| `id_exemplar` | INT UNSIGNED | PK, NN, AUTO_INCREMENT | Identificador da unidade física. |
| `id_cd` | INT UNSIGNED | FK, NN | Título ao qual a unidade pertence. |
| `conservacao` | ENUM | NN | Condição física: REGULAR, BOM, OTIMO ou NOVO. |
| `status` | ENUM | NN | Situação da unidade: DISPONIVEL ou TROCADO. |
| `preco_base` | DECIMAL(10,2) | NN, CHECK | Preço-base para cálculo da troca. |

## `troca`

| Campo | Tipo | Restrições | Descrição |
|---|---|---|---|
| `id_troca` | INT UNSIGNED | PK, NN, AUTO_INCREMENT | Identificador da operação. |
| `id_cliente` | INT UNSIGNED | FK, NN | Cliente que realizou a troca. |
| `id_exemplar_entregue` | INT UNSIGNED | FK, NN | Unidade entregue pelo cliente. |
| `id_exemplar_adquirido` | INT UNSIGNED | FK, NN, UNIQUE | Unidade adquirida pelo cliente. |
| `data_troca` | DATETIME | NN | Data e hora da operação. |
| `desconto_percentual` | DECIMAL(5,2) | NN | Desconto definido pela conservação do exemplar entregue. |
| `valor_final` | DECIMAL(10,2) | NN | Preço-base do exemplar adquirido após desconto. |

## Observações

A tabela `musica` usa chave primária composta (`id_cd`, `numero_musica`). O e-mail do cliente é único. As duas referências de exemplar na tabela `troca` possuem papéis diferentes: unidade recebida e unidade entregue.