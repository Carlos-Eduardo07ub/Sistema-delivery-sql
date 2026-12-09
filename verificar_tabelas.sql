SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
  AND table_type = 'BASE TABLE'
ORDER BY table_name;

SELECT 'categorias_restaurante' AS tabela, COUNT(*) AS registros FROM public.categorias_restaurante
UNION ALL SELECT 'clientes', COUNT(*) FROM public.clientes
UNION ALL SELECT 'enderecos', COUNT(*) FROM public.enderecos
UNION ALL SELECT 'restaurantes', COUNT(*) FROM public.restaurantes
UNION ALL SELECT 'produtos', COUNT(*) FROM public.produtos
UNION ALL SELECT 'entregadores', COUNT(*) FROM public.entregadores
UNION ALL SELECT 'cupons', COUNT(*) FROM public.cupons
UNION ALL SELECT 'pedidos', COUNT(*) FROM public.pedidos
UNION ALL SELECT 'itens_pedido', COUNT(*) FROM public.itens_pedido
UNION ALL SELECT 'pagamentos', COUNT(*) FROM public.pagamentos
UNION ALL SELECT 'avaliacoes', COUNT(*) FROM public.avaliacoes
ORDER BY tabela;

SELECT
    tc.table_name AS tabela,
    kcu.column_name AS coluna,
    ccu.table_name AS tabela_referenciada,
    ccu.column_name AS coluna_referenciada
FROM information_schema.table_constraints AS tc
JOIN information_schema.key_column_usage AS kcu
  ON tc.constraint_name = kcu.constraint_name
 AND tc.table_schema = kcu.table_schema
JOIN information_schema.constraint_column_usage AS ccu
  ON ccu.constraint_name = tc.constraint_name
 AND ccu.table_schema = tc.table_schema
WHERE tc.constraint_type = 'FOREIGN KEY'
  AND tc.table_schema = 'public'
ORDER BY tc.table_name, kcu.column_name;