/* Esse schema é no PostgreSQL */

CREATE TABLE weplay.wordless_spy (
	id_word INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY,
	word TEXT NOT NULL,
	hints TEXT,
	is_checked BOOL NOT NULL DEFAULT TRUE,
	dt_record TIMESTAMP(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6)
);

ALTER TABLE weplay.wordless_spy ADD CONSTRAINT pk_wordless_spy PRIMARY KEY (id_word);
ALTER TABLE weplay.wordless_spy ADD CONSTRAINT uq_wordless_spy_word UNIQUE(word);

/* Exemplos de inserção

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
