--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderSceneBuffersConfiguration;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.RenderSceneBuffersExtension;

package body Godot.RenderSceneBuffersExtension is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RenderSceneBuffersExtension.RenderSceneBuffersExtension do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RenderSceneBuffersExtension'Class is
   begin
      return RenderSceneBuffersExtension'Class (Runtime.Construct_Object ("RenderSceneBuffersExtension",
        RenderSceneBuffersExtension'Tag, Counted => True));
   end Create;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Configure_Callback :
        access procedure
          (Self   : in out Extended;
           Config : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration'Class) := Configure;
      procedure Configure_Thunk
        is new Godot.Virtuals.RenderSceneBuffersExtension.Configure
          (Extended, Configure_Callback);
      Set_Fsr_Sharpness_Callback :
        access procedure
          (Self          : in out Extended;
           Fsr_Sharpness : Float) := Set_Fsr_Sharpness;
      procedure Set_Fsr_Sharpness_Thunk
        is new Godot.Virtuals.RenderSceneBuffersExtension.Set_Fsr_Sharpness
          (Extended, Set_Fsr_Sharpness_Callback);
      Set_Texture_Mipmap_Bias_Callback :
        access procedure
          (Self                : in out Extended;
           Texture_Mipmap_Bias : Float) := Set_Texture_Mipmap_Bias;
      procedure Set_Texture_Mipmap_Bias_Thunk
        is new Godot.Virtuals.RenderSceneBuffersExtension.Set_Texture_Mipmap_Bias
          (Extended, Set_Texture_Mipmap_Bias_Callback);
      Set_Anisotropic_Filtering_Level_Callback :
        access procedure
          (Self                        : in out Extended;
           Anisotropic_Filtering_Level : Integer) := Set_Anisotropic_Filtering_Level;
      procedure Set_Anisotropic_Filtering_Level_Thunk
        is new Godot.Virtuals.RenderSceneBuffersExtension.Set_Anisotropic_Filtering_Level
          (Extended, Set_Anisotropic_Filtering_Level_Callback);
      Set_Use_Debanding_Callback :
        access procedure
          (Self          : in out Extended;
           Use_Debanding : Boolean) := Set_Use_Debanding;
      procedure Set_Use_Debanding_Thunk
        is new Godot.Virtuals.RenderSceneBuffersExtension.Set_Use_Debanding
          (Extended, Set_Use_Debanding_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "RenderSceneBuffersExtension", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Configure /= null then
            Registry.Add_Virtual (Class, "_configure", Configure_Thunk'Unrestricted_Access);
         end if;
         if Set_Fsr_Sharpness /= null then
            Registry.Add_Virtual (Class, "_set_fsr_sharpness", Set_Fsr_Sharpness_Thunk'Unrestricted_Access);
         end if;
         if Set_Texture_Mipmap_Bias /= null then
            Registry.Add_Virtual (Class, "_set_texture_mipmap_bias", Set_Texture_Mipmap_Bias_Thunk'Unrestricted_Access);
         end if;
         if Set_Anisotropic_Filtering_Level /= null then
            Registry.Add_Virtual (Class, "_set_anisotropic_filtering_level",
              Set_Anisotropic_Filtering_Level_Thunk'Unrestricted_Access);
         end if;
         if Set_Use_Debanding /= null then
            Registry.Add_Virtual (Class, "_set_use_debanding", Set_Use_Debanding_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RenderSceneBuffersExtension",
        Godot.RenderSceneBuffersExtension.RenderSceneBuffersExtension'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.RenderSceneBuffersExtension;
