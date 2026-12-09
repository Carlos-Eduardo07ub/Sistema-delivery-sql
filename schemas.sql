-- Tabela de categorias de restaurante (pizzaria, japonesa, lanches...)
CREATE TABLE categorias_restaurante (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY, 
    nome VARCHAR(50) NOT NULL UNIQUE
);
-- Tabela de cadastro de cliente.
CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nome  VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    data_cadastro TIMESTAMP NOT NULL DEFAULT NOW()
);
-- Tabela de cadastro de endereços (cada endereço pertence a um cliente)
CREATE TABLE enderecos (
    id SERIAL PRIMARY KEY,
    id_cliente INTEGER NOT NULL REFERENCES clientes (id),
    apelido VARCHAR(50),
    rua VARCHAR(150) NOT NULL,
    numero VARCHAR(10) NOT NULL,
    complemento VARCHAR(100),
    bairro VARCHAR(100) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    estado CHAR(2) NOT NULL,
    cep VARCHAR(9) NOT NULL
);
--Tabela de restaurante (separa restaunte por categoria)
CREATE TABLE restaurantes (
    id SERIAL PRIMARY KEY,
    id_categoria INTEGER NOT NULL REFERENCES categorias_restaurante (id),
    nome VARCHAR(100) NOT NULL UNIQUE,
    telefone VARCHAR(20) NOT NULL UNIQUE,
    taxa_entrega NUMERIC(6,2) NOT NULL DEFAULT 0,
    ativo BOOLEAN NOT NULL DEFAULT TRUE
);
-- Tabelas de produtos (separação de produtos por restauntes)
CREATE TABLE produtos (
    id SERIAL PRIMARY KEY,
    id_restaurante INTEGER NOT NULL REFERENCES restaurantes(id),
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(200),
    preco NUMERIC(8,2) NOT NULL,
    disponivel BOOLEAN NOT NULL DEFAULT TRUE,
	UNIQUE (id_restaurante, nome)
);
-- Tabela de entregadores (separa entregas por entregador)
CREATE TABLE entregadores (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20) NOT NULL UNIQUE,
    veiculo VARCHAR(20) NOT NULL,
	placa VARCHAR(10) NOT NULL UNIQUE,
	cnh VARCHAR(11) NOT NULL UNIQUE,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
    inativado_em DATE
);
-- Tabela de cupons (cupons desconto para pedidos)
CREATE TABLE cupons (
    id SERIAL PRIMARY KEY,
    codigo VARCHAR(30) NOT NULL UNIQUE,
    percentual_desconto NUMERIC(5,2) NOT NULL,
    valor_minimo NUMERIC(8,2) NOT NULL DEFAULT 0,
    validade DATE NOT NULL,
    ativo BOOLEAN NOT NULL DEFAULT TRUE,
	CHECK (percentual_desconto BETWEEN 0 AND 100)
);
-- Tabela de pedidos (separação de pedidos)
CREATE TABLE pedidos (
    id SERIAL PRIMARY KEY,
    id_cliente INTEGER NOT NULL REFERENCES clientes(id),
    id_restaurante INTEGER NOT NULL REFERENCES restaurantes(id),
    id_endereco INTEGER NOT NULL REFERENCES enderecos(id),
    id_entregador INTEGER REFERENCES entregadores(id),
    id_cupom INTEGER REFERENCES cupons(id),
    status VARCHAR(20) NOT NULL DEFAULT 'recebido',
    taxa_entrega NUMERIC(6,2) NOT NULL DEFAULT 0,
    valor_total NUMERIC(8,2) NOT NULL,
    criado_em TIMESTAMP NOT NULL DEFAULT NOW()
);
-- Tabela de itens pedidos (itens pedidos pra entrega)
CREATE TABLE itens_pedido (
    id SERIAL PRIMARY KEY,
    id_pedido INTEGER NOT NULL REFERENCES pedidos(id),
    id_produto INTEGER NOT NULL REFERENCES produtos(id),
    quantidade INTEGER NOT NULL CHECK(quantidade > 0),
    preco_unitario NUMERIC(8,2) NOT NULL 
);
-- Tabela de pagamento (pagamento de itens pedido)
CREATE TABLE pagamentos (
    id SERIAL PRIMARY KEY,
    id_pedido INTEGER NOT NULL REFERENCES pedidos(id),
    metodo VARCHAR(20) NOT NULL CHECK (metodo IN ('pix', 'cartao', 'dinheiro')),
    status VARCHAR(20) NOT NULL DEFAULT 'pendente',
    valor NUMERIC(8,2) NOT NULL,
    pago_em TIMESTAMP
);
-- Tabela de avaliações (avaliações de pedidos e entregas)
CREATE TABLE avaliacoes (
    id SERIAL PRIMARY KEY,
    id_pedido INTEGER NOT NULL UNIQUE REFERENCES pedidos(id),
    nota_entrega INT CHECK (nota_entrega BETWEEN 1 AND 5),
    nota_pedido INT CHECK (nota_pedido BETWEEN 1 AND 5),
    comentario VARCHAR(200),
    criado_em TIMESTAMP NOT NULL DEFAULT NOW()
);