# Projeto de Limpeza de Dados de Demissões (Layoffs)

Este repositório contém um script SQL projetado para realizar a limpeza e padronização de um conjunto de dados sobre demissões (layoffs). 
O objetivo é preparar os dados para análise posterior, garantindo a qualidade e consistência.

## 💻 Tecnologia Utilizada

* **SQL (MySQL/Similar)**: Utilizado para todas as operações de manipulação, limpeza e transformação dos dados.

## ✨ Etapas de Limpeza de Dados

O script SQL segue as melhores práticas de limpeza de dados, divididas nas seguintes etapas principais:

### 1. Remoção de Duplicados
* Criação de uma tabela de *staging* (`demissoes`) a partir da tabela original (`layoffs`).
* Identificação de registros duplicados usando a função `ROW_NUMBER()` com particionamento em colunas-chave.
* Remoção dos registros duplicados para garantir que cada evento de demissão seja único.

### 2. Padronização dos Dados
* **Renomeação de Colunas:** As colunas foram renomeadas para o português para maior clareza (`compania`, `localizacao`, `industria`, etc.).
* **Limpeza de Espaços:** Utilização de `TRIM()` para remover espaços em branco desnecessários em campos de texto.
* **Consistência Categórica:**
    * Padronização de valores de categorias (ex: agrupamento de variações de 'Crypto%' em 'Crypto').
    * Correção de inconsistências em nomes de locais (`localizacao` e `pais`).
* **Formato de Data:** Conversão da coluna `date` (originalmente texto) para o formato `DATE` padrão, utilizando `STR_TO_DATE()`.

### 3. Tratamento de Valores Nulos e em Branco
* **Preenchimento de Nulos:** Tentativa de preencher valores nulos na coluna `industria` usando informações de outras linhas da mesma `compania` e `localizacao` (utilizando um `JOIN`).
* **Remoção de Dados Incompletos:** Exclusão de linhas onde tanto o `total_demissoes` quanto o `percentual_demissoes` estavam nulos, pois esses registros não possuem informações essenciais para a análise.

## ⚙️ Como Utilizar

1.  Carregue o seu conjunto de dados original (nome da tabela: `layoffs`) no seu banco de dados SQL.
2.  Execute o script SQL fornecido (`codigo_limpeza.sql` - *ou o nome que você der ao seu arquivo*).
3.  A tabela final limpa e pronta para análise será a tabela `demissoes`.

---
