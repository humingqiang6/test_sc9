-- Nome do arquivo: lista_generica.ads
-- Pacote genérico em Ada para listas

generic
    type Item_Type is private;
package Lista_Generica is
    type Lista is limited private;
    
    procedure Inserir (L : in out Lista; Item : in Item_Type);
    procedure Remover (L : in out Lista; Item : out Item_Type);
    function Esta_Vazia (L : Lista) return Boolean;
    function Tamanho (L : Lista) return Natural;
    
private
    type Node;
    type Node_Ptr is access Node;
    type Node is record
        Valor : Item_Type;
        Prox : Node_Ptr;
    end record;
    
    type Lista is record
        Cabeca : Node_Ptr := null;
        Tam : Natural := 0;
    end record;
end Lista_Generica;