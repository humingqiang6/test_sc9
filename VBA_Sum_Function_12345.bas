' VBA function to calculate the sum of cells
Function SumCells(rng As Range) As Double
    ' This function takes a range of cells and returns their sum
    SumCells = Application.WorksheetFunction.Sum(rng)
End Function

' Alternative version that sums specific cells
Function SumSpecificCells(cell1 As Double, cell2 As Double, Optional cell3 As Double = 0, Optional cell4 As Double = 0) As Double
    SumSpecificCells = cell1 + cell2 + cell3 + cell4
End Function

' Subroutine to demonstrate usage
Sub ExampleUsage()
    Dim result As Double
    ' Example of using SumCells function
    result = SumCells(Range("A1:A10"))
    MsgBox "Sum of A1:A10 is: " & result
    
    ' Example of using SumSpecificCells function
    result = SumSpecificCells(10, 20, 30)
    MsgBox "Sum of specific values is: " & result
End Sub