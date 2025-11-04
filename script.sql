-- Primeiro criar a tabela
CREATE TABLE tb_teste_trigger(
  cod_teste_trigger SERIAL PRIMARY KEY,
  texto VARCHAR(200)  -- Corrigido: "exto" para "texto"
);

-- Depois criar as funções
CREATE OR REPLACE FUNCTION fn_depois_de_um_insert()
RETURNS TRIGGER
LANGUAGE plpgsql AS $$
BEGIN
 RAISE NOTICE 'Trigger foi chamado depois de um INSERT';
 RETURN NULL; -- Para AFTER triggers, RETURN NULL é ok
END;
$$;

CREATE OR REPLACE FUNCTION fn_antes_de_um_insert() 
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
  RAISE NOTICE 'Trigger chamado antes do insert';
  RETURN NEW; -- Para BEFORE triggers, deve retornar NEW para permitir o INSERT
END;
$$;

-- Agora criar os triggers
CREATE OR REPLACE TRIGGER tg_depois_de_um_insert
AFTER INSERT ON tb_teste_trigger
FOR EACH STATEMENT
 EXECUTE FUNCTION fn_depois_de_um_insert();

CREATE OR REPLACE TRIGGER tg_antes_de_um_insert
BEFORE INSERT ON tb_teste_trigger
FOR EACH ROW -- Alterado para FOR EACH ROW para funcionar com RETURN NEW
 EXECUTE FUNCTION fn_antes_de_um_insert();

-- Finalmente testar os inserts
INSERT INTO tb_teste_trigger(texto) VALUES ('testando trigger de novo...');
INSERT INTO tb_teste_trigger (texto) VALUES ('testando trigger');

SELECT * FROM tb_teste_trigger;

CREATE OR REPLACE 

CREATE OR REPLACE TRIGGER tg_antes_de_um_insert2
BEFORE INSERT ON tb_teste_trigger
FOR STATEMENT
 EXECUTE PROCEDURE fn_antes_de_um_insert();

CREATE OR REPLACE TRIGGER tg_depois_de_um_insert2
AFTER INSERT ON tb_teste_trigger
FOR STATEMENT
 EXECUTE PROCEDURE fn_depois_de_um_insert();

 INSERT INTO tb_teste_trigger(texto) VALUES ('e agora?');

 