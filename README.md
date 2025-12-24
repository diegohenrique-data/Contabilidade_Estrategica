# 🏦 Dashboard de Contabilidade Estratégica e Balanço Patrimonial

Este projeto demonstra a aplicação de Business Intelligence na área contábil, transformando um plano de contas hierárquico e dados de lançamentos anuais em um dashboard interativo para análise de saúde financeira.

## 🎯 Objetivos do Projeto
* **Análise de Balanço Patrimonial**: Visualização clara de Ativos (Circulante/Não Circulante) e Passivos (Patrimônio Líquido).
* **Estruturação de Plano de Contas**: Organização de dados em 4 níveis de detalhamento para facilitar o drill-down.
* **Evolução Temporal**: Comparativo de contas contábeis entre os anos de 2019 e 2023.
* **Liquidez e Solvência**: Monitoramento de disponibilidades, estoques e obrigações.

## 🛠️ Tecnologias Utilizadas
* **Power BI**: Modelagem de dados e criação de matrizes contábeis.
* **Power Query (ETL)**: Pivotagem de dados anuais para formato tabular e saneamento do Plano de Contas.
* **DAX**: Cálculos de saldos acumulados, variações anuais e totalizadores por nível.

## 📊 Estrutura dos Dados
* **Plano de Contas**: Tabela dimensão com a hierarquia das contas (Ativo, Passivo, Imobilizado, Intangível, etc).
* **Dados Contábeis**: Tabela fato contendo os valores financeiros distribuídos por ID de conta e ano.

## 💡 Insights de Negócio
1. **Composição do Ativo**: Identificação do peso de ativos imobilizados e marcas/patentes no valor total da empresa.
2. **Gestão de Passivos**: Monitoramento de empréstimos de curto e longo prazo.
3. **Saúde Financeira**: Visualização do lucro acumulado dentro do Patrimônio Líquido.

## 📸 Demonstração
*(Adicione aqui os prints do seu dashboard contábil)*
![Dashboard Contábil](screenshots/balanco_patrimonial.png)

---
*Projeto focado em Reporting Financeiro e conformidade contábil.*
