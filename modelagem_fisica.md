# Modelagem Física do Banco de Dados Agro (MySQL)

Com base na modelagem lógica desenvolvida, a modelagem física para o banco de dados `agro_db` foi criada, considerando o SGBD MySQL. Esta seção detalha a estrutura das tabelas, tipos de dados específicos, chaves primárias, chaves estrangeiras e restrições de integridade, garantindo a implementação eficiente e robusta do banco de dados.

## Definição das Tabelas (DDL - Data Definition Language)

A seguir, são apresentados os comandos SQL para a criação das tabelas no MySQL, incluindo a definição de colunas, tipos de dados, chaves primárias, chaves estrangeiras e outras restrições.

```sql
-- Criação do banco de dados
CREATE DATABASE IF NOT EXISTS agro_db;
USE agro_db;

-- Tabela Produtor
CREATE TABLE Produtor (
    produtor_id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    cpf_cnpj VARCHAR(18) UNIQUE NOT NULL,
    endereco VARCHAR(255),
    telefone VARCHAR(20)
);

-- Tabela Fazenda
CREATE TABLE Fazenda (
    fazenda_id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    localizacao VARCHAR(255),
    area DECIMAL(10, 2) NOT NULL,
    produtor_id INT NOT NULL,
    FOREIGN KEY (produtor_id) REFERENCES Produtor(produtor_id)
);

-- Tabela Cultura
CREATE TABLE Cultura (
    cultura_id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) UNIQUE NOT NULL,
    tipo VARCHAR(100),
    ciclo_produtivo VARCHAR(100)
);

-- Tabela Safra (entidade associativa entre Fazenda e Cultura)
CREATE TABLE Safra (
    safra_id INT AUTO_INCREMENT PRIMARY KEY,
    ano INT NOT NULL,
    producao_estimada DECIMAL(10, 2),
    producao_real DECIMAL(10, 2),
    fazenda_id INT NOT NULL,
    cultura_id INT NOT NULL,
    FOREIGN KEY (fazenda_id) REFERENCES Fazenda(fazenda_id),
    FOREIGN KEY (cultura_id) REFERENCES Cultura(cultura_id)
);

-- Tabela Animal
CREATE TABLE Animal (
    animal_id INT AUTO_INCREMENT PRIMARY KEY,
    especie VARCHAR(100) NOT NULL,
    raca VARCHAR(100),
    data_nascimento DATE,
    fazenda_id INT NOT NULL,
    FOREIGN KEY (fazenda_id) REFERENCES Fazenda(fazenda_id)
);

-- Tabela Fornecedor
CREATE TABLE Fornecedor (
    fornecedor_id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    tipo VARCHAR(100),
    contato VARCHAR(255)
);

-- Tabela Insumo
CREATE TABLE Insumo (
    insumo_id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) UNIQUE NOT NULL,
    categoria VARCHAR(100),
    preco DECIMAL(10, 2) NOT NULL
);

-- Tabela associativa Fornecedor_Insumo (N:M)
CREATE TABLE Fornecedor_Insumo (
    fornecedor_id INT NOT NULL,
    insumo_id INT NOT NULL,
    PRIMARY KEY (fornecedor_id, insumo_id),
    FOREIGN KEY (fornecedor_id) REFERENCES Fornecedor(fornecedor_id),
    FOREIGN KEY (insumo_id) REFERENCES Insumo(insumo_id)
);

-- Tabela associativa Fazenda_Insumo (N:M)
CREATE TABLE Fazenda_Insumo (
    fazenda_id INT NOT NULL,
    insumo_id INT NOT NULL,
    quantidade DECIMAL(10, 2) NOT NULL,
    data_uso DATE NOT NULL,
    PRIMARY KEY (fazenda_id, insumo_id, data_uso),
    FOREIGN KEY (fazenda_id) REFERENCES Fazenda(fazenda_id),
    FOREIGN KEY (insumo_id) REFERENCES Insumo(insumo_id)
);

-- Tabela Comprador
CREATE TABLE Comprador (
    comprador_id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    tipo VARCHAR(100),
    contato VARCHAR(255)
);

-- Tabela Venda
CREATE TABLE Venda (
    venda_id INT AUTO_INCREMENT PRIMARY KEY,
    data DATE NOT NULL,
    valor_total DECIMAL(10, 2) NOT NULL,
    destino VARCHAR(255),
    produtor_id INT NOT NULL,
    comprador_id INT NOT NULL,
    FOREIGN KEY (produtor_id) REFERENCES Produtor(produtor_id),
    FOREIGN KEY (comprador_id) REFERENCES Comprador(comprador_id)
);

-- Tabela associativa Venda_Item (para itens de venda, podendo ser Cultura ou Animal)
CREATE TABLE Venda_Item (
    venda_id INT NOT NULL,
    item_id INT NOT NULL, -- Pode ser cultura_id ou animal_id
    tipo_item ENUM('Cultura', 'Animal') NOT NULL,
    quantidade DECIMAL(10, 2) NOT NULL,
    preco_unitario DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (venda_id, item_id, tipo_item),
    FOREIGN KEY (venda_id) REFERENCES Venda(venda_id)
    -- FOREIGN KEY para cultura_id e animal_id serão adicionadas como CHECK constraints ou triggers se necessário para garantir integridade referencial condicional
    -- Para simplificar, neste modelo físico inicial, a integridade referencial para item_id será tratada na aplicação ou com triggers mais complexos.
    -- Exemplo de CHECK (não suportado diretamente em todas as versões do MySQL para FKs condicionais):
    -- CHECK ((tipo_item = 'Cultura' AND item_id IN (SELECT cultura_id FROM Cultura)) OR (tipo_item = 'Animal' AND item_id IN (SELECT animal_id FROM Animal)))
);
```

