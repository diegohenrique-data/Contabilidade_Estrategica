// Extraído automaticamente do(s) arquivo(s) .pbix deste repositório.
// Etapas de ETL feitas no Power Query (linguagem M).

// ################ Arquivo: CAP03.pbix ################

// ===== Consulta: DadosContabeis =====
let
    Fonte = Excel.Workbook(File.Contents("C:\Users\Usuario\Documents\Microsoft Power BI para Businnes Inteleligence e Data Science\CAP03\Dataset.xlsx"), null, true),
    DadosContabeis_Sheet = Fonte{[Item="DadosContabeis",Kind="Sheet"]}[Data],
    #"Cabeçalhos Promovidos" = Table.PromoteHeaders(DadosContabeis_Sheet, [PromoteAllScalars=true]),
    #"Tipo Alterado" = Table.TransformColumnTypes(#"Cabeçalhos Promovidos",{{"ID_Conta", Int64.Type}, {"Ano_2019", Int64.Type}, {"Ano_2020", type number}, {"Ano_2021", type number}, {"Ano_2022", type number}, {"Ano_2023", type number}})
in
    #"Tipo Alterado"

// ===== Consulta: PlanoContas =====
let
    Fonte = Excel.Workbook(File.Contents("C:\Users\Usuario\Documents\Microsoft Power BI para Businnes Inteleligence e Data Science\CAP03\Dataset.xlsx"), null, true),
    PlanoContas_Sheet = Fonte{[Item="PlanoContas",Kind="Sheet"]}[Data],
    #"Cabeçalhos Promovidos" = Table.PromoteHeaders(PlanoContas_Sheet, [PromoteAllScalars=true]),
    #"Tipo Alterado" = Table.TransformColumnTypes(#"Cabeçalhos Promovidos",{{"ID_Conta", Int64.Type}, {"Tipo Relatório", type text}, {"Conta Nível 1", type text}, {"Conta Nível 2", type text}, {"Conta Nível 3", type text}, {"Conta Nível 4", type text}})
in
    #"Tipo Alterado"


// ################ Arquivo: projeto 2.pbix ################

// ===== Consulta: Clientes =====
let
    Fonte = Csv.Document(File.Contents("C:\Users\Usuario\Documents\Microsoft Power BI para Businnes Inteleligence e Data Science\LAB4\Clientes.csv"),[Delimiter=",", Columns=10, Encoding=65001, QuoteStyle=QuoteStyle.None]),
    #"Cabeçalhos Promovidos" = Table.PromoteHeaders(Fonte, [PromoteAllScalars=true]),
    #"Tipo Alterado" = Table.TransformColumnTypes(#"Cabeçalhos Promovidos",{{"ID_Cliente", Int64.Type}, {"Idade", Int64.Type}, {"Peso", Int64.Type}, {"Altura", Int64.Type}, {"Estado Civil", type text}, {"Cidade", type text}, {"Estado", type text}, {"Limite de Crédito", Int64.Type}, {"Taxa de Desconto", Int64.Type}, {"Tipo de Cliente", type text}}),
    #"Duplicatas Removidas" = Table.Distinct(#"Tipo Alterado", {"ID_Cliente"}),
    #"Valor Substituído" = Table.ReplaceValue(#"Duplicatas Removidas",null,40,Replacer.ReplaceValue,{"Idade"}),
    #"Valor Substituído1" = Table.ReplaceValue(#"Valor Substituído",null,70,Replacer.ReplaceValue,{"Peso"})
in
    #"Valor Substituído1"
