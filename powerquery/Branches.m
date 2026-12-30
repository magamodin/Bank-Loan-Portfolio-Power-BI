// DataFolder: folder with the Excel files
let
  Source = Excel.Workbook(File.Contents(DataFolder & "\Branches.xlsx"), null, true),
  #"Navigation 1" = Source{[Item = "Branches", Kind = "Sheet"]}[Data],
  #"Promoted headers" = Table.PromoteHeaders(#"Navigation 1", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"Branch ID", type text}, {"Branch Name", type text}, {"Region", type text}, {"City", type text}, {"Manager", type text}, {"Open Year", Int64.Type}})
in
  #"Changed column type"