## Considerações sobre a Modelagem Física

*   **Tipos de Dados:** Foram selecionados tipos de dados que otimizam o armazenamento e a performance, como `INT` para IDs, `VARCHAR` para textos variáveis, `DECIMAL` para valores monetários e áreas, e `DATE` para datas.
*   **Chaves Primárias:** Todas as tabelas possuem uma chave primária (`PRIMARY KEY`) auto-incrementável (`AUTO_INCREMENT`) para garantir a unicidade e facilitar a identificação dos registros.
*   **Chaves Estrangeiras:** As chaves estrangeiras (`FOREIGN KEY`) foram definidas para estabelecer os relacionamentos entre as tabelas, garantindo a integridade referencial dos dados. Isso impede que registros sejam excluídos ou alterados de forma inconsistente.
*   **Restrições de Integridade:** Além das chaves primárias e estrangeiras, foram adicionadas restrições `NOT NULL` para campos obrigatórios e `UNIQUE` para campos que devem ter valores exclusivos (como `cpf_cnpj` em `Produtor` e `nome` em `Cultura` e `Insumo`).
*   **Tabelas Associativas:** As relações N:M (`Fornecedor_Insumo`, `Fazenda_Insumo`, `Venda_Item`) foram implementadas através de tabelas associativas, que contêm as chaves primárias das tabelas relacionadas e, quando necessário, atributos adicionais que descrevem a associação (ex: `quantidade`, `data_uso`).
*   **Enumeração para `Venda_Item`:** Para a tabela `Venda_Item`, foi utilizado um tipo `ENUM` para `tipo_item` (`'Cultura'`, `'Animal'`), o que ajuda a garantir a validade dos dados e a clareza sobre o tipo de item que está sendo vendido. A integridade referencial para `item_id` nesta tabela, que pode referenciar `cultura_id` ou `animal_id` condicionalmente, é um cenário mais complexo para ser totalmente imposto por `FOREIGN KEY`s diretas no MySQL. Geralmente, isso é tratado na lógica da aplicação ou por meio de triggers mais avançados, mas para o escopo inicial, a estrutura permite a flexibilidade necessária. 
