USE [Filmes]
GO

-- ============================================================
-- 1 - Buscar o nome e ano dos filmes
-- ============================================================
SELECT Nome, Ano
FROM Filmes;
GO

-- ============================================================
-- 2 - Buscar o nome e ano dos filmes, ordenados por ordem
--     crescente pelo ano
-- ============================================================
SELECT Nome, Ano
FROM Filmes
ORDER BY Ano ASC;
GO

-- ============================================================
-- 3 - Buscar pelo filme "De Volta para o Futuro", trazendo o
--     nome, ano e a duração
-- ============================================================
SELECT Nome, Ano, Duracao
FROM Filmes
WHERE Nome = 'De Volta para o Futuro';
GO

-- ============================================================
-- 4 - Buscar os filmes lançados em 1997
-- ============================================================
SELECT Nome, Ano
FROM Filmes
WHERE Ano = 1997;
GO

-- ============================================================
-- 5 - Buscar os filmes lançados APÓS o ano 2000
-- ============================================================
SELECT Nome, Ano
FROM Filmes
WHERE Ano > 2000;
GO

-- ============================================================
-- 6 - Buscar os filmes com a duração maior que 100 e menor que
--     150, ordenando pela duração em ordem crescente
-- ============================================================
SELECT Nome, Duracao
FROM Filmes
WHERE Duracao > 100 AND Duracao < 150
ORDER BY Duracao ASC;
GO

-- ============================================================
-- 7 - Buscar a quantidade de filmes lançados no ano, agrupando
--     por ano, ordenando pelo ano em ordem decrescente
-- ============================================================
SELECT Ano, COUNT(*) AS QuantidadeFilmes
FROM Filmes
GROUP BY Ano
ORDER BY Ano DESC;
GO

-- ============================================================
-- 8 - Buscar os Atores do gênero masculino, retornando o
--     PrimeiroNome, UltimoNome
-- ============================================================
SELECT PrimeiroNome, UltimoNome
FROM Atores
WHERE Genero = 'M';
GO

-- ============================================================
-- 9 - Buscar os Atores do gênero feminino, retornando o
--     PrimeiroNome, UltimoNome, e ordenando pelo PrimeiroNome
-- ============================================================
SELECT PrimeiroNome, UltimoNome
FROM Atores
WHERE Genero = 'F'
ORDER BY PrimeiroNome ASC;
GO

-- ============================================================
-- 10 - Buscar o nome do filme e o gênero
-- ============================================================
SELECT f.Nome AS Filme, g.Genero
FROM Filmes f
INNER JOIN FilmesGenero fg ON fg.IdFilme = f.Id
INNER JOIN Generos g ON g.Id = fg.IdGenero;
GO

-- ============================================================
-- 11 - Buscar o nome do filme e o gênero do tipo "Mistério"
-- ============================================================
SELECT f.Nome AS Filme, g.Genero
FROM Filmes f
INNER JOIN FilmesGenero fg ON fg.IdFilme = f.Id
INNER JOIN Generos g ON g.Id = fg.IdGenero
WHERE g.Genero = 'Mistério';
GO

-- ============================================================
-- 12 - Buscar o nome do filme e os atores, trazendo o
--      PrimeiroNome, UltimoNome e seu Papel
-- ============================================================
SELECT f.Nome AS Filme, a.PrimeiroNome, a.UltimoNome, ef.Papel
FROM Filmes f
INNER JOIN ElencoFilme ef ON ef.IdFilme = f.Id
INNER JOIN Atores a ON a.Id = ef.IdAtor;
GO
