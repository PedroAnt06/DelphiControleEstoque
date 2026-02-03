# Sistema de Controle de Estoque — Delphi (MVP)

Este projeto consiste em um MVP de um Sistema de Controle de Estoque, desenvolvido em Delphi (VCL), com foco exclusivo em aprendizado e prática da ferramenta.

O sistema simula funcionalidades comuns encontradas em aplicações reais de controle de estoque, servindo como base para estudo de CRUD, relacionamento entre tabelas, DataModules e desenvolvimento desktop com Delphi.

---

## Objetivo do Projeto

Praticar o desenvolvimento de aplicações desktop utilizando Delphi, aplicando conceitos como:

* CRUD (Create, Read, Update, Delete)
* Relacionamento entre tabelas e chaves estrangeiras
* Separação de responsabilidades com DataModule
* Navegação entre formulários
* Manipulação de datasets e componentes DB-aware

> ️ Este projeto não possui finalidade comercial ou de produção.

---

## ️ Funcionalidades Implementadas

* Cadastro de produtos
* Controle de estoque (quantidade atual)
* Registro de movimentações de entrada e saída
* Relacionamento entre movimentações e produtos
* Consulta de movimentações por período
* Cálculo automático de totais
* ️Exclusão de registros com confirmação
* ️Interface simples e intuitiva

---

## ️ Demonstração do Sistema

### Tela Inicial

Menu principal do sistema, com acesso aos módulos de produtos e movimentações.

![Tela-Inicial](https://github.com/user-attachments/assets/661e2c48-ba74-4335-981e-cbb0aea9ac2a)

---

### Cadastro de Produtos

Permite cadastrar produtos informando nome, fabricante, validade e estoque inicial.

![Cadastrar-Produto](https://github.com/user-attachments/assets/36800387-946d-4250-a88f-7fb90e40a0bd)

---

### Gerenciar Movimentações

Tela para registrar movimentações de entrada e saída de produtos no estoque.

![Gerenciar-Movimentacoes](https://github.com/user-attachments/assets/721eaa10-0b95-45fd-bd5c-ff8a13b4af30)

---

### Consultar Movimentações

Consulta de movimentações por período, exibindo informações gerais e produtos vinculados.

![Consultar-Movimentacoes](https://github.com/user-attachments/assets/90340506-709c-418b-ad2c-c580039307a8)

---

### Exclusão de Movimentações

Demonstra a exclusão de movimentações do sistema com confirmação do usuário.

![Deletar-Movimentacoes](https://github.com/user-attachments/assets/9bb0092e-136a-4116-bd4a-192d2ea2428d)

---

## ️ Estrutura do Banco de Dados (Resumo)

### Tabela: produtos

* id (PK)
* nome
* fabricante
* validade
* estoqueAtual

### Tabela: movimentacoes

* id (PK)
* tipo
* dataHora
* responsavel
* observacoes

### Tabela: movimentacoes_produtos

* id (PK)
* idMovimentacao (FK)
* idProduto (FK)
* qtd

A integridade entre as tabelas é garantida por meio de chaves estrangeiras, permitindo o vínculo entre movimentações e seus respectivos produtos.

---

## ️ Tecnologias Utilizadas

* Delphi (VCL)
* MySQL
* SQL

---

## Observação

Este projeto foi desenvolvido exclusivamente para fins educacionais. O código pode ser utilizado, estudado e modificado livremente para aprendizado.

---

## Possíveis Evoluções

* Relatórios de movimentação e estoque
* Controle de usuários
* Histórico detalhado por produto

---
