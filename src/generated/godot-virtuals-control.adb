--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.Control is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Has_Point (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Point_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Point_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Has_Point;

   procedure Structured_Text_Parser (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.GArray_At (Registry.Argument (Arguments, 1)),
        Godot.GString_At (Registry.Argument (Arguments, 2))));
   end Structured_Text_Parser;

   procedure Get_Maximum_Size (Instance, Arguments, Result : System.Address) is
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
   end Get_Maximum_Size;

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

   procedure Get_Tooltip (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      At_Position_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, At_Position_Value));
   end Get_Tooltip;

   procedure Get_Tooltip_Auto_Translate_Mode_At (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      At_Position_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Node.AutoTranslateMode := Callback (Self, At_Position_Value);
      begin
         Stored := Godot.Node.AutoTranslateMode'Enum_Rep (Value);
      end;
   end Get_Tooltip_Auto_Translate_Mode_At;

   procedure Get_Drag_Data (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      At_Position_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, At_Position_Value));
   end Get_Drag_Data;

   procedure Can_Drop_Data (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      At_Position_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, At_Position_Value,
           Godot.Variant_At (Registry.Argument (Arguments, 2)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Can_Drop_Data;

   procedure Drop_Data (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      At_Position_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, At_Position_Value, Godot.Variant_At (Registry.Argument (Arguments, 2)));
   end Drop_Data;

   procedure Make_Custom_Tooltip (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.Object.Object'Class := Callback (Self, Godot.GString_At (Registry.Argument (Arguments,
           1)));
      begin
         Stored := Godot.Handle (Value);
      end;
   end Make_Custom_Tooltip;

   procedure Get_Cursor_Shape (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      At_Position_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self, At_Position_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Get_Cursor_Shape;

   procedure Accessibility_Get_Contextual_Info (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Accessibility_Get_Contextual_Info;

   procedure Get_Accessibility_Container_Name (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Node_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.Node.Node'Class (Runtime.Wrap (Node_Value_Value, Godot.Node.Node'Tag,
        Counted => False, Owned => False))));
   end Get_Accessibility_Container_Name;

   procedure Gui_Input (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Event_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.InputEvent.InputEvent'Class (Runtime.Wrap (Event_Value, Godot.InputEvent.InputEvent'Tag,
        Counted => True, Owned => False)));
   end Gui_Input;

end Godot.Virtuals.Control;
