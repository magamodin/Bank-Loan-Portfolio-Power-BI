// DataFolder: folder with the Excel files
let
  Source = Excel.Workbook(File.Contents(DataFolder & "\Targets.xlsx"), null, true),
  #"Navigation 1" = Source{[Item = "Targets", Kind = "Sheet"]}[Data],
  #"Promoted headers" = Table.PromoteHeaders(#"Navigation 1", [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"Branch ID", type text}, {"Year", Int64.Type}, {"Disbursement Plan", Int64.Type}})
in
  #"Changed column type"
