# DER — Diagrama Entidade-Relacionamento (lógico/físico)

O DER explicita chaves primárias (PK), chaves estrangeiras (FK), atributos e tipos que serão implementados no MySQL.

```mermaid
erDiagram
    CANTOR ||--o{ MUSICA : id_cantor
    CD ||--|{ MUSICA : id_cd
    CD ||--o{ EXEMPLAR : id_cd
    CLIENTE ||--o{ TROCA : id_cliente
    EXEMPLAR ||--o{ TROCA : exemplar_entregue
    EXEMPLAR ||--o{ TROCA : exemplar_adquirido

    CANTOR {
        INT id_cantor PK
        VARCHAR nome
    }
    CD {
        INT id_cd PK
        VARCHAR titulo
        SMALLINT ano_lancamento
        VARCHAR genero
    }
    MUSICA {
        INT id_cd PK, FK
        SMALLINT numero_musica PK
        VARCHAR titulo_musica
        TIME duracao
        INT id_cantor FK
    }
    CLIENTE {
        INT id_cliente PK
        VARCHAR nome
        VARCHAR email UK
        VARCHAR telefone
    }
    EXEMPLAR {
        INT id_exemplar PK
        INT id_cd FK
        ENUM conservacao
        ENUM status
        DECIMAL preco_base
    }
    TROCA {
        INT id_troca PK
        INT id_cliente FK
        INT id_exemplar_entregue FK
        INT id_exemplar_adquirido FK, UK
        DATETIME data_troca
        DECIMAL desconto_percentual
        DECIMAL valor_final
    }
```

## Restrições físicas relevantes

- PK de `musica`: (`id_cd`, `numero_musica`).
- FK `musica.id_cd` → `cd.id_cd`.
- FK `musica.id_cantor` → `cantor.id_cantor`.
- FK `exemplar.id_cd` → `cd.id_cd`.
- FK `troca.id_cliente` → `cliente.id_cliente`.
- FKs `troca.id_exemplar_entregue` e `troca.id_exemplar_adquirido` → `exemplar.id_exemplar`.
- `cliente.email` tem restrição `UNIQUE`.
- `troca.id_exemplar_adquirido` tem restrição `UNIQUE`.
- `CHECK` restringe conservação, status, valores monetários e percentual de desconto.
- Triggers implementam o cálculo do valor final e a atualização do estoque.

## Nota de compatibilidade

Os diagramas refletem os nomes e tipos definidos em `database/ddl/01_criar_estrutura.sql`. Caso o script oficial do professor utilize outros nomes de colunas, atualize o DDL, os diagramas, o dicionário e as consultas em conjunto.