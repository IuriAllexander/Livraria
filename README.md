# 📚 Leitura Viva — Sistema de Gerenciamento de Biblioteca

Projeto de banco de dados desenvolvido para simular o gerenciamento de uma biblioteca, permitindo o controle de livros, clientes, editoras, categorias, empréstimos e multas.

O projeto foi desenvolvido utilizando **SQL Server** e teve como foco a modelagem de banco de dados relacional, consultas SQL, procedimentos armazenados, triggers, funções e otimização de consultas.

## 🛠️ Tecnologias Utilizadas

* Microsoft SQL Server
* SQL
* T-SQL

## 👥 Equipe

Projeto desenvolvido em equipe com **4 integrantes**.

## 🗄️ Estrutura do Banco de Dados

O banco de dados possui aproximadamente **9 tabelas**:

* Editora
* Categoria
* Livro
* Livro_Emprestimo
* Cliente
* Emprestimo
* Cliente_PJ
* Cliente_PF
* Multa

Essas tabelas foram estruturadas para representar os principais processos de gerenciamento de uma biblioteca.

## ⚙️ Funcionalidades

O projeto contempla funcionalidades relacionadas a:

* Cadastro e gerenciamento de livros;
* Organização de livros por categorias;
* Gerenciamento de editoras;
* Cadastro de clientes pessoa física e pessoa jurídica;
* Controle de empréstimos;
* Relacionamento entre livros e empréstimos;
* Controle de multas;
* Consultas e relatórios sobre os dados da biblioteca.

## 🔍 Consultas SQL

Foram desenvolvidas aproximadamente **9 consultas e relatórios principais**, explorando recursos do SQL para recuperação e análise dos dados armazenados.

Também foram utilizadas operações de manipulação de dados, incluindo:

* `SELECT`
* `INSERT`
* `UPDATE`
* `DELETE`

## ⚡ Recursos Avançados

Além da estrutura de tabelas e consultas, o projeto utiliza recursos do SQL Server, incluindo:

* **5 Stored Procedures**
* **2 Triggers**
* **1 Função de Tabela**
* **1 Índice**

Esses recursos foram utilizados para automatizar operações, centralizar regras de banco de dados e melhorar a organização e o acesso aos dados.

## 📂 Estrutura do Projeto

```text
Leitura_Viva/
│
├── Banco de Dados
│   ├── Criação do Banco
│   ├── Criação das Tabelas
│   ├── Relacionamentos
│   └── Inserção de Dados
│
├── Consultas SQL
│   ├── Consultas
│   ├── Relatórios
│   ├── UPDATE
│   └── DELETE
│
├── Procedures
│
├── Triggers
│
├── Funções
│
└── Índices
```

## 🚀 Como Executar

1. Clone este repositório:

```bash
git clone <URL_DO_REPOSITORIO>
```

2. Abra o **SQL Server Management Studio (SSMS)**.

3. Abra o arquivo SQL do projeto.

4. Execute o script para criar o banco de dados e suas tabelas.

5. Execute as consultas, procedures, triggers e demais recursos disponíveis no projeto.

## 📊 Conceitos Aplicados

Durante o desenvolvimento do projeto foram aplicados conceitos como:

* Modelagem de banco de dados relacional;
* Chaves primárias e estrangeiras;
* Relacionamentos entre tabelas;
* Integridade referencial;
* Consultas SQL;
* Manipulação de dados;
* Stored Procedures;
* Triggers;
* Funções;
* Índices.

## 🎯 Objetivo

O objetivo do projeto foi aplicar, na prática, conhecimentos de **banco de dados relacionais e SQL Server**, desenvolvendo uma estrutura capaz de representar as operações de gerenciamento de uma biblioteca.

---

📚 **Projeto acadêmico desenvolvido para fins de aprendizado e prática em SQL Server e modelagem de banco de dados.**
