USE master
IF DB_ID('Leitura_Viva') IS NOT NULL
   DROP DATABASE Leitura_Viva
CREATE DATABASE Leitura_Viva;
GO
USE Leitura_Viva;


-- ==============================================================
-- TABELA: EDITORA
-- ==============================================================
 	CREATE TABLE Editora (
    CNPJ_Editora   VARCHAR(14) PRIMARY KEY NOT NULL,
    Nome           VARCHAR(100) NOT NULL,
    Email          VARCHAR(100),
    Telefone       VARCHAR(20),
    Endereco       VARCHAR(100));
---- ==============================================================
---- TABELA: CATEGORIA
---- ==============================================================
	CREATE TABLE Categoria (
    ID_Categoria   INTEGER IDENTITY (1000,10) PRIMARY KEY NOT NULL,
    Descricao      VARCHAR(250) NOT NULL,
    Nome_Categoria VARCHAR(250));
---- ==============================================================
---- TABELA: LIVRO
---- ==============================================================
	CREATE TABLE Livro (
    ID_Livro        INTEGER IDENTITY (1000,10) PRIMARY KEY NOT NULL,
    Titulo          VARCHAR(150) NOT NULL,
    Ano_Publicado   DATE DEFAULT GETDATE() CHECK (Ano_Publicado <= GETDATE()),
    Numero_Pagina   INTEGER,
    Editora         VARCHAR(100) NOT NULL,
    Estoque         INTEGER DEFAULT 0 CHECK (Estoque >= 0),
    CNPJ_Editora    VARCHAR(14),
    ID_Categoria    INTEGER,
    CONSTRAINT FK_Livro_Editora FOREIGN KEY (CNPJ_Editora)
    REFERENCES Editora (CNPJ_Editora),
	CONSTRAINT FK_Livro_Categoria FOREIGN KEY (ID_Categoria)
    REFERENCES Categoria (ID_Categoria));
---- ==============================================================
---- TABELA: LIVRO_EMPRESTIMO
---- ==============================================================
	CREATE TABLE Livro_Emprestimo (
    ID_Livro        INTEGER NOT NULL,
    ID_Emprestimo   INTEGER NOT NULL,
    Data_Devolucao  DATE);
---- ==============================================================
---- TABELA: CLIENTE
---- ==============================================================
    CREATE TABLE CLIENTE(
    ID_Cliente  INT PRIMARY KEY NOT NULL,
    Nome        VARCHAR(50) NOT NULL,
	Telefone    VARCHAR(50),
	CHECK (
    Telefone NOT LIKE '%[^0-9]%' AND
    LEN(Telefone) BETWEEN 10 AND 11),
	Email VARCHAR(255) NOT NULL,
	CHECK (
    Email LIKE '%_@_%._%')
	);
---- ==============================================================
---- TABELA: EMPRESTIMO
---- ==============================================================
    CREATE TABLE EMPRESTIMO(
	ID_Emprestimo   INTEGER PRIMARY KEY NOT NULL,
	Data_Emprestimo DATE NOT NULL,
	Status          VARCHAR(50),
	ID_Cliente      INTEGER REFERENCES Cliente (ID_Cliente));
---- ==============================================================
---- TABELA: CLIENTE_PJ
---- ==============================================================
    CREATE TABLE CLIENTE_PJ(
	CNPJ_Cliente CHAR (14) PRIMARY KEY NOT NULL,
	CHECK (LEN (CNPJ_Cliente) = 14),
	Razao_Social VARCHAR(150),
	ID_Cliente INT NOT NULL,
	FOREIGN KEY (ID_Cliente) REFERENCES CLIENTE(ID_Cliente) ON DELETE CASCADE);
---- ==============================================================
---- TABELA: CLIENTE_PF
---- ==============================================================
    CREATE TABLE CLIENTE_PF(
	CPF_Cliente CHAR(11) PRIMARY KEY NOT NULL,
	CHECK(LEN (CPF_Cliente) = 11),
	Endereco VARCHAR(255),

	ID_Cliente INT NOT NULL,
	FOREIGN KEY (ID_Cliente) REFERENCES CLIENTE(ID_Cliente) ON DELETE CASCADE);
---- ==============================================================
---- TABELA: MULTA
---- ==============================================================
    CREATE TABLE MULTA(
    ID_Multa INTEGER IDENTITY PRIMARY KEY NOT NULL,
    Data_Multa DATE NOT NULL,
    Valor_Multa DECIMAL NOT NULL,
    ID_Cliente INT NOT NULL,
    ID_Livro INT NOT NULL,
    FOREIGN KEY (ID_Cliente) REFERENCES CLIENTE(ID_Cliente) ON DELETE CASCADE,
    FOREIGN KEY (ID_Livro) REFERENCES Livro(ID_Livro)
    );
---- ==============================================================
---- INSERÇÃO DE DADOS
---- ==============================================================
INSERT INTO Cliente (ID_Cliente, Nome, Telefone, Email)

VALUES
	(6000, 'Ana Beatriz da Silva Monteiro',        '(11) 91234-5678',    'ana.monteiro@email.com'),
	(6002, 'Carla Daniela Oliveira Fernandes',     '(31) 93456-7890',    'carla.fernandes@email.com'),           
	(6003, 'Diego Rafael Santos de Almeida',       '(41) 98765-1234',    'diego.almeida@email.com'),
	(6004, 'Elisa Maria Pereira Gonçalves',        '(51) 97654-3210',    'elisa.goncalves@email.com'),
	(6005, 'Felipe Augusto Martins de Castro',     '(61) 94567-8901',    'felipe.castro@email.com'),
	(6006, 'Gabriela Cristina Rocha Vasconcelos',  '(71) 95678-9012',    'gabriela.vasconcelos@email.com'),
	(6007, 'Henrique Eduardo Alves da Cunha',      '(81) 96789-0123',    'henrique.cunha@email.com'),
	(6008, 'Isabel Vitória Fernandes de Carvalho', '(91) 97890-1234',    'isabel.carvalho@email.com'),
	(6009, 'João Pedro Ribeiro Machado',           '(85) 98901-2345',    'joao.machado@email.com');
	 PRINT 'Cadastro concluído com sucesso!'

INSERT INTO Cliente_PJ (CNPJ_Cliente, Razao_Social, ID_Cliente)

VALUES
    ('12345678000190', 'Monteiro Serviços Ltda',            6000),
	('98765432000112', 'Costa & Souza Comércio ME',         6001),
	('11222333000144', 'Fernandes Consultoria Empresarial', 6002),
	('22333444000155', 'Almeida Transportes e Logística',   6003),
	('33444555000166', 'Gonçalves Tecnologia e Inovação',   6004);

INSERT INTO Cliente_PF (CPF_Cliente, Endereco, ID_Cliente)

VALUES
    ('12345678900', 'Rua M, 16,   Serjipe',        6005),
	('98765432111', 'Rua S, 16,   Recife',         6006), 
	('45678912322', 'Rua I, 90,	  Recife',         6007),
	('78912345633', 'Rua V, 56,	  Curitiba',       6008),
	('32165498744', 'Rua G, 1903, Porto Alegre',   6009);

INSERT INTO Editora (CNPJ_Editora, Nome, Email, Telefone, Endereco)

	VALUES 
	('12345678000100', 'Editora Alpha', 'contato@alpha.com', '11-98765-4321', 'Rua A, 123, São Paulo'),
	('98765432000199', 'Editora Beta',  'contato@beta.com',  '21-91234-5678', 'Av. B, 456, Rio de Janeiro'),
	('11122233000144', 'Editora Gama',  'contato@gama.com',  '31-99876-5432', 'Praça C, 789, Belo Horizonte'),
	('55566677000122', 'Editora Delta', 'delta@delta.com',   '41-92345-1122', 'Rua D, 890, Curitiba'),
	('33344455000133', 'Editora Ômega', 'omega@omega.com',   '51-93456-2233', 'Av. E, 234, Porto Alegre');

INSERT INTO Categoria (Descricao, Nome_Categoria)

	VALUES 
	('Livros de computação quântica',	  'Ciência Computacional'),
	('Livros de Romance',			      'Romance'),
	('Livros de História Européia',       'História'),
	('Livros de Desenvolvimento Pessoal', 'Autoajuda'),
	('Livros de Programação e TI',		  'Tecnologia'),
	('Livros de Psicologia',			  'Psicologia'),
	('Livros de Fantasia e Ficção',       'Fantasia'),
	('Livros de Economia e Negócios',	  'Administração');

