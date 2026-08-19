# DIO - Trilha .NET - Desafio de Banco de Dados

## Descrição

Para este desafio foi solicitado que fosse realizada uma consulta no banco de dados com o objetivo de trazer alguns dados para análises. Utilizando os conhecimentos adquiridos no módulo de banco de dados da trilha .NET, implementei o desafio proposto pelo Expert.

## Contexto

Este projeto simula o banco de dados de um site de filmes, onde são armazenados dados sobre os filmes e seus atores. O banco é composto pelas seguintes tabelas:

- **Filmes**: armazena informações dos filmes (nome, ano, duração).
- **Atores**: armazena informações dos atores (primeiro nome, último nome, gênero).
- **Generos**: armazena os gêneros dos filmes.
- **ElencoFilme**: relacionamento N:N entre filmes e atores (um ator pode atuar em vários filmes, e um filme pode ter vários atores).
- **FilmesGenero**: relacionamento N:N entre filmes e gêneros (um filme pode ter mais de um gênero).

## Estrutura do repositório

- `Script Filmes.sql` — script de criação do banco `Filmes`, das tabelas e da carga inicial de dados.
- `Consultas.sql` — as 12 consultas SQL solicitadas pelo desafio, já resolvidas e comentadas.

## Como executar

1. Abra o SQL Server Management Studio (ou outra ferramenta de sua preferência) conectado a uma instância do SQL Server.
2. Execute o arquivo `Script Filmes.sql` para criar o banco `Filmes`, as tabelas e popular os dados.
3. Execute o arquivo `Consultas.sql` para rodar as 12 consultas do desafio.

## Consultas realizadas

1. Nome e ano dos filmes.
2. Nome e ano dos filmes, ordenados crescente pelo ano.
3. Nome, ano e duração do filme "De Volta para o Futuro".
4. Filmes lançados em 1997.
5. Filmes lançados após o ano 2000.
6. Filmes com duração entre 100 e 150 minutos, ordenados crescente pela duração.
7. Quantidade de filmes lançados por ano, agrupados por ano.
8. Atores do gênero masculino (PrimeiroNome, UltimoNome).
9. Atores do gênero feminino (PrimeiroNome, UltimoNome), ordenados pelo PrimeiroNome.
10. Nome do filme e o gênero.
11. Nome do filme e gênero do tipo "Mistério".
12. Nome do filme, atores (PrimeiroNome, UltimoNome) e seu Papel.

## Tecnologias utilizadas

- SQL Server (T-SQL)
- Trilha .NET — DIO (Digital Innovation One)
