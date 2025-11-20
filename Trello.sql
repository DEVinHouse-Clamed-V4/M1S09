/* Trello */
-- CARD 01
SELECT c.nome, p.valor
FROM cliente c
JOIN pedidos p ON c.id_cliente = p.fk_cliente;

-- CARD 02
-- parte 1
SELECT DATE_TRUNC('month', data) AS mes, SUM(valor) AS total
FROM pedidos
GROUP BY mes
ORDER BY mes;

-- parte 2
SELECT fk_cliente, COUNT(*) AS qtd_pedidos
FROM pedidos
GROUP BY fk_clinte;

SELECT c.nome, COUNT(*) AS qtd_pedidos
FROM pedidos p 
JOIN cliente c
ON p.fk_cliente = c.id_cliente
GROUP BY c.nome;

-- CARD 03
WITH total_por_cliente AS (
	SELECT fk_cliente, SUM(valor) AS total
	FROM pedidos p
	GROUP BY fk_cliente
)
SELECT * 
FROM total_por_cliente
WHERE total > 500

-- CARD 04
-- parte 01
SELECT id_pedido, DATE_PART('month', data) AS mes FROM pedidos;

-- parte 02
SELECT CONCAT(nome, ' - ', email) AS contato FROM clientes;



