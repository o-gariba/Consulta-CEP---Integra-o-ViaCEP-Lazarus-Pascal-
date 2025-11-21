# Projeto Integrador ViaCEP em Delphi (Lazarus)

Este projeto é uma demonstração de uma aplicação desktop simples desenvolvida em Delphi, utilizando o ambiente de desenvolvimento integrado (IDE) Lazarus 3.0. O objetivo principal é ilustrar conceitos fundamentais de programação e a integração com APIs externas, servindo como um portfólio prático para recrutadores e entusiastas da linguagem.

## 📜 Descrição

O "Integrador ViaCEP" é uma aplicação que permite ao usuário consultar endereços a partir de um Código de Endereçamento Postal (CEP) brasileiro. A aplicação consome a API pública [ViaCEP](https://viacep.com.br/), que retorna os dados de endereço em formato JSON.

Esta foi minha primeira abordagem com a linguagem Delphi, e o projeto foi construído com foco na clareza do código e na aplicação de boas práticas, mesmo em uma escala reduzida.

## ✨ Funcionalidades

*   **Consulta de CEP:** O usuário insere um CEP de 8 dígitos.
*   **Validação de Entrada:** Uma verificação simples garante que o CEP tenha o formato esperado antes de enviar a requisição.
*   **Comunicação com API Externa:** A aplicação faz uma requisição HTTP GET para a API ViaCEP.
*   **Parsing de JSON:** A resposta da API (em formato JSON) é processada e transformada em um objeto manipulável.
*   **Exibição dos Resultados:** Os dados do endereço (logradouro, bairro, cidade e UF) são exibidos na interface do usuário.
*   **Tratamento de Erros:** A aplicação inclui tratamento básico para erros de comunicação e para CEPs não encontrados.

## 🧠 Conceitos e Lógica Aplicados

O núcleo do projeto reside na função `btnBuscarClick` no arquivo `unitcep.pas`. A seguir, os principais conceitos aplicados:

### 1. Consumo de API REST (`TFPHTTPClient`)

Para buscar os dados do endereço, a aplicação atua como um cliente HTTP.

*   **`TFPHTTPClient`**: Esta classe, nativa do Free Pascal, é utilizada para criar e gerenciar o cliente HTTP. É o "navegador" que faz a requisição para a API.
*   **Método `Get`**: A função `Client.Get(Url)` é chamada para executar uma requisição do tipo GET para a URL da API ViaCEP, que inclui o CEP fornecido pelo usuário. A resposta da API é armazenada como uma string.

### 2. Manipulação de JSON (`TJSONData`)

A API ViaCEP retorna os dados em formato JSON. A aplicação precisa "entender" esse formato para extrair as informações.

*   **`GetJSON(Resposta)`**: Esta função da unit `fpjson` faz o *parse* da string de resposta, convertendo-a em um objeto `TJSONData`. Isso nos permite navegar e acessar os dados de forma estruturada.
*   **`DadosJson.GetPath('chave').AsString`**: Para cada informação que desejamos (como `logradouro`, `bairro`, etc.), usamos o método `GetPath` para encontrar a "chave" correspondente no objeto JSON e `AsString` para extrair seu valor como texto.

### 3. Gerenciamento de Memória (`try...finally` e `Free`)

Delphi, em muitos cenários (especialmente com componentes), requer gerenciamento manual da memória.

*   **`try...finally`**: Este bloco é crucial para garantir que os recursos sejam liberados corretamente, mesmo que ocorram erros durante a execução. O código dentro do bloco `finally` é **sempre** executado.
*   **`Client.Free` e `DadosJson.Free`**: Ao final do uso, os objetos `Client` e `DadosJson` são explicitamente destruídos para liberar a memória que ocupavam. Isso evita "vazamentos de memória" (*memory leaks*), que poderiam degradar o desempenho da aplicação ao longo do tempo.

### 4. Interface e Experiência do Usuário

*   **Componentes Visuais**: A interface foi construída com componentes padrão do Lazarus (`TEdit`, `TButton`, `TLabel`), demonstrando o básico do desenvolvimento de GUI (*Graphical User Interface*).
*   **Validação e Feedback**: Antes de fazer a chamada à API, a aplicação verifica se o CEP tem 8 dígitos. Mensagens (`ShowMessage`) são usadas para dar feedback ao usuário, seja em caso de sucesso, erro na busca ou CEP inválido.

## 🚀 Como Executar

1.  **Instale o Lazarus**: Certifique-se de ter o Lazarus 3.0 ou superior instalado. Você pode baixá-lo em [lazarus-ide.org](https://www.lazarus-ide.org/).
2.  **Abra o Projeto**: Abra o arquivo `projetoCEP.lpi` no Lazarus.
3.  **Compile e Execute**: Pressione `F9` ou vá em `Executar > Executar`.

A aplicação irá compilar e a janela principal será exibida, pronta para a consulta de CEPs.

## 📂 Estrutura do Projeto

*   **`projetoCEP.lpr`**: O arquivo principal do projeto. É o ponto de entrada da aplicação.
*   **`unitcep.pas`**: O coração da aplicação. Contém o código-fonte do formulário principal (`TForm1`) e toda a lógica de negócio (validação, chamada à API, parsing do JSON e atualização da UI).
*   **`unitcep.lfm`**: Arquivo que descreve a interface gráfica do `TForm1`, incluindo a posição e propriedades dos botões, campos de texto e outros componentes. O Lazarus gerencia este arquivo automaticamente.
