--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.RenderSceneBuffersExtension is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Configure (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Config_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self,
        Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration'Class (Runtime.Wrap (Config_Value,
        Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration'Tag, Counted => True, Owned => False)));
   end Configure;

   procedure Set_Fsr_Sharpness (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Fsr_Sharpness_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Float (Fsr_Sharpness_Value));
   end Set_Fsr_Sharpness;

   procedure Set_Texture_Mipmap_Bias (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Texture_Mipmap_Bias_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Float (Texture_Mipmap_Bias_Value));
   end Set_Texture_Mipmap_Bias;

   procedure Set_Anisotropic_Filtering_Level (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Anisotropic_Filtering_Level_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments,
        1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Integer (Anisotropic_Filtering_Level_Value));
   end Set_Anisotropic_Filtering_Level;

   procedure Set_Use_Debanding (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Use_Debanding_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Use_Debanding_Value /= 0);
   end Set_Use_Debanding;

end Godot.Virtuals.RenderSceneBuffersExtension;
