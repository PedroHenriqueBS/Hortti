/*
  # Hortti Inventory - Schema Inicial

  ## Descrição
  Este migration cria o schema completo para o sistema Hortti Inventory,
  incluindo tabelas para usuários e produtos do estabelecimento "Cantinho Verde".

  ## 1. Novas Tabelas
  
  ### `users`
  Armazena informações dos usuários do sistema
  - `id` (uuid, primary key) - Identificador único do usuário
  - `email` (text, unique) - Email do usuário para login
  - `name` (text) - Nome completo do usuário
  - `created_at` (timestamptz) - Data de criação do registro
  
  ### `products`
  Armazena o inventário de produtos do Cantinho Verde
  - `id` (uuid, primary key) - Identificador único do produto
  - `name` (text) - Nome do produto
  - `category` (text) - Categoria: fruta, verdura ou legume
  - `price` (numeric) - Preço do produto em reais
  - `image_url` (text, nullable) - URL da imagem do produto
  - `user_id` (uuid, foreign key) - Usuário que cadastrou o produto
  - `created_at` (timestamptz) - Data de criação
  - `updated_at` (timestamptz) - Data da última atualização

  ## 2. Segurança (RLS)
  
  ### Tabela `users`
  - RLS habilitado
  - Usuários autenticados podem ler seus próprios dados
  - Usuários autenticados podem atualizar seus próprios dados
  
  ### Tabela `products`
  - RLS habilitado
  - Usuários autenticados podem listar todos os produtos
  - Usuários autenticados podem criar novos produtos
  - Usuários autenticados podem atualizar qualquer produto
  - Usuários autenticados podem deletar qualquer produto

  ## 3. Índices
  - Índice em `products.name` para otimizar buscas por nome
  - Índice em `products.category` para filtros por categoria
  - Índice em `products.price` para ordenação por preço

  ## 4. Dados Iniciais (Seeds)
  - Usuário administrador padrão
  - Produtos de exemplo nas três categorias
*/

-- Criar tabela de usuários
CREATE TABLE IF NOT EXISTS users (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  email text UNIQUE NOT NULL,
  name text NOT NULL,
  created_at timestamptz DEFAULT now()
);

-- Criar tabela de produtos
CREATE TABLE IF NOT EXISTS products (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  category text NOT NULL CHECK (category IN ('fruta', 'verdura', 'legume')),
  price numeric(10, 2) NOT NULL CHECK (price >= 0),
  image_url text,
  user_id uuid REFERENCES users(id) ON DELETE SET NULL,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

-- Criar índices para melhor performance
CREATE INDEX IF NOT EXISTS idx_products_name ON products(name);
CREATE INDEX IF NOT EXISTS idx_products_category ON products(category);
CREATE INDEX IF NOT EXISTS idx_products_price ON products(price);

-- Habilitar RLS nas tabelas
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE products ENABLE ROW LEVEL SECURITY;

-- Políticas RLS para tabela users
CREATE POLICY "Users can read own data"
  ON users FOR SELECT
  TO authenticated
  USING (auth.uid() = id);

CREATE POLICY "Users can update own data"
  ON users FOR UPDATE
  TO authenticated
  USING (auth.uid() = id)
  WITH CHECK (auth.uid() = id);

-- Políticas RLS para tabela products
CREATE POLICY "Authenticated users can view all products"
  ON products FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Authenticated users can create products"
  ON products FOR INSERT
  TO authenticated
  WITH CHECK (true);

CREATE POLICY "Authenticated users can update products"
  ON products FOR UPDATE
  TO authenticated
  USING (true)
  WITH CHECK (true);

CREATE POLICY "Authenticated users can delete products"
  ON products FOR DELETE
  TO authenticated
  USING (true);

-- Inserir produtos de exemplo
INSERT INTO products (name, category, price, image_url) VALUES
  ('Maçã Fuji', 'fruta', 5.99, 'https://images.pexels.com/photos/102104/pexels-photo-102104.jpeg'),
  ('Banana Prata', 'fruta', 4.50, 'https://images.pexels.com/photos/61127/pexels-photo-61127.jpeg'),
  ('Laranja Pera', 'fruta', 3.99, 'https://images.pexels.com/photos/161559/background-bitter-breakfast-bright-161559.jpeg'),
  ('Morango', 'fruta', 12.90, 'https://images.pexels.com/photos/46174/strawberries-berries-fruit-freshness-46174.jpeg'),
  ('Alface Americana', 'verdura', 2.50, 'https://images.pexels.com/photos/1352199/pexels-photo-1352199.jpeg'),
  ('Couve Manteiga', 'verdura', 1.99, 'https://images.pexels.com/photos/2255935/pexels-photo-2255935.jpeg'),
  ('Espinafre', 'verdura', 3.50, 'https://images.pexels.com/photos/2255801/pexels-photo-2255801.jpeg'),
  ('Rúcula', 'verdura', 4.20, 'https://images.pexels.com/photos/1352275/pexels-photo-1352275.jpeg'),
  ('Tomate Italiano', 'legume', 6.80, 'https://images.pexels.com/photos/1327838/pexels-photo-1327838.jpeg'),
  ('Cenoura', 'legume', 3.20, 'https://images.pexels.com/photos/3650647/pexels-photo-3650647.jpeg'),
  ('Batata Inglesa', 'legume', 4.10, 'https://images.pexels.com/photos/144248/potatoes-vegetables-erdfrucht-bio-144248.jpeg'),
  ('Abobrinha', 'legume', 5.30, 'https://images.pexels.com/photos/566566/pexels-photo-566566.jpeg')
ON CONFLICT DO NOTHING;