--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.VisualShaderNodeTextureParameter is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Set_Texture_Type_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Type
     (Self       : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter;
      Type_Value : Godot.VisualShaderNodeTextureParameter.TextureType) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNodeTextureParameter.TextureType'Enum_Rep (Type_Value);
   begin
      Runtime.Call (Set_Texture_Type_Bind, "VisualShaderNodeTextureParameter", "set_texture_type", 2227296876,
         Godot.Handle (Self), [Type_Value_Argument'Address], System.Null_Address);
   end Set_Texture_Type;

   Get_Texture_Type_Bind : Runtime.Method_Cache;

   function Get_Texture_Type
     (Self : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter)
     return Godot.VisualShaderNodeTextureParameter.TextureType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Texture_Type_Bind, "VisualShaderNodeTextureParameter", "get_texture_type", 367922070,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VisualShaderNodeTextureParameter.TextureType'Enum_Val (Result);
   end Get_Texture_Type;

   Set_Color_Default_Bind : Runtime.Method_Cache;

   procedure Set_Color_Default
     (Self  : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter;
      Color : Godot.VisualShaderNodeTextureParameter.ColorDefault) is
      Color_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNodeTextureParameter.ColorDefault'Enum_Rep (Color);
   begin
      Runtime.Call (Set_Color_Default_Bind, "VisualShaderNodeTextureParameter", "set_color_default", 4217624432,
         Godot.Handle (Self), [Color_Argument'Address], System.Null_Address);
   end Set_Color_Default;

   Get_Color_Default_Bind : Runtime.Method_Cache;

   function Get_Color_Default
     (Self : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter)
     return Godot.VisualShaderNodeTextureParameter.ColorDefault is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Color_Default_Bind, "VisualShaderNodeTextureParameter", "get_color_default", 3837060134,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VisualShaderNodeTextureParameter.ColorDefault'Enum_Val (Result);
   end Get_Color_Default;

   Set_Texture_Filter_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Filter
     (Self   : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter;
      Filter : Godot.VisualShaderNodeTextureParameter.TextureFilter) is
      Filter_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNodeTextureParameter.TextureFilter'Enum_Rep (Filter);
   begin
      Runtime.Call (Set_Texture_Filter_Bind, "VisualShaderNodeTextureParameter", "set_texture_filter", 2147684752,
         Godot.Handle (Self), [Filter_Argument'Address], System.Null_Address);
   end Set_Texture_Filter;

   Get_Texture_Filter_Bind : Runtime.Method_Cache;

   function Get_Texture_Filter
     (Self : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter)
     return Godot.VisualShaderNodeTextureParameter.TextureFilter is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Texture_Filter_Bind, "VisualShaderNodeTextureParameter", "get_texture_filter", 4184490817,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VisualShaderNodeTextureParameter.TextureFilter'Enum_Val (Result);
   end Get_Texture_Filter;

   Set_Texture_Repeat_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Repeat
     (Self   : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter;
      Repeat : Godot.VisualShaderNodeTextureParameter.TextureRepeat) is
      Repeat_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNodeTextureParameter.TextureRepeat'Enum_Rep (Repeat);
   begin
      Runtime.Call (Set_Texture_Repeat_Bind, "VisualShaderNodeTextureParameter", "set_texture_repeat", 2036143070,
         Godot.Handle (Self), [Repeat_Argument'Address], System.Null_Address);
   end Set_Texture_Repeat;

   Get_Texture_Repeat_Bind : Runtime.Method_Cache;

   function Get_Texture_Repeat
     (Self : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter)
     return Godot.VisualShaderNodeTextureParameter.TextureRepeat is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Texture_Repeat_Bind, "VisualShaderNodeTextureParameter", "get_texture_repeat", 1690132794,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VisualShaderNodeTextureParameter.TextureRepeat'Enum_Val (Result);
   end Get_Texture_Repeat;

   Set_Texture_Source_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Source
     (Self   : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter;
      Source : Godot.VisualShaderNodeTextureParameter.TextureSource) is
      Source_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNodeTextureParameter.TextureSource'Enum_Rep (Source);
   begin
      Runtime.Call (Set_Texture_Source_Bind, "VisualShaderNodeTextureParameter", "set_texture_source", 1212687372,
         Godot.Handle (Self), [Source_Argument'Address], System.Null_Address);
   end Set_Texture_Source;

   Get_Texture_Source_Bind : Runtime.Method_Cache;

   function Get_Texture_Source
     (Self : Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter)
     return Godot.VisualShaderNodeTextureParameter.TextureSource is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Texture_Source_Bind, "VisualShaderNodeTextureParameter", "get_texture_source", 2039092262,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VisualShaderNodeTextureParameter.TextureSource'Enum_Val (Result);
   end Get_Texture_Source;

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
         Class := Registry.New_Class (Name, "VisualShaderNodeTextureParameter", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("VisualShaderNodeTextureParameter",
        Godot.VisualShaderNodeTextureParameter.VisualShaderNodeTextureParameter'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.VisualShaderNodeTextureParameter;
