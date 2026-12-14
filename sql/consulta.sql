/*
  A mágica acontece aqui.
  Pra maior agilidade, mantenho as dicas padrão comentadas no WHERE e descomento conforme as dicas vão aparecendo
*/
SELECT
	*
FROM
	weplay.wordless_spy
WHERE
	/* Tira o -- para descomentar */
	UNACCENT(word) ILIKE '%%' AND
	UNACCENT(word) ILIKE '%%' AND
	/*começa com termina com*/ -- UNACCENT(word) ILIKE 'a%a' AND
	/*enésima letra*/ -- UNACCENT(word) ILIKE '_e_p%' AND -- Explicação: A letra deve estar na mesma posição que na palavra (_ significa 1 caractere)
	/*Tem x letras*/ -- LENGTH(word) = 15 AND
	/*sigla*/ -- weplay.fn_acronym(word, 'pt');
	/*Tem x palavras*/ -- weplay.fn_n_words(word, 3) AND
	/*nota musical*/ -- weplay.fn_cliche(word, 'nota musical') AND
	/*estados*/ -- weplay.fn_cliche(word, 'estados') AND
	/*cantora*/ -- weplay.fn_cliche(word, 'cantora') AND
	(COALESCE(hints, '') ILIKE '%%'); -- Não comente a última linha, por causa do AND das anteriores
