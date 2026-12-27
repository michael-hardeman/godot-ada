with Ada.Numerics;
with Ada.Strings.UTF_Encoding.Wide_Wide_Strings;
with Ada.Unchecked_Conversion;
with Godot.Object;
with Godot.Runtime;
with Godot.Thin;

package body Godot is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   ------------------
   -- Engine objects --
   ------------------

   overriding procedure Adjust (Self : in out Wrapper) is
   begin
      if Self.Counted and then not Is_Null (Self) then
         Runtime.Reference (Self.Handle);
      end if;
   end Adjust;

   overriding procedure Finalize (Self : in out Wrapper) is
   begin
      if Self.Counted and then not Is_Null (Self) then
         Runtime.Unreference (Self.Handle);
      end if;
      Self.Handle := System.Null_Address;
      Self.Counted := False;
   end Finalize;

--  @@body@@

end Godot;
