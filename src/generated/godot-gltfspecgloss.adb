--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Image;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.GLTFSpecGloss is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GLTFSpecGloss.GLTFSpecGloss do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GLTFSpecGloss'Class is
   begin
      return GLTFSpecGloss'Class (Runtime.Construct_Object ("GLTFSpecGloss", GLTFSpecGloss'Tag, Counted => True));
   end Create;

   Get_Diffuse_Img_Bind : Runtime.Method_Cache;

   function Get_Diffuse_Img (Self : Godot.GLTFSpecGloss.GLTFSpecGloss) return Godot.Image.Image'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Diffuse_Img_Bind, "GLTFSpecGloss", "get_diffuse_img", 564927088, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Counted => True, Owned => True));
   end Get_Diffuse_Img;

   Set_Diffuse_Img_Bind : Runtime.Method_Cache;

   procedure Set_Diffuse_Img (Self : Godot.GLTFSpecGloss.GLTFSpecGloss; Diffuse_Img : Godot.Image.Image'Class) is
      Diffuse_Img_Argument : aliased constant System.Address := Godot.Handle (Diffuse_Img);
   begin
      Runtime.Call (Set_Diffuse_Img_Bind, "GLTFSpecGloss", "set_diffuse_img", 532598488, Godot.Handle (Self),
         [Diffuse_Img_Argument'Address], System.Null_Address);
   end Set_Diffuse_Img;

   Get_Diffuse_Factor_Bind : Runtime.Method_Cache;

   function Get_Diffuse_Factor (Self : Godot.GLTFSpecGloss.GLTFSpecGloss) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Diffuse_Factor_Bind, "GLTFSpecGloss", "get_diffuse_factor", 3200896285, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Diffuse_Factor;

   Set_Diffuse_Factor_Bind : Runtime.Method_Cache;

   procedure Set_Diffuse_Factor (Self : Godot.GLTFSpecGloss.GLTFSpecGloss; Diffuse_Factor : Godot.Color) is
      Diffuse_Factor_Argument : aliased constant Godot.Color := Diffuse_Factor;
   begin
      Runtime.Call (Set_Diffuse_Factor_Bind, "GLTFSpecGloss", "set_diffuse_factor", 2920490490, Godot.Handle (Self),
         [Diffuse_Factor_Argument'Address], System.Null_Address);
   end Set_Diffuse_Factor;

   Get_Gloss_Factor_Bind : Runtime.Method_Cache;

   function Get_Gloss_Factor (Self : Godot.GLTFSpecGloss.GLTFSpecGloss) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Gloss_Factor_Bind, "GLTFSpecGloss", "get_gloss_factor", 191475506, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Gloss_Factor;

   Set_Gloss_Factor_Bind : Runtime.Method_Cache;

   procedure Set_Gloss_Factor (Self : Godot.GLTFSpecGloss.GLTFSpecGloss; Gloss_Factor : Float) is
      Gloss_Factor_Argument : aliased constant Long_Float := Long_Float (Gloss_Factor);
   begin
      Runtime.Call (Set_Gloss_Factor_Bind, "GLTFSpecGloss", "set_gloss_factor", 373806689, Godot.Handle (Self),
         [Gloss_Factor_Argument'Address], System.Null_Address);
   end Set_Gloss_Factor;

   Get_Specular_Factor_Bind : Runtime.Method_Cache;

   function Get_Specular_Factor (Self : Godot.GLTFSpecGloss.GLTFSpecGloss) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Specular_Factor_Bind, "GLTFSpecGloss", "get_specular_factor", 3200896285, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Specular_Factor;

   Set_Specular_Factor_Bind : Runtime.Method_Cache;

   procedure Set_Specular_Factor (Self : Godot.GLTFSpecGloss.GLTFSpecGloss; Specular_Factor : Godot.Color) is
      Specular_Factor_Argument : aliased constant Godot.Color := Specular_Factor;
   begin
      Runtime.Call (Set_Specular_Factor_Bind, "GLTFSpecGloss", "set_specular_factor", 2920490490, Godot.Handle (Self),
         [Specular_Factor_Argument'Address], System.Null_Address);
   end Set_Specular_Factor;

   Get_Spec_Gloss_Img_Bind : Runtime.Method_Cache;

   function Get_Spec_Gloss_Img (Self : Godot.GLTFSpecGloss.GLTFSpecGloss) return Godot.Image.Image'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Spec_Gloss_Img_Bind, "GLTFSpecGloss", "get_spec_gloss_img", 564927088, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Counted => True, Owned => True));
   end Get_Spec_Gloss_Img;

   Set_Spec_Gloss_Img_Bind : Runtime.Method_Cache;

   procedure Set_Spec_Gloss_Img (Self : Godot.GLTFSpecGloss.GLTFSpecGloss; Spec_Gloss_Img : Godot.Image.Image'Class) is
      Spec_Gloss_Img_Argument : aliased constant System.Address := Godot.Handle (Spec_Gloss_Img);
   begin
      Runtime.Call (Set_Spec_Gloss_Img_Bind, "GLTFSpecGloss", "set_spec_gloss_img", 532598488, Godot.Handle (Self),
         [Spec_Gloss_Img_Argument'Address], System.Null_Address);
   end Set_Spec_Gloss_Img;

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
      Setup_Local_To_Scene_Callback :
        access procedure
          (Self : in out Extended) := Setup_Local_To_Scene;
      procedure Setup_Local_To_Scene_Thunk
        is new Godot.Virtuals.Resource.Setup_Local_To_Scene
          (Extended, Setup_Local_To_Scene_Callback);
      Get_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Rid;
      procedure Get_Rid_Thunk
        is new Godot.Virtuals.Resource.Get_Rid
          (Extended, Get_Rid_Callback);
      Reset_State_Callback :
        access procedure
          (Self : in out Extended) := Reset_State;
      procedure Reset_State_Thunk
        is new Godot.Virtuals.Resource.Reset_State
          (Extended, Reset_State_Callback);
      Set_Path_Cache_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Set_Path_Cache;
      procedure Set_Path_Cache_Thunk
        is new Godot.Virtuals.Resource.Set_Path_Cache
          (Extended, Set_Path_Cache_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "GLTFSpecGloss", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Setup_Local_To_Scene /= null then
            Registry.Add_Virtual (Class, "_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Registry.Add_Virtual (Class, "_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Registry.Add_Virtual (Class, "_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Registry.Add_Virtual (Class, "_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("GLTFSpecGloss", Godot.GLTFSpecGloss.GLTFSpecGloss'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.GLTFSpecGloss;
