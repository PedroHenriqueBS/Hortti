/*
  # Fix user_id constraint in products table

  ## Descrição
  Remove e redefine a constraint de chave estrangeira para permitir user_id NULL.

  ## Mudanças
  - Remove a constraint existente
  - Redefine permitindo valores NULL
*/

ALTER TABLE products DROP CONSTRAINT products_user_id_fkey;

ALTER TABLE products 
ALTER COLUMN user_id DROP NOT NULL;

ALTER TABLE products 
ADD CONSTRAINT products_user_id_fkey 
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL;