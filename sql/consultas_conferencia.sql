-- Pergunta 1: vendas e lucro mês a mês
SELECT mes,
       ROUND(SUM(sales), 2)  AS vendas,
       ROUND(SUM(profit), 2) AS lucro
FROM vendas
GROUP BY mes
ORDER BY mes;

-- Pergunta 2: subcategorias com prejuízo
SELECT category,
       sub_category,
       ROUND(SUM(profit), 2) AS lucro
FROM vendas
GROUP BY category, sub_category
HAVING SUM(profit) < 0
ORDER BY lucro;

-- Pergunta 3: margem de lucro por região
SELECT region,
       ROUND(SUM(profit) / SUM(sales) * 100, 1) AS margem_pct
FROM vendas
GROUP BY region
ORDER BY margem_pct DESC;

-- Pergunta 4: dias médios de envio por modo
SELECT ship_mode,
       ROUND(AVG(dias_envio), 1) AS dias_medios
FROM vendas
GROUP BY ship_mode
ORDER BY dias_medios;