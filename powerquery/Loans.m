// DataFolder: folder with the Excel files
let
  Source = Excel.Workbook(File.Contents(DataFolder & "\Loans.xlsx"), null, true),
  #"Navigation 1" = Source{[Item = "Loans", Kind = "Sheet"]}[Data],
  #"Promoted headers" = Table.PromoteHeaders(#"Navigation 1", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"Loan ID", type text}, {"Customer ID", type text}, {"Branch ID", type text}, {"Product", type text}, {"Channel", type text}, {"Issue Date", type date}, {"Maturity Date", type date}, {"Term Months", Int64.Type}, {"Loan Amount", Int64.Type}, {"Interest Rate", type number}, {"Monthly Payment", type number}, {"Outstanding Balance", type number}, {"Loan Status", type text}, {"Days Past Due", Int64.Type}, {"Issue Year", Int64.Type}, {"Issue Month", type text}, {"Issue YTD", type text}})
in
  #"Changed column type"
