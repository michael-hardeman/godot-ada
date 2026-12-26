--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.CompositorEffect is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Render_Callback (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Effect_Callback_Type_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Render_Data_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Integer (Effect_Callback_Type_Value),
        Godot.RenderData.RenderData'Class (Runtime.Wrap (Render_Data_Value, Godot.RenderData.RenderData'Tag,
        Counted => False, Owned => False)));
   end Render_Callback;

end Godot.Virtuals.CompositorEffect;
