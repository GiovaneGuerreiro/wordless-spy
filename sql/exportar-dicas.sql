-- Traz as dicas em JSON, no formato do arquivo dicas.json (na raiz do repositório)
WITH cte_hint AS (
	SELECT
		id_word,
		word,
		'"dica": "' || SPLIT_PART(SPLIT_PART(WS.hints, ';', s.n), '|', 1) || '", '
		|| '"valor": "' || SPLIT_PART(SPLIT_PART(WS.hints, ';', s.n), '|', 2) || '"' AS "hint"
	FROM
		weplay.wordless_spy WS
	JOIN GENERATE_SERIES(1, 50, 1) s(n) ON
			SPLIT_PART(WS.hints, ';', s.n) != ''
	WHERE
		UNACCENT(word) ILIKE '%%' AND
		UNACCENT(word) ILIKE '%%' AND
		hints IS NOT NULL
	ORDER BY
		id_word ASC,
		s.n ASC
), cte_json AS (
	SELECT
		'{"id": ' || CH.id_word
		|| ', "palavra": "' || CH.word || '", '
		|| '"dicas": [{' || string_agg(CH.hint, '},{') || '}]}' AS "record"
	FROM
		cte_hint CH
	GROUP BY
		CH.id_word,
		CH.word
)
SELECT
	('[' || string_agg(CJ.record, ',') || ']')::JSON AS "hints"
FROM
	cte_json CJ;