INSERT INTO Livro (Titulo, Ano_Publicado, Numero_Pagina, Editora, Estoque, CNPJ_Editora, ID_Categoria)

	VALUES
	('Matemática Essencial',					'1979-10-12', 224, 'Editora Alpha', 10, '12345678000100', 1000),
	('Romeu e Julieta',							'1597-01-01', 200, 'Editora Beta',  5,  '98765432000199', 1010),
	('O Guia do Mochileiro das Galáxias',		'2015-08-20', 350, 'Editora Gama',  15, '11122233000144', 1020),
	('O Poder do Hábito',						'2012-03-01', 280, 'Editora Delta', 8,  '55566677000122', 1030),
	('Psicologia das Cores',					'2014-06-11', 320, 'Editora Ômega', 12, '33344455000133', 1040),
	('Clean Code',								'2008-08-11', 464, 'Editora Alpha', 7,  '12345678000100', 1050),
	('Harry Potter e a Pedra Filosofal',		'1997-06-26', 309, 'Editora Beta',  25, '98765432000199', 1060),
	('O Senhor dos Anéis: A Sociedade do Anel', '1954-07-29', 423, 'Editora Gama',  18, '11122233000144', 1060),
	('A Estratégia do Oceano Azul',				'2005-02-03', 320, 'Editora Ômega', 10, '33344455000133', 1070),
    ('Matemática Aritimética',				    '1980-10-12', 226, 'Editora Alpha', 10, '12345678000100', 1000);

INSERT INTO Livro_Emprestimo (ID_Emprestimo, ID_Livro, Data_Devolucao)

VALUES
	(5000, 1010, '2025-11-20'),
	(5001, 1020, '2025-11-25'),
	(5002, 1030, NULL),           -- Aguardando devolução
	(5003, 1040, '2025-12-01'),
	(5004, 1050, NULL),
	(5005, 1060, '2025-11-15'),
	(5006, 1070, '2025-12-05'),
	(5007, 1080, NULL),
	(5008, 1090, '2025-12-10'),
	(5009, 1010, NULL);
	
INSERT INTO Emprestimo (ID_Emprestimo, Data_Emprestimo, Status, ID_Cliente)

VALUES
    (5000, '2025-10-20', 'Em andamento', '6000'),
	(5001, '2025-10-25', 'Em andamento', '6001'),
	(5002, '2025-10-25', 'Em atraso',    '6002'),           
	(5003, '2025-09-01', 'Concluído',    '6003'),
	(5004, '2025-10-25', 'Em atraso',    '6004'),
	(5005, '2025-09-15', 'Em andamento', '6005'),
	(5006, '2025-08-05', 'Concluído',    '6006'),
	(5007, '2025-10-25', 'Em atraso',    '6007'),
	(5008, '2025-11-10', 'Concluído',    '6008'),
	(5009, '2025-10-25', 'Em atraso',    '6009');
	PRINT ('Seu emprestimo foi concluído')

INSERT INTO Multa (Data_Multa, Valor_Multa, ID_CLiente, ID_Livro)

VALUES
    ('2025-10-26', 01.00, '6002', 1030),
    ('2025-10-26', 01.00, '6004', 1050),
    ('2025-10-26', 01.00, '6007', 1080),
    ('2025-10-26', 01.00, '6009', 1010);

-----------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------

