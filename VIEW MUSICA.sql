USE  mscs;

CREATE VIEW VW_MSC_ALBUM_ARTISTA AS
SELECT bc.nm_nome AS artista,a.nm_nome AS album,m.nm_musicas AS musica
FROM TB_MUSICAS AS m
INNER JOIN TB_ALBUNS AS a ON m.fk_id_album = a.id_album
INNER JOIN TB_BANDAS_E_CANTORES AS bc ON a.fk_id_bc = bc.id_bc;

SELECT * FROM VW_MSC_ALBUM_ARTISTA;

CREATE VIEW VW_ALBUNS_ARTISTA AS
SELECT bc.nm_nome AS artista,a.nm_nome AS album,a.dt_lancamento AS data_lancamento,a.genero_album AS genero
FROM TB_ALBUNS AS a
INNER JOIN TB_BANDAS_E_CANTORES AS bc ON a.fk_id_bc = bc.id_bc;

SELECT * FROM VW_ALBUNS_ARTISTA;

CREATE VIEW VW_ARTISTAS_ORDEM_DECRESCENTE AS
SELECT nm_nome AS artista
FROM TB_BANDAS_E_CANTORES;

SELECT * FROM VW_ARTISTAS_ORDEM_DECRESCENTE;

CREATE VIEW VW_ALBUNS_POR_ANO AS
SELECT YEAR(dt_lancamento) AS ano,COUNT(id_album) AS quantidade_albuns
FROM TB_ALBUNS
GROUP BY YEAR(dt_lancamento)
ORDER BY ano;

SELECT * FROM VW_ALBUNS_POR_ANO WHERE ano = 2000;

CREATE VIEW VW_MUSICAS_ANTES_2000 AS
SELECT m.nm_musicas AS musica,bc.nm_nome AS artista,a.nm_nome AS album,	a.dt_lancamento
FROM TB_MUSICAS AS m
JOIN TB_ALBUNS AS a ON m.fk_id_album = a.id_album
JOIN TB_BANDAS_E_CANTORES AS bc ON a.fk_id_bc = bc.id_bc
WHERE YEAR(a.dt_lancamento) < 2000
ORDER BY a.dt_lancamento;

SELECT * FROM VW_MUSICAS_ANTES_2000;

CREATE VIEW VW_ARTISTAS_ALBUNS_1990_E_2000 AS
SELECT bc.nm_nome AS artista
FROM TB_BANDAS_E_CANTORES AS bc
WHERE EXISTS (

    SELECT a1.fk_id_bc	
    FROM TB_ALBUNS AS a1 
    WHERE a1.fk_id_bc = bc.id_bc 
    AND (a1.dt_lancamento) < 1990
)
AND EXISTS (
   
    SELECT a2.fk_id_bc
    FROM TB_ALBUNS AS a2 
    WHERE a2.fk_id_bc = bc.id_bc 
    AND (a2.dt_lancamento) > 2010
);

SELECT * FROM VW_ARTISTAS_ALBUNS_1990_E_2000;