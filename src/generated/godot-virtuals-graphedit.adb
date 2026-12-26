--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.GraphEdit is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Is_In_Input_Hotzone (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      In_Node_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      In_Port_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Mouse_Position_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Godot.Object.Object'Class (Runtime.Wrap (In_Node_Value,
           Godot.Object.Object'Tag, Counted => False, Owned => False)), Integer (In_Port_Value), Mouse_Position_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Is_In_Input_Hotzone;

   procedure Is_In_Output_Hotzone (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      In_Node_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      In_Port_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Mouse_Position_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Godot.Object.Object'Class (Runtime.Wrap (In_Node_Value,
           Godot.Object.Object'Tag, Counted => False, Owned => False)), Integer (In_Port_Value), Mouse_Position_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Is_In_Output_Hotzone;

   procedure Get_Connection_Line (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      From_Position_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 1);
      To_Position_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, From_Position_Value, To_Position_Value));
   end Get_Connection_Line;

   procedure Is_Node_Hover_Valid (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      From_Port_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      To_Port_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Godot.StringName_At (Registry.Argument (Arguments, 1)),
           Integer (From_Port_Value), Godot.StringName_At (Registry.Argument (Arguments, 3)), Integer (To_Port_Value));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Is_Node_Hover_Valid;

end Godot.Virtuals.GraphEdit;
