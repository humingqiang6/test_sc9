-- Exemplo de uso do pacote Lista_Generica

with Lista_Generica;
with Ada.Text_IO;

procedure Exemplo_Lista is
   package Integer_Lista is new Lista_Generica (Integer);
   use Integer_Lista;
   
   Minha_Lista : Lista;
   Item : Integer;
begin
   -- Inserir alguns elementos
   Inserir (Minha_Lista, 10);
   Inserir (Minha_Lista, 20);
   Inserir (Minha_Lista, 30);
   
   Ada.Text_IO.Put_Line ("Tamanho da lista: " & Integer'Image(Tamanho(Minha_Lista)));
   
   -- Remover e exibir elementos
   while not Esta_Vazia (Minha_Lista) loop
      Remover (Minha_Lista, Item);
      Ada.Text_IO.Put_Line ("Item removido: " & Integer'Image(Item));
   end loop;
   
   Ada.Text_IO.Put_Line ("Tamanho da lista após remoções: " & Integer'Image(Tamanho(Minha_Lista)));
end Exemplo_Lista;