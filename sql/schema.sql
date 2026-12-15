/* Esse schema é no PostgreSQL

Exemplos de inserção

	-- Sem dicas
	INSERT INTO weplay.wordless_spy (word) VALUES
		('palavra 1'),
		('palavra 2');
		
	-- Com dicas
	INSERT INTO weplay.wordless_spy (word, hints) VALUES
		('palavra 1', 'magia|avada quedavra;'),
		('palavra 2', 'magia|avada quedavra;escola de samba|ala;');
	
	Obs: Eu escolhi fazer o campo de dicas como texto nesse formato (dica|significado;dica|significado), mas poderia ser um campo JSON/JSONB também.
	
 */

CREATE TABLE weplay.wordless_spy (
	id_word INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY,
	word TEXT NOT NULL,
	hints TEXT,
	is_checked BOOL NOT NULL DEFAULT TRUE,
	dt_record TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
);

ALTER TABLE weplay.wordless_spy ADD CONSTRAINT pk_wordless_spy PRIMARY KEY (id_word);
ALTER TABLE weplay.wordless_spy ADD CONSTRAINT uq_wordless_spy_word UNIQUE(word);


-- Função que bate a palavra contra múltiplas opções de um mesmo tema, se algo bater, retorna TRUE
CREATE OR REPLACE FUNCTION weplay.fn_cliche(p_word TEXT, p_cliche TEXT)
RETURNS BOOLEAN
IMMUTABLE
LANGUAGE plpgsql
AS
$function$
BEGIN
	IF p_cliche = 'estados' THEN
		RETURN UNACCENT(p_word) ILIKE ANY(ARRAY['%ac%','%al%','%ap%','%am%','%ba%','%ce%','%df%','%es%','%go%','%ma%','%mt%','%ms%','%mg%','%pa%','%pb%','%pr%','%pe%','%pi%','%rj%','%rn%','%rs%','%ro%','%rr%','%sc%','%sp%','%se%','%to%']);
	ELSEIF p_cliche = 'cantora' THEN
		RETURN UNACCENT(p_word) ILIKE ANY(ARRAY['%cia%','%sia%','%ivet%','%leite%','%monta%']);
	ELSEIF p_cliche = 'nota musical' THEN
		RETURN UNACCENT(p_word) ILIKE ANY(ARRAY['%do%','%re%','%mi%','%fa%','%sol%','%la%','%si%']);
	END IF;
END;
$function$;


-- Função que verifica se a entrada bate com a quantidade de palavras informada
CREATE OR REPLACE FUNCTION weplay.fn_n_words(p_word TEXT, p_words INTEGER)
RETURNS BOOLEAN
IMMUTABLE
LANGUAGE plpgsql
AS
$function$
DECLARE
	v_ilike TEXT;
BEGIN
	v_ilike := '%' || REPEAT(' %', p_words - 1);
	RETURN p_word ILIKE v_ilike AND p_word NOT ILIKE (v_ilike || ' %')::TEXT;
END;
$function$;


-- Função que bate as iniciais da palavra contra uma sigla/acrônimo, se bater, retorna TRUE
CREATE OR REPLACE FUNCTION weplay.fn_acronym(p_word TEXT, p_acronym TEXT)
RETURNS BOOLEAN
IMMUTABLE
LANGUAGE plpgsql
AS
$function$
DECLARE
	v_ilike TEXT;
BEGIN
	v_ilike := SUBSTRING(p_acronym, 1, 1);
	FOR i IN 2..LENGTH(p_acronym) LOOP
		v_ilike = v_ilike || '% ' || SUBSTRING(p_acronym, i, 1);
	END LOOP;
	v_ilike = v_ilike || '%';
	RETURN p_word ILIKE v_ilike OR p_word ILIKE ('% ' || v_ilike)::TEXT;
END;
$function$;
