--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.CollisionObject2D is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Input_Event (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Viewport_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Event_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
      Shape_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.Viewport.Viewport'Class (Runtime.Wrap (Viewport_Value_Value, Godot.Viewport.Viewport'Tag,
        Counted => False, Owned => False)), Godot.InputEvent.InputEvent'Class (Runtime.Wrap (Event_Value,
        Godot.InputEvent.InputEvent'Tag, Counted => True, Owned => False)), Integer (Shape_Idx_Value));
   end Input_Event;

   procedure Mouse_Enter (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Mouse_Enter;

   procedure Mouse_Exit (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Mouse_Exit;

   procedure Mouse_Shape_Enter (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shape_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Integer (Shape_Idx_Value));
   end Mouse_Shape_Enter;

   procedure Mouse_Shape_Exit (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shape_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Integer (Shape_Idx_Value));
   end Mouse_Shape_Exit;

end Godot.Virtuals.CollisionObject2D;
