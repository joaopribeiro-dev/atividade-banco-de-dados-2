# Regras de negócio

1. Um registro de `cd` representa um título de álbum; um título pode possuir vários exemplares físicos.
2. Cada música pertence a exatamente um CD.
3. Cada música possui exatamente um intérprete principal, cadastrado em `cantor`.
4. Um CD pode conter várias músicas; a identificação de cada faixa é feita pelo número da música dentro do CD.
5. A chave primária de `musica` é composta por (`id_cd`, `numero_musica`).
6. Cada exemplar pertence a exatamente um CD.
7. A conservação do exemplar deve ser uma destas opções: `REGULAR`, `BOM`, `OTIMO` ou `NOVO`.
8. O status do exemplar deve ser `DISPONIVEL` ou `TROCADO`.
9. O e-mail de cada cliente deve ser único.
10. Cada troca pertence a um cliente e referencia um exemplar entregue e um exemplar adquirido.
11. O exemplar entregue e o exemplar adquirido devem ser diferentes.
12. O exemplar adquirido precisa estar `DISPONIVEL` no momento do registro da troca.
13. A taxa de desconto é determinada pela conservação do exemplar entregue: `REGULAR` = 5%; `BOM` = 10%; `OTIMO` = 15%; `NOVO` = 20%.
14. O valor final é calculado sobre o preço-base do exemplar adquirido: `preço-base × (1 − desconto/100)`.
15. O percentual de desconto e o valor final são armazenados na troca como histórico da operação.
16. Após registrar uma troca, o exemplar adquirido passa para `TROCADO`; o exemplar entregue fica ou passa para `DISPONIVEL`, retornando ao estoque da loja.
17. Não é permitido excluir registros que estejam referenciados por chaves estrangeiras (`ON DELETE RESTRICT`).

## Fórmula

`valor_final = ROUND(preco_base_adquirido * (1 - desconto_percentual / 100), 2)`

| Conservação do exemplar entregue | Desconto |
|---|---:|
| REGULAR | 5% |
| BOM | 10% |
| OTIMO | 15% |
| NOVO | 20% |

## Observação sobre o fluxo

A interpretação adotada para o status é a de disponibilidade no estoque da loja: a unidade que o cliente leva fica `TROCADO`, enquanto a unidade recebida entra ou permanece `DISPONIVEL`. Caso o professor tenha definido outra interpretação para o status, ajuste a trigger e esta regra junto com a documentação.