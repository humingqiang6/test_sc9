Function CalcularIVA(importe As Double, Optional porcentaje As Double = 19) As Double
    ' Esta función calcula el IVA sobre un importe dado
    ' Parámetros:
    ' - importe: El monto sobre el cual se calculará el IVA
    ' - porcentaje: El porcentaje de IVA (por defecto 19%)
    ' Retorna: El valor del IVA calculado
    
    CalcularIVA = importe * (porcentaje / 100)
End Function

Function CalcularTotalConIVA(importe As Double, Optional porcentaje As Double = 19) As Double
    ' Esta función calcula el total incluyendo el IVA
    ' Parámetros:
    ' - importe: El monto base sin IVA
    ' - porcentaje: El porcentaje de IVA (por defecto 19%)
    ' Retorna: El total con el IVA incluido
    
    CalcularTotalConIVA = importe + (importe * (porcentaje / 100))
End Function

Sub EjemploUso()
    ' Subrutina de ejemplo para demostrar el uso de las funciones
    Dim importeBase As Double
    Dim iva As Double
    Dim total As Double
    
    importeBase = 1000 ' Ejemplo de importe base
    
    iva = CalcularIVA(importeBase, 19)
    total = CalcularTotalConIVA(importeBase, 19)
    
    Debug.Print "Importe base: " & importeBase
    Debug.Print "IVA (19%): " & iva
    Debug.Print "Total con IVA: " & total
End Sub