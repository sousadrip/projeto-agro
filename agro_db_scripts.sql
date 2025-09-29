
CREATE DATABASE IF NOT EXISTS agro_db;
USE agro_db;


CREATE TABLE Produtor (
    produtor_id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    cpf_cnpj VARCHAR(18) UNIQUE NOT NULL,
    endereco VARCHAR(255),
    telefone VARCHAR(20)
);

CREATE TABLE Fazenda (
    fazenda_id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    localizacao VARCHAR(255),
    area DECIMAL(10, 2) NOT NULL,
    produtor_id INT NOT NULL,
    FOREIGN KEY (produtor_id) REFERENCES Produtor(produtor_id)
);

CREATE TABLE Cultura (
    cultura_id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) UNIQUE NOT NULL,
    tipo VARCHAR(100),
    ciclo_produtivo VARCHAR(100)
);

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

CREATE TABLE Animal (
    animal_id INT AUTO_INCREMENT PRIMARY KEY,
    especie VARCHAR(100) NOT NULL,
    raca VARCHAR(100),
    data_nascimento DATE,
    fazenda_id INT NOT NULL,
    FOREIGN KEY (fazenda_id) REFERENCES Fazenda(fazenda_id)
);

CREATE TABLE Fornecedor (
    fornecedor_id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    tipo VARCHAR(100),
    contato VARCHAR(255)
);

CREATE TABLE Insumo (
    insumo_id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) UNIQUE NOT NULL,
    categoria VARCHAR(100),
    preco DECIMAL(10, 2) NOT NULL
);

CREATE TABLE Fornecedor_Insumo (
    fornecedor_id INT NOT NULL,
    insumo_id INT NOT NULL,
    PRIMARY KEY (fornecedor_id, insumo_id),
    FOREIGN KEY (fornecedor_id) REFERENCES Fornecedor(fornecedor_id),
    FOREIGN KEY (insumo_id) REFERENCES Insumo(insumo_id)
);

CREATE TABLE Fazenda_Insumo (
    fazenda_id INT NOT NULL,
    insumo_id INT NOT NULL,
    quantidade DECIMAL(10, 2) NOT NULL,
    data_uso DATE NOT NULL,
    PRIMARY KEY (fazenda_id, insumo_id, data_uso),
    FOREIGN KEY (fazenda_id) REFERENCES Fazenda(fazenda_id),
    FOREIGN KEY (insumo_id) REFERENCES Insumo(insumo_id)
);

CREATE TABLE Comprador (
    comprador_id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    tipo VARCHAR(100),
    contato VARCHAR(255)
);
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

CREATE TABLE Venda_Item (
    venda_id INT NOT NULL,
    item_id INT NOT NULL,
    tipo_item ENUM('Cultura', 'Animal') NOT NULL,
    quantidade DECIMAL(10, 2) NOT NULL,
    preco_unitario DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (venda_id, item_id, tipo_item),
    FOREIGN KEY (venda_id) REFERENCES Venda(venda_id)
);

INSERT INTO Produtor (nome, cpf_cnpj, endereco, telefone) VALUES
('João Silva', '111.222.333-44', 'Rua A, 123, Cidade X', '(11) 98765-4321'),
('Maria Oliveira', '555.666.777-88', 'Av. B, 456, Cidade Y', '(22) 91234-5678');


INSERT INTO Fazenda (nome, localizacao, area, produtor_id) VALUES
('Fazenda Esperança', 'Zona Rural, Cidade X', 150.75, 1),
('Sítio Verde', 'Estrada Velha, Cidade Y', 80.50, 2);


INSERT INTO Cultura (nome, tipo, ciclo_produtivo) VALUES
('Soja', 'Grão', '120 dias'),
('Milho', 'Grão', '150 dias'),
('Café', 'Fruta', 'Anual');


