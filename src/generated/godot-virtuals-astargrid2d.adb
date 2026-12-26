--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Registry;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.AStarGrid2D is

   pragma Warnings (Off, "use clause for*");
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Estimate_Cost (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      From_Id_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 1);
      End_Id_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Float := Callback (Self, From_Id_Value, End_Id_Value);
      begin
         Stored := Long_Float (Value);
      end;
   end Estimate_Cost;

   procedure Compute_Cost (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      From_Id_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 1);
      To_Id_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Float := Callback (Self, From_Id_Value, To_Id_Value);
      begin
         Stored := Long_Float (Value);
      end;
   end Compute_Cost;

end Godot.Virtuals.AStarGrid2D;
