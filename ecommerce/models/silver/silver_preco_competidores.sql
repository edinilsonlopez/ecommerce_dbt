-- ============================================
-- CAMADA SILVER: Preço Concorrente (Dados Limpos)
-- ============================================
-- Conceito: Segunda camada da arquitetura Medalhão
-- Objetivo: Manter os dados do bronze e adicionar colunas calculadas

SELECT
    id_produto,
    nome_concorrente,
    preco_concorrente,
    data_coleta,
    DATE(data_coleta::timestamp) AS data_coleta_date
FROM {{ ref('bronze_preco_competidores') }}
