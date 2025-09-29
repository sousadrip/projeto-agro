# Modelagem Lógica do Banco de Dados Agro

Com base no Diagrama Entidade-Relacionamento (DER) conceitual fornecido, a modelagem lógica do banco de dados `agro_db` foi desenvolvida, transformando as entidades em tabelas e definindo seus atributos, tipos de dados, chaves primárias e chaves estrangeiras. O objetivo é garantir a coerência com o modelo conceitual e preparar a estrutura para a modelagem física.

## Tabelas e Atributos

A seguir, são detalhadas as tabelas com seus respectivos atributos, tipos de dados e definições de chaves.

### Tabela: `Produtor`
Representa os produtores rurais cadastrados no sistema.

| Atributo    | Tipo de Dados      | Chave      | Descrição                               |
| :---------- | :----------------- | :--------- | :-------------------------------------- |
| `produtor_id` | `INT`              | `PK`       | Identificador único do produtor         |
| `nome`        | `VARCHAR(255)`     |            | Nome completo do produtor               |
| `cpf_cnpj`    | `VARCHAR(18)`      | `UNIQUE`   | CPF ou CNPJ do produtor (único)         |
| `endereco`    | `VARCHAR(255)`     |            | Endereço do produtor                    |
| `telefone`    | `VARCHAR(20)`      |            | Telefone de contato do produtor         |

### Tabela: `Fazenda`
Representa as fazendas pertencentes aos produtores.

| Atributo      | Tipo de Dados      | Chave      | Descrição                               |
| :------------ | :----------------- | :--------- | :-------------------------------------- |
| `fazenda_id`  | `INT`              | `PK`       | Identificador único da fazenda          |
| `nome`        | `VARCHAR(255)`     |            | Nome da fazenda                         |
| `localizacao` | `VARCHAR(255)`     |            | Localização geográfica da fazenda       |
| `area`        | `DECIMAL(10, 2)`   |            | Área total da fazenda em hectares       |
| `produtor_id` | `INT`              | `FK`       | Referência ao produtor proprietário     |

### Tabela: `Cultura`
Representa os tipos de culturas agrícolas.

| Atributo      | Tipo de Dados      | Chave      | Descrição                               |
| :------------ | :----------------- | :--------- | :-------------------------------------- |
| `cultura_id`  | `INT`              | `PK`       | Identificador único da cultura          |
| `nome`        | `VARCHAR(255)`     | `UNIQUE`   | Nome da cultura (ex: Soja, Milho)       |
| `tipo`        | `VARCHAR(100)`     |            | Tipo da cultura (ex: Grão, Fruta)       |
| `ciclo_produtivo` | `VARCHAR(100)`     |            | Duração do ciclo produtivo da cultura   |

### Tabela: `Safra`
Representa as safras cultivadas em uma fazenda, associando fazendas e culturas.

| Atributo          | Tipo de Dados      | Chave      | Descrição                               |
| :---------------- | :----------------- | :--------- | :-------------------------------------- |
| `safra_id`        | `INT`              | `PK`       | Identificador único da safra            |
| `ano`             | `INT`              |            | Ano da safra                            |
| `producao_estimada` | `DECIMAL(10, 2)`   |            | Produção estimada em toneladas          |
| `producao_real`   | `DECIMAL(10, 2)`   |            | Produção real em toneladas              |
| `fazenda_id`      | `INT`              | `FK`       | Referência à fazenda onde a safra ocorreu |
| `cultura_id`      | `INT`              | `FK`       | Referência à cultura da safra           |

### Tabela: `Animal`
Representa os animais criados nas fazendas.

| Atributo          | Tipo de Dados      | Chave      | Descrição                               |
| :---------------- | :----------------- | :--------- | :-------------------------------------- |
| `animal_id`       | `INT`              | `PK`       | Identificador único do animal           |
| `especie`         | `VARCHAR(100)`     |            | Espécie do animal (ex: Bovino, Suíno)   |
| `raca`            | `VARCHAR(100)`     |            | Raça do animal                          |
| `data_nascimento` | `DATE`             |            | Data de nascimento do animal            |
| `fazenda_id`      | `INT`              | `FK`       | Referência à fazenda onde o animal é criado |

### Tabela: `Fornecedor`
Representa os fornecedores de insumos.

