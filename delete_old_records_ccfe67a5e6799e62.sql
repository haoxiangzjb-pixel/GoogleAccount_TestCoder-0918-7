-- Consulta SQL para excluir registros antigos
-- Substitua 'sua_tabela' pelo nome da tabela e 'data_coluna' pela coluna de data

DELETE FROM sua_tabela
WHERE data_coluna < CURRENT_DATE - INTERVAL '365 days';

-- Exemplos para diferentes SGBDs:

-- PostgreSQL:
-- DELETE FROM sua_tabela WHERE data_coluna < NOW() - INTERVAL '1 year';

-- MySQL:
-- DELETE FROM sua_tabela WHERE data_coluna < DATE_SUB(NOW(), INTERVAL 1 YEAR);

-- SQL Server:
-- DELETE FROM sua_tabela WHERE data_coluna < DATEADD(YEAR, -1, GETDATE());

-- Oracle:
-- DELETE FROM sua_tabela WHERE data_coluna < ADD_MONTHS(SYSDATE, -12);
