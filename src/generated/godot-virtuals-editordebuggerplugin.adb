--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.EditorDebuggerPlugin is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Setup_Session (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Session_Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Integer (Session_Id_Value));
   end Setup_Session;

   procedure Has_Capture (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Has_Capture;

   procedure Capture (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Session_Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)),
           Godot.GArray_At (Registry.Argument (Arguments, 2)), Integer (Session_Id_Value));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Capture;

   procedure Goto_Script_Line (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Script_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Line_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.Script.Script'Class (Runtime.Wrap (Script_Value_Value, Godot.Script.Script'Tag,
        Counted => True, Owned => False)), Integer (Line_Value));
   end Goto_Script_Line;

   procedure Breakpoints_Cleared_In_Tree (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Breakpoints_Cleared_In_Tree;

   procedure Breakpoint_Set_In_Tree (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Script_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Line_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Enabled_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.Script.Script'Class (Runtime.Wrap (Script_Value_Value, Godot.Script.Script'Tag,
        Counted => True, Owned => False)), Integer (Line_Value), Enabled_Value /= 0);
   end Breakpoint_Set_In_Tree;

end Godot.Virtuals.EditorDebuggerPlugin;
