--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.CollisionObject3D is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Input_Event (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Camera_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Event_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
      Event_Position_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 3);
      Normal_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 4);
      Shape_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 5);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.Camera3D.Camera3D'Class (Runtime.Wrap (Camera_Value, Godot.Camera3D.Camera3D'Tag,
        Counted => False, Owned => False)), Godot.InputEvent.InputEvent'Class (Runtime.Wrap (Event_Value,
        Godot.InputEvent.InputEvent'Tag, Counted => True, Owned => False)), Event_Position_Value, Normal_Value,
        Integer (Shape_Idx_Value));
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

end Godot.Virtuals.CollisionObject3D;
