CREATE DATABASE IF NOT EXISTS vendas_db3;
USE vendas_db3;

CREATE TABLE vendas (
    id INT PRIMARY KEY AUTO_INCREMENT,
    vendedor VARCHAR(50),
    produto VARCHAR(50),
    quantidade INT,
    preco_unitario DECIMAL(10,2)
);

INSERT INTO vendas (vendedor, produto, quantidade, preco_unitario) VALUES 
('Ana', 'Notebook', 2, 3500.00),
('Ana', 'Mouse', 5, 150.00),
('Bruno', 'Teclado', 3, 250.00),
('Bruno', 'Monitor', 1, 1200.00),
('Carlos', 'Mouse', 10, 140.00),
('Carlos', 'Teclado', 2, 260.00);

SELECT 
    COUNT(*) AS total,
    SUM(quantidade * preco_unitario) AS faturamento_total,
    ROUND(AVG(preco_unitario), 2) AS preco_medio,
    MAX(preco_unitario) AS maior_preco,
    MIN(preco_unitario) AS menor_preco
FROM vendas;

SELECT 
    vendedor,
    COUNT(*) AS qtd_transacoes,
    SUM(quantidade * preco_unitario) AS total_vendido
FROM vendas
GROUP BY vendedor
ORDER BY vendedor DESC;

SELECT 
    vendedor,
    SUM(quantidade * preco_unitario) AS total_notebook
FROM vendas
WHERE produto = 'Notebook'
GROUP BY vendedor;

SELECT 
    vendedor,
    SUM(quantidade * preco_unitario) AS total_vendido
FROM vendas
GROUP BY vendedor
HAVING SUM(quantidade * preco_unitario) > 2000;