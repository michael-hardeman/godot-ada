--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.StyleBox is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Draw (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      To_Canvas_Item_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Rect_Value : Godot.Rect2 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, To_Canvas_Item_Value, Rect_Value);
   end Draw;

   procedure Get_Draw_Rect (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Rect_Value : Godot.Rect2 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Rect2 with Import, Address => Result;
         Value  : constant Godot.Rect2 := Callback (Self, Rect_Value);
      begin
         Stored := Value;
      end;
   end Get_Draw_Rect;

   procedure Get_Minimum_Size (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector2 with Import, Address => Result;
         Value  : constant Godot.Vector2 := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Minimum_Size;

   procedure Test_Mask (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Point_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 1);
      Rect_Value : Godot.Rect2 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Point_Value, Rect_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Test_Mask;

end Godot.Virtuals.StyleBox;
