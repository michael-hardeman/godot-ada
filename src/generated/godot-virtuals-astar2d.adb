--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.AStar2D is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Filter_Neighbor (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      From_Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Neighbor_Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Long_Long_Integer (From_Id_Value),
           Long_Long_Integer (Neighbor_Id_Value));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Filter_Neighbor;

   procedure Estimate_Cost (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      From_Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      End_Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Float := Callback (Self, Long_Long_Integer (From_Id_Value),
           Long_Long_Integer (End_Id_Value));
      begin
         Stored := Long_Float (Value);
      end;
   end Estimate_Cost;

   procedure Compute_Cost (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      From_Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      To_Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Float := Callback (Self, Long_Long_Integer (From_Id_Value), Long_Long_Integer (To_Id_Value));
      begin
         Stored := Long_Float (Value);
      end;
   end Compute_Cost;

end Godot.Virtuals.AStar2D;