INSERT INTO Safra (ano, producao_estimada, producao_real, fazenda_id, cultura_id) VALUES
(2024, 1000.00, 950.50, 1, 1),
(2024, 500.00, 480.20, 1, 2),
(2023, 200.00, 190.00, 2, 3);


INSERT INTO Animal (especie, raca, data_nascimento, fazenda_id) VALUES
('Bovino', 'Nelore', '2022-01-15', 1),
('Suíno', 'Large White', '2023-03-20', 2);


INSERT INTO Fornecedor (nome, tipo, contato) VALUES
('AgroInsumos Ltda', 'Sementes e Fertilizantes', 'contato@agroinsumos.com'),
('Pecuária Forte', 'Rações e Medicamentos', 'vendas@pecuariaforte.com');


INSERT INTO Insumo (nome, categoria, preco) VALUES
('Fertilizante NPK', 'Fertilizante', 150.00),
('Semente de Soja', 'Semente', 250.00),
('Ração Bovinos', 'Ração', 80.00);

INSERT INTO Fornecedor_Insumo (fornecedor_id, insumo_id) VALUES
(1, 1),
(1, 2),
(2, 3);


INSERT INTO Fazenda_Insumo (fazenda_id, insumo_id, quantidade, data_uso) VALUES
(1, 1, 500.00, '2024-03-10'),
(1, 2, 100.00, '2024-02-20'),
(2, 3, 200.00, '2023-11-05');


INSERT INTO Comprador (nome, tipo, contato) VALUES
('Atacadão do Campo', 'Atacadista', 'compras@atacadao.com'),
('Mercado Fresco', 'Varejista', 'contato@mercadofresco.com');


INSERT INTO Venda (data, valor_total, destino, produtor_id, comprador_id) VALUES
('2024-07-01', 15000.00, 'Porto de Santos', 1, 1),
('2024-07-05', 5000.00, 'Mercado Local', 2, 2);


INSERT INTO Venda_Item (venda_id, item_id, tipo_item, quantidade, preco_unitario) VALUES
(1, 1, 'Cultura', 50.00, 300.00);

INSERT INTO Venda_Item (venda_id, item_id, tipo_item, quantidade, preco_unitario) VALUES
(2, 1, 'Animal', 10.00, 500.00);

SELECT * FROM Produtor;

SELECT F.nome AS Fazenda, F.localizacao, P.nome AS Produtor
FROM Fazenda F
JOIN Produtor P ON F.produtor_id = P.produtor_id;

SELECT C.nome AS Cultura, S.ano AS AnoSafra, S.producao_real AS ProducaoRealizada
FROM Safra S
JOIN Cultura C ON S.cultura_id = C.cultura_id
WHERE S.fazenda_id = 1;

SELECT I.nome AS Insumo, I.categoria, I.preco
FROM Insumo I
JOIN Fornecedor_Insumo FI ON I.insumo_id = FI.insumo_id
WHERE FI.fornecedor_id = 1;

SELECT V.data AS DataVenda, V.valor_total AS ValorTotal, P.nome AS Produtor, C.nome AS Comprador
FROM Venda V
JOIN Produtor P ON V.produtor_id = P.produtor_id
JOIN Comprador C ON V.comprador_id = C.comprador_id;

SELECT VI.venda_id, VI.tipo_item, 
       CASE WHEN VI.tipo_item = 'Cultura' THEN CU.nome ELSE AN.especie END AS ItemVendido,
       VI.quantidade, VI.preco_unitario
FROM Venda_Item VI
LEFT JOIN Cultura CU ON VI.tipo_item = 'Cultura' AND VI.item_id = CU.cultura_id
LEFT JOIN Animal AN ON VI.tipo_item = 'Animal' AND VI.item_id = AN.animal_id;

UPDATE Produtor
SET telefone = '(11) 99887-7665'
WHERE produtor_id = 1;

UPDATE Safra
SET producao_real = 980.00
WHERE safra_id = 1;

UPDATE Insumo
SET preco = 160.00
WHERE insumo_id = 1;