-- ==============================================================
-- CONSULTAS DE TESTE / RELATÓRIOS
-- ==============================================================

 --Relação de Categorias e seus Livros
	SELECT 
    C.Descricao, 
    L.Titulo
	FROM Categoria AS C
	INNER JOIN Livro AS L ON C.ID_Categoria = L.ID_Categoria;

 --Relatorio dos Emprestimos : Concluído 
    SELECT 
    C.ID_Cliente,
    C.Nome,
    COUNT(E.ID_Emprestimo) AS Numero_Emprestimos,
    'Empréstimo concluído' AS Situacao
    FROM Cliente AS C
    INNER JOIN Emprestimo AS E
    ON C.ID_Cliente = E.ID_Cliente
    WHERE E.Status = 'Concluído'
    GROUP BY C.ID_Cliente, C.Nome;

 --Relatorio dos Emprestimos : Em Andamento
    SELECT 
    C.ID_Cliente,
    C.Nome,
    COUNT(E.ID_Emprestimo) AS Numero_Emprestimos,
    'Empréstimo em andamento' AS Situacao
    FROM Cliente AS C
    INNER JOIN Emprestimo AS E
    ON C.ID_Cliente = E.ID_Cliente
    WHERE E.Status = 'Em andamento'
    GROUP BY C.ID_Cliente, C.Nome;

 --Relatorio dos Emprestimos : Em Atraso
    SELECT 
    C.ID_Cliente,
    C.Nome,
    COUNT(E.ID_Emprestimo) AS Numero_Emprestimos,
    'Empréstimo em atraso' AS Situacao
    FROM Cliente AS C
    INNER JOIN Emprestimo AS E
    ON C.ID_Cliente = E.ID_Cliente
    WHERE E.Status = 'Em atraso'
    GROUP BY C.ID_Cliente, C.Nome;
 
--Relatório de Livros e Editoras
	SELECT 
    L.Titulo AS 'Título do Livro',
    E.Nome AS 'Nome da Editora'
	FROM Livro AS L
	INNER JOIN Editora AS E ON L.CNPJ_Editora = E.CNPJ_Editora;

--Estatísticas Gerais (Group By + Funções de Agregação)
	SELECT 
    C.Nome_Categoria AS Categoria,
    E.Nome AS Editora,
    COUNT(L.ID_Livro) AS 'Qtd de Livros',
    SUM(L.Estoque) AS 'Soma do Estoque',
    AVG(L.Numero_Pagina) AS 'Média de Páginas',
    MAX(L.Numero_Pagina) AS 'Máximo de Páginas',
    MIN(L.Numero_Pagina) AS 'Mínimo de Páginas'
	FROM Livro AS L

	INNER JOIN Editora AS E ON L.CNPJ_Editora = E.CNPJ_Editora
	INNER JOIN Categoria AS C ON L.ID_Categoria = C.ID_Categoria

	GROUP BY 
    C.Nome_Categoria,
    E.Nome

	ORDER BY 
    C.Nome_Categoria, E.Nome;

--Consulta com Empréstimos
	SELECT	
    L.Titulo,
    LE.ID_Livro,
    LE.ID_Emprestimo
	FROM Livro AS L
	INNER JOIN Livro_Emprestimo AS LE ON L.ID_Livro = LE.ID_Livro;

--Quantidade total de categorias
	SELECT COUNT(*) AS Qtd_Categorias FROM Categoria;

--Adicionar estoque de Livros
	UPDATE Livro
	SET Estoque = Estoque +1
	WHERE Titulo = 'Romeu e Julieta'; --pode colocar outros livros também 

--Deletar estoque de Livros
	UPDATE Livro
	SET Estoque = Estoque -1
	WHERE Titulo = 'Romeu e Julieta'; --pode colocar outros livros também 

--Atualizar nome
	UPDATE Cliente 
	SET nome = 'Ana Beatriz da Silva Monteiro'
	WHERE ID_Cliente = 6000; --pode ser outros nomes 

--Atualizar telefone
	UPDATE Cliente
	SET telefone = '(31) 93456-7890'
	WHERE ID_Cliente = 6003; --pode ser outros números

--Atualizar email
	UPDATE Cliente 
	SET email = 'elisa.goncalves@email.com'
	WHERE ID_Cliente = 6004; --pode ser outros emails

--Atualizar CPF(PF)
	UPDATE Cliente_PF
	SET CPF_Cliente = '98765432111'
	WHERE ID_Cliente = 6006; --pode ser outros CPF

--Atualizar endereço
	UPDATE Cliente_PF 
	SET Endereco = 'Rua Z, 49, Amapá'
	WHERE ID_Cliente = 6004; --pode ser outros endereços

--Atualizar CNPJ(PJ)
	UPDATE Cliente_PJ
	SET CNPJ_Cliente = '11222333000144'
	WHERE ID_Cliente = 6002; --pode ser outros CNPJ

