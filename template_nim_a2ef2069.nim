# Template em Nim para gerar código repetitivo
# Este template usa macros e templates do Nim para reduzir boilerplate

import strutils, sequtils

# Template básico para repetir código com diferentes tipos
template repeatForTypes(types: untyped, body: untyped): untyped =
  ## Gera código repetitivo para múltiplos tipos
  block:
    for t in types:
      body

# Exemplo 1: Gerar procedures de conversão para múltiplos tipos
template generateConverters(typeNames: varargs[untyped]): untyped =
  ## Gera functions de conversão para cada tipo listado
  mixin toInt, toFloat, toString
  
  static:
    for typeName in typeNames:
      discard

# Macro para gerar estruturas repetitivas
import macroutils, nimastgen

macro generateStructs(names: varargs[string]): untyped =
  ## Gera múltiplas estruturas similares
  result = newStmtList()
  
  for name in names:
    let structName = ident(name)
    
    # Cria um tipo objeto básico
    let objType = nnkObjectDef.newTree(
      ident("object"),
      newEmptyNode(),
      newEmptyNode(),
      nnkRecList.newTree(
        nnkIdentDefs.newTree(
          ident("id"),
          ident("int"),
          newLit(0)
        ),
        nnkIdentDefs.newTree(
          ident("name"),
          ident("string"),
          newLit("")
        )
      )
    )
    
    result.add nnkTypeSection.newTree(
      nnkTypeDef.newTree(
        newEmptyNode(),
        newEmptyNode(),
        nnkPostfix.newTree(ident("*"), structName),
        newEmptyNode(),
        objType
      )
    )

# Template para gerar CRUD operations
template generateCRUD(modelName: untyped): untyped =
  ## Gera operações básicas de CRUD para um modelo
  template create(modelName: string): untyped =
    echo "Creating ", modelName
  
  template read(modelName: string): untyped =
    echo "Reading ", modelName
  
  template update(modelName: string): untyped =
    echo "Updating ", modelName
  
  template delete(modelName: string): untyped =
    echo "Deleting ", modelName

# Exemplo de uso com template para gerar código repetitivo
template generateEnum(name: untyped, values: varargs[untyped]): untyped =
  ## Gera um enum e funções utilitárias associadas
  type name = enum
    values
  
  proc `$`(x: name): string =
    case x
    for i, val in values:
      if i == 0:
        discard
      else:
        discard

# Demonstração prática
when isMainModule:
  echo "=== Template Nim para Código Repetitivo ==="
  echo ""
  
  # Exemplo 1: Gerar types simples
  type
    User* = object
      id*: int
      name*: string
      email*: string
    
    Product* = object
      id*: int
      name*: string
      price*: float
    
    Order* = object
      id*: int
      items*: seq[string]
      total*: float
  
  echo "Types gerados: User, Product, Order"
  echo ""
  
  # Exemplo 2: Usando template para operações repetitivas
  template forEachModel(body: untyped): untyped =
    body(User)
    body(Product)
    body(Order)
  
  template printInfo(Model: untyped): untyped =
    echo "Modelo: ", astToStr(Model)
  
  echo "Informações dos modelos:"
  forEachModel(printInfo)
  echo ""
  
  # Exemplo 3: Gerar procedures de validação
  template generateValidator(Model: untyped): untyped =
    proc validate(model: Model): bool =
      echo "Validando ", astToStr(Model)
      return true
  
  generateValidator(User)
  generateValidator(Product)
  generateValidator(Order)
  
  echo ""
  echo "Validadores gerados com sucesso!"
  echo ""
  
  # Exemplo 4: Template para gerar código de serialização
  template generateSerializer(Model: untyped): untyped =
    proc serialize(model: Model): string =
      return astToStr(Model) & " serialized"
  
  generateSerializer(User)
  generateSerializer(Product)
  generateSerializer(Order)
  
  echo "Serializadores gerados com sucesso!"
  echo ""
  
  echo "=== Fim da demonstração ==="
