# Sistema de Delivery — Banco de Dados

Projeto de estudo com PostgreSQL para estruturar o banco de dados de um sistema de delivery. O esquema inclui clientes, endereços, restaurantes, produtos, entregadores, pedidos, pagamentos, cupons e avaliações.

## Arquivos

- `schemas.sql`: cria as tabelas, relações e regras do banco.
- `verificar_tabelas.sql`: lista as tabelas, conta os registros de cada uma e mostra as chaves estrangeiras.

## Como testar no pgAdmin

1. Crie um banco de dados vazio para teste.
2. Abra um Query Tool conectado a esse banco.
3. Abra `schemas.sql` e execute o script.
4. Abra `verificar_tabelas.sql` no mesmo banco e execute as consultas.

Se tudo der certo, a verificação lista as 11 tabelas, todas com 0 registros, e as chaves estrangeiras entre elas. O projeto cria só a estrutura, sem dados de exemplo.

Pelo terminal, o equivalente é:

```bash
psql -d nome_do_banco -f schemas.sql
psql -d nome_do_banco -f verificar_tabelas.sql
```

## Tabelas

| Tabela | O que guarda |
| --- | --- |
| `categorias_restaurante` | Categorias dos restaurantes (pizzaria, japonesa, lanches...). |
| `clientes` | Nome, e-mail (único), telefone e data de cadastro. |
| `enderecos` | Endereços de entrega; cada endereço pertence a um cliente. |
| `restaurantes` | Restaurantes com categoria, telefone, taxa de entrega e status (ativo ou não). |
| `produtos` | Cardápio de cada restaurante, com preço e disponibilidade. |
| `entregadores` | Nome, telefone, veículo, placa e CNH, com controle de ativo e data de inativação. |
| `cupons` | Cupons de desconto em porcentagem, com valor mínimo e validade. |
| `pedidos` | Pedido de um cliente a um restaurante, com endereço, entregador e cupom (os dois últimos opcionais), status e valor total. |
| `itens_pedido` | Produtos, quantidades e preço unitário de cada pedido. |
| `pagamentos` | Pagamento do pedido (pix, cartão ou dinheiro), com status e data. |
| `avaliacoes` | Uma avaliação por pedido, com nota de 1 a 5 para a entrega e para o pedido. |

## Regras de integridade

- Relacionamentos entre as tabelas com chaves estrangeiras.
- E-mail do cliente, código do cupom, placa e CNH do entregador são únicos.
- Um restaurante não repete o nome de um produto.
- Quantidade de itens maior que zero e desconto do cupom entre 0 e 100.
- Método de pagamento limitado a `pix`, `cartao` ou `dinheiro`.
- Notas das avaliações entre 1 e 5, e só uma avaliação por pedido.

## Tecnologia

PostgreSQL 10 ou superior (o script usa colunas `IDENTITY`), SQL e pgAdmin.
