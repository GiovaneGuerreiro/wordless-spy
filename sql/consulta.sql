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
	UNACCENT(word) ILIKE '%parte da palavra%' AND
	/*começa com termina com*/ -- UNACCENT(word) ILIKE 'a%a' AND
	/*enésima letra*/ -- UNACCENT(word) ILIKE '_e_p%' AND -- Explicação: A letra deve estar na mesma posição que na palavra (_ é um wildcard que significa 1 caractere)
	/*Tem x letras*/ -- LENGTH(word) = 15 AND
	/*Tem x palavras*/ -- UNACCENT(word) ILIKE '% % %' AND -- Explicação: a quantidade de espaços deve ser 1 a menos que a quantidade de palavras (% é um wildcard que significa qualquer sequência de caracteres)
	/*nota musical*/ -- UNACCENT(word) ILIKE ANY(ARRAY['%do%','%re%','%me%','%fa%','%sol%','%la%','%si%']) AND
	/*estados*/ -- UNACCENT(word) ILIKE ANY(ARRAY['%ac%','%al%','%ap%','%am%','%ba%','%ce%','%df%','%es%','%go%','%ma%','%mt%','%ms%','%mg%','%pa%','%pb%','%pr%','%pe%','%pi%','%rj%','%rn%','%rs%','%ro%','%rr%','%sc%','%sp%','%se%','%to%']) AND
	/*cantora*/ -- UNACCENT(word) ILIKE ANY(ARRAY['%cia%','%sia%','%ivet%','%leite%']) AND
	(COALESCE(hints, '') ILIKE '%%'); -- Não comente a última linha, por causa do AND das anteriores
