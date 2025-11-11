# Hortti Inventory

![Status](https://img.shields.io/badge/status-ready-brightgreen)
![Build](https://img.shields.io/badge/build-passed-brightgreen)
![License](https://img.shields.io/badge/license-MIT-blue)

## ✅ Visão Geral
O **Hortti Inventory** é uma aplicação de gestão de produtos que permite cadastrar, atualizar, remover e listar produtos de forma simples e eficiente. A aplicação conta com autenticação de usuários, interface responsiva e funcionalidades avançadas de busca e ordenação, garantindo praticidade no controle de estoque.

---

## ✅ Características Principais
- Cadastro, edição e exclusão de produtos (CRUD completo)  
- Autenticação de usuários via JWT  
- Busca e filtragem de produtos por nome, categoria e preço  
- Ordenação de produtos por diversos critérios (preço, data de criação, nome)  
- Interface responsiva para desktop e mobile  
- Row Level Security (RLS) configurada para acesso seguro aos dados  
- Pré-cadastro de 12 produtos de exemplo para testes  

---

## ✅ Stack Tecnológico
**Frontend**:   
- React  
- Tailwind CSS  
- TypeScript  

**Backend / Banco de Dados**:  
- Supabase (PostgreSQL)  
- JWT para autenticação  
- Políticas RLS para segurança  
- APIs RESTful para integração  

---

## ✅ Instalação Passo a Passo
1. Clone o repositório:
```bash
git clone https://github.com/PedroHenriqueBS/Hortti.git
cd Hortti
```
2. Instale as dependências:
```bash
npm install
```
3. Configure variáveis de ambiente (.env) com credenciais Supabase:
```bash
VITE_SUPABASE_URL=your_supabase_url
VITE_SUPABASE_ANON_KEY=your_anon_key
```
4. Rode a aplicação em modo de desenvolvimento:
```bash
npm run dev

```

## ✅ Estrutura do projeto

```bash
Hortti-Inventory/
├─ components/       
├─ lib/              
├─ pages/            
├─ contexts/                       
├─ .env              
├─ package.json
└─ README.md
```

## ✅ Guia de Uso

- Login: Entre com email e senha registrados

- Dashboard: Visualize todos os produtos

- Cadastrar Produto: Clique em "Adicionar Produto" e preencha os campos

- Editar Produto: Clique no ícone de edição do produto desejado

- Excluir Produto: Clique no ícone de lixeira e confirme a ação

- Busca e Filtro: Utilize a barra de pesquisa ou filtros por categoria/preço