--Atualizar razão social
	UPDATE Cliente_PJ
	SET razao_social = 'Gonçalves Tecnologia e Inovação'
	WHERE ID_Cliente = 6004; --pode ser outras razões sociais

--Deletar livros duplicados no catálogo
	DELETE FROM Livro
	WHERE ID_Livro NOT IN (
    SELECT MIN(ID_Livro)
    FROM Livro
    GROUP BY Titulo);

--Deletar cliente PF
	DELETE FROM CLIENTE_PF WHERE ID_Cliente = 1

--Deletar cliente
	DELETE FROM CLIENTE_PJ WHERE ID_Cliente = 1

--Bloqueio de emprestimo em situação de atraso

	GO
	CREATE TRIGGER trg_BloqueiaEmprestimoSeAtrasado
	ON EMPRESTIMO
	INSTEAD OF INSERT
	AS
	BEGIN
--Verifica se algum cliente da inserção tem empréstimo atrasado
    IF EXISTS (
    SELECT 1
	FROM EMPRESTIMO e
    JOIN inserted i ON e.ID_Cliente = i.ID_Cliente
    WHERE e.Status = 'Em atraso'
    )
    BEGIN
    RAISERROR('O cliente possui empréstimo atrasado. Novo empréstimo bloqueado.', 16, 1);
    RETURN;
    END;
	
--Caso contrário, registrar o empréstimo normalmente
    INSERT INTO EMPRESTIMO (ID_Emprestimo, Data_Emprestimo, Status, ID_Cliente)
    SELECT ID_Emprestimo, Data_Emprestimo, Status, ID_Cliente
    FROM inserted;
	END;
	GO

--Verifica se algum cliente que está sendo deletado
--possui empréstimos que NÃO estão concluído

	GO
	CREATE TRIGGER trg_SoRemoveClienteConcluido
	ON CLIENTE
	INSTEAD OF DELETE
	AS
	BEGIN

	IF EXISTS (
	SELECT 1
	FROM EMPRESTIMO e
	JOIN deleted d ON e.ID_Cliente = d.ID_Cliente
	WHERE e.Status <> 'Concluído'
	)
	BEGIN
	RAISERROR('O cliente não pode ser removido: existem empréstimos pendentes ou atrasados.', 16, 1);
	RETURN;
	END;

--Se estiver tudo concluído, pode deletar
	DELETE FROM CLIENTE
	WHERE ID_Cliente IN (SELECT ID_Cliente FROM deleted);
	END;
	GO

--Remover livros que não estão associados a pedidos

    GO
    CREATE PROCEDURE RemoverLivro
    @ID_Livro INT,
    @Confirmar BIT  --1 = sim, 0 = não
    AS
    BEGIN

--Confirmação obrigatória
    IF @Confirmar = 0
    BEGIN
    RAISERROR('Remoção cancelada pelo usuário.', 10, 1);
    RETURN;
    END;

--Verifica se o livro existe
    IF NOT EXISTS (SELECT 1 FROM Livro WHERE ID_Livro = @ID_Livro)
    BEGIN
    RAISERROR('Livro não encontrado.', 16, 1);
    RETURN;
    END;

--Verifica estoque
    IF EXISTS (
    SELECT 1 FROM Livro
    WHERE ID_Livro = @ID_Livro
    AND Estoque <= 0
    )
    BEGIN
    RAISERROR('Livro não pode ser removido: estoque igual a 0.', 16, 1);
    RETURN;
    END;

--Verifica associação com pedidos (empréstimos)
    IF EXISTS (
    SELECT 1
    FROM Livro_Emprestimo
    WHERE ID_Livro = @ID_Livro
    )
    BEGIN
    RAISERROR('O livro está associado a pedidos/empréstimos e não pode ser removido.', 16, 1);
    RETURN;
    END;

--Remoção permitida
    DELETE FROM Livro WHERE ID_Livro = @ID_Livro;

    PRINT 'Livro removido com sucesso!';
    END;
    GO

    EXEC RemoverLivro 1000, 1;

    EXEC RemoverLivro 1000, 0;

   

--Buscar Pedido por ID_Emprestimo

    GO
    CREATE PROCEDURE BuscarEmprestimo
    @ID_Emprestimo INT
    AS
    BEGIN
