--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.Node is

   pragma Warnings (Off, "use clause for*");
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Process (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Delta_Value_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Delta_Value_Value);
   end Process;

   procedure Physics_Process (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Delta_Value_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Delta_Value_Value);
   end Physics_Process;

   procedure Enter_Tree (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Enter_Tree;

   procedure Exit_Tree (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Exit_Tree;

   procedure Ready (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Ready;

   procedure Get_Configuration_Warnings (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Configuration_Warnings;

   procedure Get_Accessibility_Configuration_Warnings (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Accessibility_Configuration_Warnings;

   procedure Input (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Event_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.InputEvent.InputEvent'Class (Runtime.Wrap (Event_Value, Godot.InputEvent.InputEvent'Tag,
        Counted => True, Owned => False)));
   end Input;

   procedure Shortcut_Input (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Event_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.InputEvent.InputEvent'Class (Runtime.Wrap (Event_Value, Godot.InputEvent.InputEvent'Tag,
        Counted => True, Owned => False)));
   end Shortcut_Input;

   procedure Unhandled_Input (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Event_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.InputEvent.InputEvent'Class (Runtime.Wrap (Event_Value, Godot.InputEvent.InputEvent'Tag,
        Counted => True, Owned => False)));
   end Unhandled_Input;

   procedure Unhandled_Key_Input (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Event_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.InputEvent.InputEvent'Class (Runtime.Wrap (Event_Value, Godot.InputEvent.InputEvent'Tag,
        Counted => True, Owned => False)));
   end Unhandled_Key_Input;

   procedure Get_Focused_Accessibility_Element (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Focused_Accessibility_Element;

end Godot.Virtuals.Node;
