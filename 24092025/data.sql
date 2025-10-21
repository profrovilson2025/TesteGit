CREATE PROCEDURE sp_livro_atualizar (
  IN p_id INT, IN p_titulo VARCHAR(200), IN p_autor INT, IN p_editora INT,
  IN p_genero INT, IN p_ano SMALLINT, IN p_isbn VARCHAR(32), IN p_novo_total INT
)
BEGIN
  DECLARE v_disp INT; DECLARE v_total INT;
  SELECT quantidade_disponivel, quantidade_total INTO v_disp, v_total
  FROM livros WHERE id = p_id FOR UPDATE;

  UPDATE livros
     SET titulo = p_titulo, autor = p_autor, editora = p_editora, genero = p_genero,
         ano = p_ano, isbn = p_isbn,
         quantidade_total = p_novo_total,
         quantidade_disponivel = GREATEST(0, LEAST(p_novo_total, v_disp + (p_novo_total - v_total)))
   WHERE id = p_id;
END;


DROP PROCEDURE IF EXISTS sp_livro_excluir $$
CREATE PROCEDURE sp_livro_excluir (IN p_id INT)
BEGIN
    DELETE FROM livros WHERE id = p_id;
END $$

DELIMITER ;