--Dados do empréstimo + cliente
    SELECT 
    e.ID_Emprestimo,
    e.Data_Emprestimo,
    e.Status,
    c.ID_Cliente,
    c.Nome AS Nome_Cliente,
    c.Email,
    c.Telefone
    FROM EMPRESTIMO e
    JOIN CLIENTE c ON e.ID_Cliente = c.ID_Cliente
    WHERE e.ID_Emprestimo = @ID_Emprestimo;

--Livros associados ao empréstimo
    SELECT 
    le.ID_Livro,
    l.Titulo,
    l.Estoque,
    le.Data_Devolucao
    FROM Livro_Emprestimo le
    JOIN Livro l ON l.ID_Livro = le.ID_Livro
    WHERE le.ID_Emprestimo = @ID_Emprestimo;

    PRINT 'Busca realizada com sucesso!';
    END;
    GO

    EXEC BuscarEmprestimo 100;

--Atualizar dados do empréstimo (exceto status)

    GO
    CREATE PROCEDURE AtualizarEmprestimo
    @ID_Emprestimo INT,
    @ID_Cliente INT,
    @Data_Emprestimo DATE
    AS
    BEGIN
    IF NOT EXISTS (SELECT 1 FROM EMPRESTIMO WHERE ID_Emprestimo = @ID_Emprestimo)
    BEGIN
    RAISERROR('O empréstimo informado não existe.', 16, 1);
    RETURN;
    END;

    UPDATE EMPRESTIMO
    SET 
    ID_Cliente = @ID_Cliente,
    Data_Emprestimo = @Data_Emprestimo
    WHERE ID_Emprestimo = @ID_Emprestimo;

    PRINT 'Dados do empréstimo atualizados com sucesso!';
    END;
    GO

    EXEC AtualizarEmprestimo 100, 5, '2025-01-20';

--Atualizar apenas o STATUS do empréstimo

    GO
    CREATE PROCEDURE AtualizarStatusEmprestimo
    @ID_Emprestimo INT,
    @Status VARCHAR(50)
    AS
    BEGIN
    IF NOT EXISTS (SELECT 1 FROM EMPRESTIMO WHERE ID_Emprestimo = @ID_Emprestimo)
    BEGIN
    RAISERROR('O empréstimo informado não existe.', 16, 1);
    RETURN;
    END;

    UPDATE EMPRESTIMO
    SET Status = @Status
    WHERE ID_Emprestimo = @ID_Emprestimo;

    PRINT 'Status atualizado com sucesso!';
    END;
    GO

    EXEC AtualizarStatusEmprestimo 100, 'Concluído';

--Remover livro do empretimo

    GO
	CREATE OR ALTER PROCEDURE RemoverLivroDoEmprestimo
    @ID_Emprestimo INT,
	@ID_Livro INT,
	@Confirmar BIT
	AS
	BEGIN
    SET NOCOUNT ON;

--1) Verifica confirmação
    IF @Confirmar = 0
    BEGIN
    RAISERROR ('Operação cancelada pelo usuário.', 16, 1);
    RETURN;
    END;


--2) Verifica se o empréstimo existe
    IF NOT EXISTS (SELECT 1 FROM Emprestimo WHERE ID_Emprestimo = @ID_Emprestimo)
    BEGIN
    RAISERROR ('Empréstimo não encontrado.', 16, 1);
    RETURN;
    END;


--3) Verifica status = Em andamento
    IF NOT EXISTS (
    SELECT 1 
    FROM Emprestimo 
    WHERE ID_Emprestimo = @ID_Emprestimo
    AND Status = 'Em andamento'
    )
    BEGIN
    RAISERROR ('È possível remover livros de empréstimos com status Em andamento.', 16, 1);
    RETURN;
    END;


--4) Verifica se o livro está associado ao empréstimo
    IF NOT EXISTS (
    SELECT 1
    FROM Livro_Emprestimo
    WHERE ID_Emprestimo = @ID_Emprestimo
    AND ID_Livro = @ID_Livro
    )
    BEGIN
    RAISERROR ('Este livro não está vinculado a este empréstimo.', 16, 1);
    RETURN;
    END;


--5) Remove o livro do empréstimo
    DELETE FROM Livro_Emprestimo
    WHERE ID_Emprestimo = @ID_Emprestimo
    AND ID_Livro = @ID_Livro;


