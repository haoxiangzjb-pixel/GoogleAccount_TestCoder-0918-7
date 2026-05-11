-- Consulta SQL para excluir registros antigos
-- Substitua 'sua_tabela' pelo nome da tabela desejada
-- Substitua 'data_criacao' pelo nome da coluna de data
-- Ajuste o intervalo de tempo conforme necessário (ex: 90 dias)

DELETE FROM sua_tabela
WHERE data_criacao < NOW() - INTERVAL '90 days';

-- Alternativa usando uma data específica:
-- DELETE FROM sua_tabela WHERE data_criacao < '2024-01-01';

-- Para PostgreSQL com timestamp:
-- DELETE FROM sua_tabela WHERE created_at < CURRENT_TIMESTAMP - INTERVAL '90 days';

-- Para MySQL/MariaDB:
-- DELETE FROM sua_tabela WHERE created_at < DATE_SUB(NOW(), INTERVAL 90 DAY);

-- Para SQL Server:
-- DELETE FROM sua_tabela WHERE created_at < DATEADD(day, -90, GETDATE());

-- Para Oracle:
-- DELETE FROM sua_tabela WHERE created_at < SYSDATE - 90;
