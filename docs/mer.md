# MER — Modelo Entidade-Relacionamento (conceitual)

O modelo conceitual identifica as entidades do negócio e seus relacionamentos, sem se prender aos detalhes físicos de tipos SQL.

```mermaid
erDiagram
    CD ||--|{ MUSICA : "é composto por"
    CANTOR ||--o{ MUSICA : "interpreta"
    CD ||--o{ EXEMPLAR : "possui unidades"
    CLIENTE ||--o{ TROCA : "realiza"
    EXEMPLAR ||--o{ TROCA : "é entregue em"
    EXEMPLAR ||--o{ TROCA : "é adquirido em"

    CANTOR {
        int id_cantor
        string nome
    }
    CD {
        int id_cd
        string titulo
        int ano_lancamento
        string genero
    }
    MUSICA {
        int id_cd
        int numero_musica
        string titulo_musica
        time duracao
    }
    CLIENTE {
        int id_cliente
        string nome
        string email
        string telefone
    }
    EXEMPLAR {
        int id_exemplar
        string conservacao
        string status
        decimal preco_base
    }
    TROCA {
        int id_troca
        date data_troca
        decimal desconto_percentual
        decimal valor_final
    }
```

## Cardinalidades e justificativas

- **CD–MUSICA (1:N):** um CD possui uma ou várias faixas; cada faixa pertence a um único CD.
- **CANTOR–MUSICA (1:N):** um cantor pode interpretar várias músicas; cada música possui um intérprete principal.
- **CD–EXEMPLAR (1:N):** um título pode possuir várias unidades físicas; cada unidade pertence a um único título.
- **CLIENTE–TROCA (1:N):** um cliente pode realizar várias trocas; cada troca é realizada por um cliente.
- **EXEMPLAR–TROCA (papéis entregue/adquirido):** cada troca aponta para exatamente um exemplar entregue e um exemplar adquirido.

A notação `||` representa participação obrigatória de um registro no lado relacionado; `o{` e `|{` representam, respectivamente, zero-ou-muitos e um-ou-muitos.