| Atributo        | Tipo de Dados      | Chave      | Descrição                               |
| :-------------- | :----------------- | :--------- | :-------------------------------------- |\n| `fornecedor_id` | `INT`              | `PK`       | Identificador único do fornecedor       |
| `nome`          | `VARCHAR(255)`     |            | Nome do fornecedor                      |
| `tipo`          | `VARCHAR(100)`     |            | Tipo de fornecedor (ex: Sementes, Adubos) |
| `contato`       | `VARCHAR(255)`     |            | Informações de contato do fornecedor    |

### Tabela: `Insumo`
Representa os insumos utilizados nas fazendas.

| Atributo      | Tipo de Dados      | Chave      | Descrição                               |
| :------------ | :----------------- | :--------- | :-------------------------------------- |
| `insumo_id`   | `INT`              | `PK`       | Identificador único do insumo           |
| `nome`        | `VARCHAR(255)`     | `UNIQUE`   | Nome do insumo (ex: Fertilizante, Semente) |
| `categoria`   | `VARCHAR(100)`     |            | Categoria do insumo                     |
| `preco`       | `DECIMAL(10, 2)`   |            | Preço unitário do insumo                |

### Tabela: `Fornecedor_Insumo` (Tabela Associativa)
Representa a relação N:M entre `Fornecedor` e `Insumo`.

| Atributo        | Tipo de Dados      | Chave      | Descrição                               |
| :-------------- | :----------------- | :--------- | :-------------------------------------- |
| `fornecedor_id` | `INT`              | `PK, FK`   | Referência ao fornecedor                |
| `insumo_id`     | `INT`              | `PK, FK`   | Referência ao insumo                    |

### Tabela: `Fazenda_Insumo` (Tabela Associativa)
Representa a relação N:M entre `Fazenda` e `Insumo`.

| Atributo     | Tipo de Dados      | Chave      | Descrição                               |
| :----------- | :----------------- | :--------- | :-------------------------------------- |
| `fazenda_id` | `INT`              | `PK, FK`   | Referência à fazenda                    |
| `insumo_id`  | `INT`              | `PK, FK`   | Referência ao insumo                    |
| `quantidade` | `DECIMAL(10, 2)`   |            | Quantidade de insumo utilizada          |
| `data_uso`   | `DATE`             |            | Data de uso do insumo                   |

### Tabela: `Comprador`
Representa os compradores dos produtos agrícolas.

| Atributo        | Tipo de Dados      | Chave      | Descrição                               |
| :-------------- | :----------------- | :--------- | :-------------------------------------- |
| `comprador_id`  | `INT`              | `PK`       | Identificador único do comprador        |
| `nome`          | `VARCHAR(255)`     |            | Nome do comprador                       |
| `tipo`          | `VARCHAR(100)`     |            | Tipo de comprador (ex: Atacadista, Varejista) |
| `contato`       | `VARCHAR(255)`     |            | Informações de contato do comprador     |

### Tabela: `Venda`
Representa as transações de venda de produtos agrícolas.

| Atributo        | Tipo de Dados      | Chave      | Descrição                               |
| :-------------- | :----------------- | :--------- | :-------------------------------------- |
| `venda_id`      | `INT`              | `PK`       | Identificador único da venda            |
| `data`          | `DATE`             |            | Data da venda                           |
| `valor_total`   | `DECIMAL(10, 2)`   |            | Valor total da venda                    |
| `destino`       | `VARCHAR(255)`     |            | Destino da venda                        |
| `produtor_id`   | `INT`              | `FK`       | Referência ao produtor que realizou a venda |
| `comprador_id`  | `INT`              | `FK`       | Referência ao comprador                 |

### Tabela: `Venda_Item` (Tabela Associativa)
Representa os itens vendidos em uma transação, associando vendas a culturas/animais.

| Atributo      | Tipo de Dados      | Chave      | Descrição                               |
| :------------ | :----------------- | :--------- | :-------------------------------------- |
| `venda_id`    | `INT`              | `PK, FK`   | Referência à venda                      |
| `item_id`     | `INT`              | `PK`       | Identificador do item na venda          |
| `tipo_item`   | `VARCHAR(50)`      |            | Tipo do item (Cultura ou Animal)        |
| `cultura_id`  | `INT`              | `FK`       | Referência à cultura (se `tipo_item` for Cultura) |
| `animal_id`   | `INT`              | `FK`       | Referência ao animal (se `tipo_item` for Animal) |
| `quantidade`  | `DECIMAL(10, 2)`   |            | Quantidade do item vendido              |
| `preco_unitario` | `DECIMAL(10, 2)`   |            | Preço unitário do item                  |
