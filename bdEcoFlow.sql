SE EcoFlow;
GO
 
CREATE TABLE Usuario
(
   id INT IDENTITY PRIMARY KEY,
   nome VARCHAR(100) NOT NULL,
   username VARCHAR(100) NOT NULL UNIQUE,
   password VARCHAR(100) NOT NULL,
   nivelAcesso VARCHAR(10) NULL,
   foto VARBINARY(MAX) NULL,
   dataCadastro SMALLDATETIME NOT NULL,
   dataAtualizacao SMALLDATETIME NULL,
   statusUsuario VARCHAR(20) NOT NULL
);
GO
 
INSERT INTO Usuario (nome, username, password, nivelAcesso, foto, dataCadastro, dataAtualizacao, statusUsuario)
VALUES 
('Fulano da Silva', 'fulano@email.com.br', '$2a$10$Su2UIixHK/L2kAMDQAB1AusVsF6eEzwVoyU/hUBnQKtc78yGO0nzi', 'ADMIN', NULL, GETDATE(), NULL, 'ATIVO'),
('Beltrana de Sá', 'beltrana@email.com.br', '$2a$10$Su2UIixHK/L2kAMDQAB1AusVsF6eEzwVoyU/hUBnQKtc78yGO0nzi', 'USER', NULL, GETDATE(), NULL, 'ATIVO'),
('Sicrana de Oliveira', 'sicrana@email.com.br', '$2a$10$Su2UIixHK/L2kAMDQAB1AusVsF6eEzwVoyU/hUBnQKtc78yGO0nzi', 'USER', NULL, GETDATE(), NULL, 'ATIVO');
GO

 
 
CREATE TABLE Categoria
(
    id INT IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);
GO
 
INSERT INTO Categoria (nome) VALUES 
('Plastico'),
('Madeira'),
('Papel'),
('Vidro'),
('Metal');
GO
 
CREATE TABLE Produto
(
    id INT IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao VARCHAR(400) NOT NULL,
    dataCadastro SMALLDATETIME NOT NULL,
    foto VARBINARY(MAX) NULL,
    telefone VARCHAR(20) NULL,
    email VARCHAR(100) NULL,
    usuario_id INT NOT NULL,
    categoria_id INT NOT NULL,
    status_produto VARCHAR(10) NOT NULL,
 
    FOREIGN KEY (usuario_id) REFERENCES Usuario(id),
    FOREIGN KEY (categoria_id) REFERENCES Categoria(id)
);
GO
 
INSERT INTO Produto (nome, descricao, dataCadastro, usuario_id, categoria_id, status_produto)
VALUES 
('Metal', 'Bottom do Naruto Uzumaki feito com tampa de latinha', GETDATE(), 1, 3, 'ATIVO'),
('Plastico', 'Boneco de plástico artesanal', GETDATE(), 2, 1, 'ATIVO'),
('Madeira', 'Colheres de madeira para doação', GETDATE(), 3, 2, 'ATIVO');
GO
 
CREATE TABLE Avaliacao
(
    id INT IDENTITY PRIMARY KEY,
    produto_id INT NOT NULL,
    usuario_id INT NOT NULL,
    dataCadastro SMALLDATETIME NOT NULL,
    comentario VARCHAR(400) NULL,
 
    FOREIGN KEY (produto_id) REFERENCES Produto(id),
    FOREIGN KEY (usuario_id) REFERENCES Usuario(id)
);
GO
 
INSERT INTO Avaliacao (produto_id, usuario_id, dataCadastro, comentario)
VALUES 
(1, 2, GETDATE(), 'Muito bom atendimento, recomendo!'),
(1, 3, GETDATE(), 'Boa negociação, mas atrasou um pouco.'),
(2, 1, GETDATE(), 'Produto chegou amassado.');
GO
 
SELECT * FROM Usuario;
SELECT * FROM Categoria;
SELECT * FROM Produto;
SELECT * FROM Avaliacao;


 
-- DELETE