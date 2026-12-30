// DataFolder: folder with the Excel files
let
  Source = Excel.Workbook(File.Contents(DataFolder & "\Customers.xlsx"), null, true),
  #"Navigation 1" = Source{[Item = "Customers", Kind = "Sheet"]}[Data],
  #"Promoted headers" = Table.PromoteHeaders(#"Navigation 1", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"Customer ID", type text}, {"Full Name", type text}, {"Gender", type text}, {"Birth Year", Int64.Type}, {"Segment", type text}, {"Monthly Income", Int64.Type}, {"Credit Score", Int64.Type}})
in
  #"Changed column type"
