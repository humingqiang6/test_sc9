-- Nome do arquivo: lista_generica.adb
-- Corpo do pacote genérico em Ada para listas

with Ada.Unchecked_Deallocation;

package body Lista_Generica is

    procedure Inserir (L : in out Lista; Item : in Item_Type) is
        Novo_No : Node_Ptr := new Node;
    begin
        Novo_No.all := (Valor => Item, Prox => L.Cabeca);
        L.Cabeca := Novo_No;
        L.Tam := L.Tam + 1;
    end Inserir;

    procedure Remover (L : in out Lista; Item : out Item_Type) is
        No_Atual : Node_Ptr := L.Cabeca;
    begin
        if No_Atual /= null then
            Item := No_Atual.Valor;
            L.Cabeca := No_Atual.Prox;
            Free(No_Atual);
            L.Tam := L.Tam - 1;
        else
            raise Constraint_Error with "Lista vazia";
        end if;
    end Remover;

    function Esta_Vazia (L : Lista) return Boolean is
    begin
        return L.Cabeca = null;
    end Esta_Vazia;

    function Tamanho (L : Lista) return Natural is
    begin
        return L.Tam;
    end Tamanho;

    procedure Free is new Ada.Unchecked_Deallocation (Node, Node_Ptr);

end Lista_Generica;