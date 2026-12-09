-- Execute uma vez no MySQL Workbench para ter categorias e testar a tela de Produto.
-- Nao cria telas ou metodos adicionais. Nao apaga dados existentes.
USE papelaria;
INSERT INTO categoria (nome_categoria)
SELECT 'Cadernos' WHERE NOT EXISTS (SELECT 1 FROM categoria WHERE nome_categoria='Cadernos');
INSERT INTO categoria (nome_categoria)
SELECT 'Canetas e lapis' WHERE NOT EXISTS (SELECT 1 FROM categoria WHERE nome_categoria='Canetas e lapis');
INSERT INTO categoria (nome_categoria)
SELECT 'Materiais de escritorio' WHERE NOT EXISTS (SELECT 1 FROM categoria WHERE nome_categoria='Materiais de escritorio');
SELECT * FROM categoria;
