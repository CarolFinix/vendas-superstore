# Análise de Vendas e Lucro (Superstore)

Projeto de análise de dados que simula uma demanda real do dia a dia: a gestão pede um retrato das vendas, do lucro e do prazo de envio da empresa. A resposta foi construída de ponta a ponta com **Python, Excel, PostgreSQL e Power BI**, e cada número foi conferido em todas as ferramentas.

![Dashboard de vendas, lucro e prazo de envio](docs/dashboard_superstore.png)

## A demanda

> Precisamos de um retrato das nossas vendas: como evoluíram, onde estamos perdendo dinheiro, qual região é mais rentável e quanto tempo levamos para despachar os pedidos.

## Principais resultados

No período de janeiro de 2014 a dezembro de 2017, foram **US$ 2.297.200,86 em vendas** e **US$ 286.397,02 de lucro**, uma margem de **12,5%**.

| Pergunta | Resposta |
|---|---|
| 1. Como evoluíram as vendas e o lucro mês a mês? | As vendas têm **sazonalidade**, com picos no fim de cada ano. O lucro atingiu os maiores valores no fim de 2016 e no início de 2017. |
| 2. Quais categorias e subcategorias dão prejuízo? | Três subcategorias têm lucro negativo: **Tables** (cerca de US$ 18 mil de prejuízo), **Bookcases** (US$ 3 mil) e **Supplies** (US$ 1 mil). **Furniture** é a categoria menos lucrativa, porque concentra duas delas. |
| 3. Qual região tem a melhor margem de lucro? | **West, com 14,9%**, seguida de East (13,5%), South (11,9%) e Central (7,9%). |
| 4. Quantos dias, em média, cada modo de envio leva para despachar o pedido? | **Same Day: 0,0** · **First Class: 2,2** · **Second Class: 3,2** · **Standard Class: 5,0**. A média geral é de 4,0 dias. |

## Como o projeto foi feito

| Etapa | Ferramenta | O que foi feito |
|---|---|---|
| Tratamento | Python (pandas) | Seleção das 8 colunas necessárias, conversão das datas e criação das colunas Mês e Dias de Envio |
| Análise | Excel | Uma tabela dinâmica por pergunta, conferência com SOMASES, consulta com PROCX, gráfico mensal e destaque dos prejuízos com formatação condicional |
| Carga e conferência | PostgreSQL + SQL | Tabela com tipos definidos e restrições, carga validada e as 4 perguntas respondidas em SQL |
| Dashboard | Power BI | Conexão ao PostgreSQL, tratamento no Power Query, 4 medidas DAX e uma página com cartões, gráficos e filtro de ano |

**Validação:** os totais de vendas e lucro e as respostas das 4 perguntas foram conferidos e são idênticos no pandas, no Excel, no PostgreSQL e no Power BI.

## Decisões técnicas

- **Escopo definido antes de começar:** 4 perguntas fixas, colunas mínimas, tempo máximo por etapa e um registro de mudanças de escopo. Ideias que surgiram no caminho foram para a lista "Para depois", em vez de entrarem no projeto.
- **Margem calculada como soma ÷ soma:** a margem de cada região é o lucro total dividido pelas vendas totais, e não a média das margens de cada pedido, que daria o mesmo peso a pedidos pequenos e grandes.
- **Mês como texto no formato `2016-11`:** com o ano na frente, a ordem alfabética coincide com a cronológica no Excel e no Power BI.
- **Dado bruto separado do tratado:** o arquivo original fica em `data/raw/`, a planilha gerada pelo Python em `data/` e a análise manual em `excel/`. Assim, sempre fica claro o que foi feito por código e o que foi feito à mão.
- **Tipos exatos para dinheiro:** `NUMERIC` no PostgreSQL e Número Decimal Fixo no Power BI, em vez de tipos aproximados.
- **Medidas DAX reaproveitadas:** a Margem % usa as medidas de Total de Lucro e Total de Vendas, garantindo os mesmos totais dos cartões. A divisão usa `DIVIDE`, que não gera erro quando um filtro deixa o denominador vazio.
- **Credenciais protegidas:** a senha do banco fica no arquivo `.env`, fora do repositório. O `.env.example` mostra o formato esperado.

## Uso de Inteligência Artificial

O projeto foi desenvolvido com o **Claude** como par de programação: no planejamento do escopo e das etapas, na explicação de cada comando, na revisão do código e no diagnóstico de erros de configuração e de fórmulas. Todas as etapas foram executadas, conferidas e documentadas por mim.

## Tecnologias

- **Python:** pandas, openpyxl, SQLAlchemy, psycopg2, python-dotenv
- **Excel para a web:** tabelas dinâmicas, SOMASES, PROCX, formatação condicional
- **PostgreSQL e DBeaver**
- **Power BI Desktop:** Power Query e DAX
- **Git e GitHub**

## Estrutura do projeto

```
vendas-superstore/
├── data/
│   ├── raw/                          # arquivo original (não versionado)
│   └── superstore_tratada.xlsx       # planilha gerada pelo Python
├── notebooks/tratamento_superstore.ipynb
├── excel/analise_superstore.xlsx
├── sql/consultas_conferencia.sql
├── powerbi/dashboard_superstore.pbix
├── docs/
│   ├── dashboard_superstore.pdf
│   └── dashboard_superstore.png
├── .env.example
├── .gitignore
├── requirements.txt
└── README.md
```

## Como reproduzir

1. Clone o repositório e crie o ambiente virtual:
   ```bash
   python -m venv .venv
   .venv\Scripts\activate
   pip install -r requirements.txt
   ```
2. Baixe a base no [Kaggle](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final) e salve como `data/raw/superstore.csv`.
3. Crie um banco `superstore` no PostgreSQL, copie o `.env.example` para `.env` e preencha com as suas credenciais.
4. Execute o notebook `notebooks/tratamento_superstore.ipynb` do início ao fim.
5. Abra o `powerbi/dashboard_superstore.pbix` no Power BI Desktop e clique em **Atualizar**.

## Fonte dos dados

[Superstore Dataset](https://www.kaggle.com/datasets/vivek468/superstore-dataset-final), disponível no Kaggle: 9.994 registros de vendas de uma loja fictícia, com valores em dólar. Os termos de uso estão na página do conjunto.

## Para depois

Ideias que ficaram fora do escopo deste projeto:

- Analisar o efeito dos descontos sobre o lucro, principalmente em Tables.
- Detalhar as vendas por cliente, produto, cidade ou estado.
- Transformar o notebook em um script `.py` que rode o tratamento e a carga de uma vez.
- Ampliar o dashboard com páginas de detalhe por categoria e região.

## Autora

**Carolina Sanches**: [LinkedIn](https://www.linkedin.com/in/KrolSanches) · [GitHub](https://github.com/CarolFinix)
