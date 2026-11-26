CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;

CREATE TABLE vendas (
    id_pedido INT PRIMARY KEY,
    cliente VARCHAR(50),
    categoria VARCHAR(30),
    valor DECIMAL(10, 2),
    quantidade INT,
    status VARCHAR(20),
    data_venda DATE
);

INSERT INTO vendas VALUES
(1, 'Ana Silva', 'Smartphones', 2500.00, 1, 'Concluido', '2026-01-10'),
(2, 'Carlos Souza', 'Acessórios', 150.00, 3, 'Concluído', '2026-01-12'),
(3, 'Ana Silva', 'Notebooks', 4800.00, 1, 'Concluído', '2026-01-15'),
(4, 'Beatriz Lima', 'Smartphones', 3200.00, 1, 'Cancelado', '2026-01-18'),
(5, 'João Pedro', 'Acessórios', 80.00, 2, 'Concluído', '2026-02-02'),
(6, 'Carlos Souza', 'Notebooks', 5100.00, 1, 'Concluído', '2026-02-05'),
(7, 'Mariana Costa', 'Smartphones', 2900.00, 2, 'Concluído', '2026-02-10'),
(8, 'João Pedro', 'Monitores', 1200.00, 1, 'Concluído', '2026-02-14'),
(9, 'Beatriz Lima', 'Acessórios', 220.00, 4, 'Concluído', '2026-02-20'),
(10, 'Ana Silva', 'Monitores', 1350.00, 1, 'Cancelado', '2026-02-25');

-- Questão 1: Contagem simples
SELECT COUNT(*) AS total_pedidos
FROM vendas;

-- Questão 2: Faturamento e Ticket Médio
SELECT 
    SUM(valor) AS faturamento_total,
    ROUND(AVG(valor), 2) AS ticket_medio
FROM vendas
WHERE status = 'Concluído';

-- Questão 3: Extremos (Menor e Maior)
SELECT 
    MIN(valor) AS menor_valor,
    MAX(valor) AS maior_valor
FROM vendas
WHERE status = 'Concluído';

-- Questão 4: Agrupamento por categoria
SELECT 
    categoria,
    SUM(valor) AS faturamento_total,
    SUM(quantidade) AS total_itens_vendidos
FROM vendas
WHERE status = 'Concluído'
GROUP BY categoria
ORDER BY faturamento_total DESC;

-- Questão 5: Filtrando grupos (Clientes acima de 3000)
SELECT 
    cliente,
    SUM(valor) AS total_gasto
FROM vendas
WHERE status = 'Concluído'
GROUP BY cliente
HAVING SUM(valor) > 3000.00;

-- Questão 6: Desafio Bônus
SELECT 
    categoria,
    COUNT(*) AS total_pedidos_concluidos,
    ROUND(AVG(valor), 2) AS ticket_medio,
    (MAX(valor) - MIN(valor)) AS diferenca_maior_menor
FROM vendas
WHERE status = 'Concluído'
GROUP BY categoria;