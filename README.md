# Projeto Gregory - Papelaria no Balcao

Adaptacao da versao **poo_locadora-main** enviada pelo professor: mesmas pastas,
Maven, Swing + arquivos `.form`, JDBC e DAO. Somente etapas que ja existem no modelo.

## Abrir no NetBeans

1. Extraia o ZIP. Nao coloque o ZIP fechado dentro de `src`.
2. Em NetBeans: Arquivo > Abrir Projeto, selecione a pasta `Projeto_Gregory_Papelaria`
   (a que contem `pom.xml`). Ela pode ficar na pasta de projetos do NetBeans.
3. Aguarde o Maven baixar o conector JDBC (requer internet na primeira vez).
4. A classe principal e `views.TelaPrincipal` (propriedade `exec.mainClass` do pom.xml).
5. Clique em Executar Projeto (F6). Se NetBeans solicitar a classe principal,
   escolha `views.TelaPrincipal`.

## Banco de dados ja criado no Workbench

O banco usado e `papelaria` em `localhost:3306`, usuario `root`.
A conexao esta em `src/main/java/conexao/Conexao.java`.
Ela foi ajustada para a senha local usada durante a instalacao; se sua senha
mudar, altere `SENHA` nesse arquivo. Nao compartilhe essa senha fora dos estudos.

As cinco tabelas ja foram criadas pelo usuario no Workbench.
O arquivo `papelaria.sql` esta junto para conferencia/recriacao, **nao precisa
executar novamente** em um banco que ja tenha as tabelas.

Antes de usar o cadastro de Produtos, execute **uma vez** `categorias_iniciais.sql`
no Workbench: a tela de Produto utiliza as categorias existentes no banco.
O professor tinha consulta de genero, mas nao tinha um seletor funcional na tela;
foi incluído apenas o JComboBox de Categoria para evitar erro ao salvar produto.

## O que ja existe

- Tela Principal (Swing JFrame / NetBeans .form)
- Tela Cliente (CRUD existente do professor, CPF adaptado para email)
- Tela Produto (CRUD adaptado de Filme, com seletor de Categoria)
- Classes Cliente, Produto, Categoria; DAOs ClienteDAO, ProdutoDAO, CategoriaDAO
- CategoriaDAO so tem `read() / read(int)` como no projeto original.
- Menu Categoria aparece na tela principal, mas nao possui tela ou acao;
  isso acompanha a fase atual do projeto do professor.
- **Nao** foram criadas telas/beans/DAOs de Pedido ou ItemPedido.

## Observacoes

- Java 17 ou superior; projeto compativel com Java 21.
- Em Windows/MySQL 8.4, os nomes das colunas batem com os comandos SQL que
  voce executou no seu Workbench.
- O JDBC depende do MySQL rodando localmente para executar as consultas.