--6) Atualiza o status se não houver mais livros
    IF NOT EXISTS (
    SELECT 1 
    FROM Livro_Emprestimo 
    WHERE ID_Emprestimo = @ID_Emprestimo
    )
    BEGIN
    UPDATE Emprestimo
    SET Status = 'Vazio'
    WHERE ID_Emprestimo = @ID_Emprestimo;
    END;


--7) Mensagem final
    PRINT 'Livro removido com sucesso e empréstimo atualizado.';
    END;
    GO

    EXEC RemoverLivroDoEmprestimo 2000, 1000, 1;

--Buscar Editoras
    GO 
    CREATE OR ALTER FUNCTION BuscarEditoras
    (
    @Nome VARCHAR(100) = NULL,
    @CNPJ VARCHAR(14) = NULL,
    @Email VARCHAR(100) = NULL
    )
    RETURNS TABLE
    AS
    RETURN
    (
    SELECT 
    Nome,
    Email,
    Telefone,
    CNPJ_Editora
    FROM Editora
    WHERE
    (@Nome IS NULL  OR Nome LIKE '%' + @Nome + '%') AND
    (@CNPJ IS NULL  OR CNPJ_Editora = @CNPJ) AND
    (@Email IS NULL OR Email LIKE '%' + @Email + '%')
    );
    GO

    SELECT * FROM BuscarEditoras('Saraiva', NULL, NULL);

--Atualizar Editora
    GO
    CREATE OR ALTER PROCEDURE AtualizarEditora
    @CNPJ VARCHAR(14),
    @Nome VARCHAR(100),
    @Email VARCHAR(100),
    @Telefone VARCHAR(20)
    AS
    BEGIN
    SET NOCOUNT ON;

--1) Verificar se a editora existe
    IF NOT EXISTS (SELECT 1 FROM Editora WHERE CNPJ_Editora = @CNPJ)
    BEGIN
    RAISERROR ('Editora não encontrada.', 16, 1);
    RETURN;
    END;

--2) Atualizar dados
    UPDATE Editora
    SET 
    Nome = @Nome,
    Email = @Email,
    Telefone = @Telefone
    WHERE CNPJ_Editora = @CNPJ;

--3) Mensagem final
    PRINT 'Editora atualizada com sucesso.';
    END;
    GO

    EXEC AtualizarEditora
    @CNPJ = '12345678000199',
    @Nome = 'Editora Nova',
    @Email = 'contato@nxt.com',
    @Telefone = '11988887777';

--Remover Editora
    GO
    CREATE OR ALTER PROCEDURE RemoverEditora
    @CNPJ_Editora VARCHAR(14),
    @Confirmacao BIT -- 1 = confirmar, 0 = cancelar
    AS
    BEGIN
    SET NOCOUNT ON;

--1) Verificar se a editora existe
    IF NOT EXISTS (SELECT 1 FROM Editora WHERE CNPJ_Editora = @CNPJ_Editora)
    BEGIN
    RAISERROR('Editora não encontrada.', 16, 1);
    RETURN;
    END;

 --2) Verificar se existem livros vinculados
    IF EXISTS (SELECT 1 FROM Livro WHERE CNPJ_Editora = @CNPJ_Editora)
    BEGIN
    RAISERROR('Não é possível remover: existem livros cadastrados para esta Editora.', 16, 1);
    RETURN;
    END;

--3)Verificar confirmação
    IF @Confirmacao = 0
    BEGIN
    RAISERROR('A remoção foi cancelada pelo usuário.', 16, 1);
    RETURN;
    END;

--4)Remover a editora
    DELETE FROM Editora
    WHERE CNPJ_Editora = @CNPJ_Editora;

    PRINT 'Editora removida com sucesso.';
    END;
    GO

    EXEC RemoverEditora 
    @CNPJ_Editora = '12345678901234',
    @Confirmacao = 1;
	
    EXEC RemoverEditora 
    @CNPJ_Editora = '12345678901234',
    @Confirmacao = 0;

--Multa por atraso

    CREATE INDEX idx_emprestimo_cliente_data
    ON Emprestimo (ID_Cliente, Data_Emprestimo);