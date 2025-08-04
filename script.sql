-- 1. Criação do banco de dados
CREATE DATABASE ComaBem;
USE ComaBem;

-- 2. Tabela Restaurante
CREATE TABLE Restaurante (
    ID_Restaurante INT identity PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Geolocalizacao VARCHAR(100),
    Tipo_Culinaria VARCHAR(50)
);

-- 3. Tabela Prato
CREATE TABLE Prato (
    ID_Prato INT identity PRIMARY KEY,
    Nome_Prato VARCHAR(100) NOT NULL,
    Foto_Prato TEXT,
    Ranking TINYINT CHECK (Ranking BETWEEN 1 AND 5),
    Recomendacoes TEXT,
    ID_Restaurante INT,
    FOREIGN KEY (ID_Restaurante) REFERENCES Restaurante(ID_Restaurante)
);

-- 4. Inserções de exemplo
INSERT INTO Restaurante (Nome, Geolocalizacao, Tipo_Culinaria)
VALUES ('Sushi Top', '-23.5505, -46.6333', 'Japonês');

INSERT INTO Prato (Nome_Prato, Foto_Prato, Ranking, Recomendacoes, ID_Restaurante)
VALUES ('Sashimi Especial', 'https://imagens.com/sashimi.jpg', 5, 'Delicioso!', 1);

-- 5. Alterações de exemplo
UPDATE Restaurante SET Tipo_Culinaria = 'Japonesa' WHERE ID_Restaurante = 1;

-- 6. Consulta de pratos por restaurante
SELECT r.Nome AS Restaurante, p.Nome_Prato, p.Ranking
FROM Restaurante r
JOIN Prato p ON r.ID_Restaurante = p.ID_Restaurante;

-- 7. Exclusão de prato
DELETE FROM Prato WHERE ID_Prato = 1;

-- 8. Criação de usuários e permissões (MySQL exemplo)
CREATE USER 'usuario_leitura'@'localhost' IDENTIFIED BY 'senha123';
GRANT SELECT ON ComaBem.* TO 'usuario_leitura'@'localhost';

CREATE USER 'usuario_admin'@'localhost' IDENTIFIED BY 'admin123';
GRANT ALL PRIVILEGES ON ComaBem.* TO 'usuario_admin'@'localhost';
