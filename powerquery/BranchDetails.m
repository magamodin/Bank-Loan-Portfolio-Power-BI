// DataFolder: folder with the Excel files
let
  Source = Excel.Workbook(File.Contents(DataFolder & "\BranchDetails (1).xlsx"), null, true),
  #"Navigation 1" = Source{[Item = "BranchDetails", Kind = "Sheet"]}[Data],
  #"Promoted headers" = Table.PromoteHeaders(#"Navigation 1", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"Branch ID", type text}, {"Address", type text}, {"Latitude", type number}, {"Longitude", type number}, {"Branch Type", type text}, {"Employees", Int64.Type}, {"Customers", Int64.Type}, {"Deposits (mln AZN)", type number}, {"Loans (mln AZN)", type number}, {"Rating", type number}, {"Status", type text}})
in
  #"Changed column type"
