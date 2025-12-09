# 📝 README: CRUD Clientes e Produtos (Mobile II)

Este projeto implementa um sistema CRUD (Create, Read, Update, Delete) para **Clientes** e **Produtos**, dividido em duas partes principais: o Frontend (Flutter) e o Backend (Dart Server) que interage com o banco de dados MariaDB.

### 🚀 Visão Geral do Projeto

| Componente | Linguagem/Tecnologia | Descrição |
| :--- | :--- | :--- |
| **Frontend** | Flutter / Dart | Aplicação Mobile (Android/iOS) para visualização e interação CRUD. |
| **Backend (API)** | Dart / Shelf | Servidor RESTful responsável por gerenciar a lógica de negócios e a comunicação com o banco de dados. |
| **Banco de Dados** | MariaDB | Utilizado para persistência dos dados de Clientes e Produtos. |

---

## 💻 1. Pré-Requisitos

Certifique-se de que os seguintes softwares estão instalados e configurados no seu ambiente:

* **Flutter SDK** (Versão estável)
* **Dart SDK**
* **Android Studio** (Para o emulador)
* **MariaDB/MySQL** (Servidor de Banco de Dados)
* **Postman** (Opcional, para testes diretos da API)

---

## ⚙️ 2. Configuração e Inicialização (3 Terminais Necessários)

O projeto deve ser iniciado em três terminais separados, seguindo a ordem abaixo.

### Terminal 1: Banco de Dados MariaDB (Checagem)

Verifique se o banco de dados e as tabelas estão prontos.

1.  Acesse o MariaDB:
    ```bash
    mysql -u root -p --port=3307
    ```
2.  Use o banco de dados correto e liste os dados:
    ```sql
    USE backend_mobile_ii;
    SELECT * FROM clientes;
    SELECT * FROM produtos;
    ```
3.  **Deixe este terminal aberto ou finalize-o.**

### Terminal 2: Dart Server (Backend)

Inicie a API RESTful. O servidor rodará na porta **`8080`**.

1.  Navegue até a pasta do backend:
    ```bash
    cd dart_server
    ```
2.  Instale as dependências e inicie o servidor:
    ```bash
    flutter pub get
    dart run bin/server.dart
    ```
    > O servidor deve exibir: `🔥 Servidor rodando em http://0.0.0.0:8080`
3.  **Deixe este terminal aberto.**

### Terminal 3: Flutter Frontend

Inicie o emulador e execute o aplicativo.

1.  Navegue até a pasta do frontend:
    ```bash
    cd flutter_app
    ```
2.  **Inicie o Emulador:**
    ```bash
    flutter emulators --launch [NOME_EXATO_DO_EMULADOR] 
    # Ex: flutter emulators --launch Pixel_7_API_33
    ```
3.  **Limpeza e Execução (Importante para evitar crashes):**
    ```bash
    flutter clean
    flutter pub get
    flutter run
    ```
    > O `flutter run` irá se conectar automaticamente ao emulador aberto e iniciar a aplicação.
4.  **Deixe este terminal aberto.**

---

## 📝 3. Endpoints da API (Testes com Postman)

A API do Dart Server está rodando em `http://localhost:8080`.

### Clientes

| Método | Endpoint | Descrição |
| :--- | :--- | :--- |
| **GET** | `/clientes` | Lista todos os clientes. |
| **GET** | `/clientes/3` | Busca o cliente com `id = 3`. |
| **POST** | `/clientes` | **Cria** um novo cliente. (Corpo JSON com `nome`, `sobrenome`, `email`, `idade`, `foto`). |
| **PUT** | `/clientes/3` | **Atualiza** o cliente com `id = 3`. |
| **DELETE** | `/clientes/3` | **Exclui** o cliente com `id = 3`. |

### Produtos

| Método | Endpoint | Descrição |
| :--- | :--- | :--- |
| **GET** | `/produtos` | Lista todos os produtos. |
| **GET** | `/produtos/5` | Busca o produto com `id = 5`. |
| **POST** | `/produtos` | **Cria** um novo produto. (Corpo JSON com `nome`, `descricao`, `preco`). |
| **PUT** | `/produtos/5` | **Atualiza** o produto com `id = 5`. |
| **DELETE**| `/produtos/5` | **Exclui** o produto com `id = 5`. |

### Exemplo de JSON para POST (Produtos)

```json
{
    "nome": "Caderno Espiral",
    "descricao": "Caderno de 10 matérias, capa dura.",
    "preco": 35.00
}