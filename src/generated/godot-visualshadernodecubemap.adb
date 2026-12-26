--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.TextureLayered;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.VisualShaderNodeCubemap is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.VisualShaderNodeCubemap.VisualShaderNodeCubemap do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return VisualShaderNodeCubemap'Class is
   begin
      return VisualShaderNodeCubemap'Class (Runtime.Construct_Object ("VisualShaderNodeCubemap",
        VisualShaderNodeCubemap'Tag, Counted => True));
   end Create;

   Set_Source_Bind : Runtime.Method_Cache;

   procedure Set_Source
     (Self  : Godot.VisualShaderNodeCubemap.VisualShaderNodeCubemap;
      Value : Godot.VisualShaderNodeCubemap.Source) is
      Value_Argument : aliased constant Interfaces.Integer_64 := Godot.VisualShaderNodeCubemap.Source'Enum_Rep (Value);
   begin
      Runtime.Call (Set_Source_Bind, "VisualShaderNodeCubemap", "set_source", 1625400621, Godot.Handle (Self),
         [Value_Argument'Address], System.Null_Address);
   end Set_Source;

   Get_Source_Bind : Runtime.Method_Cache;

   function Get_Source
     (Self : Godot.VisualShaderNodeCubemap.VisualShaderNodeCubemap) return Godot.VisualShaderNodeCubemap.Source is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Source_Bind, "VisualShaderNodeCubemap", "get_source", 2222048781, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VisualShaderNodeCubemap.Source'Enum_Val (Result);
   end Get_Source;

   Set_Cube_Map_Bind : Runtime.Method_Cache;

   procedure Set_Cube_Map
     (Self  : Godot.VisualShaderNodeCubemap.VisualShaderNodeCubemap;
      Value : Godot.TextureLayered.TextureLayered'Class) is
      Value_Argument : aliased constant System.Address := Godot.Handle (Value);
   begin
      Runtime.Call (Set_Cube_Map_Bind, "VisualShaderNodeCubemap", "set_cube_map", 1278366092, Godot.Handle (Self),
         [Value_Argument'Address], System.Null_Address);
   end Set_Cube_Map;

   Get_Cube_Map_Bind : Runtime.Method_Cache;

   function Get_Cube_Map
     (Self : Godot.VisualShaderNodeCubemap.VisualShaderNodeCubemap) return Godot.TextureLayered.TextureLayered'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Cube_Map_Bind, "VisualShaderNodeCubemap", "get_cube_map", 3984243839, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextureLayered.TextureLayered'Class (Runtime.Wrap (Result, Godot.TextureLayered.TextureLayered'Tag,
         Counted => True, Owned => True));
   end Get_Cube_Map;

   Set_Texture_Type_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Type
     (Self  : Godot.VisualShaderNodeCubemap.VisualShaderNodeCubemap;
      Value : Godot.VisualShaderNodeCubemap.TextureType) is
      Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNodeCubemap.TextureType'Enum_Rep (Value);
   begin
      Runtime.Call (Set_Texture_Type_Bind, "VisualShaderNodeCubemap", "set_texture_type", 1899718876,
         Godot.Handle (Self), [Value_Argument'Address], System.Null_Address);
   end Set_Texture_Type;

   Get_Texture_Type_Bind : Runtime.Method_Cache;

   function Get_Texture_Type
     (Self : Godot.VisualShaderNodeCubemap.VisualShaderNodeCubemap) return Godot.VisualShaderNodeCubemap.TextureType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Texture_Type_Bind, "VisualShaderNodeCubemap", "get_texture_type", 3356498888,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VisualShaderNodeCubemap.TextureType'Enum_Val (Result);
   end Get_Texture_Type;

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
         Class := Registry.New_Class (Name, "VisualShaderNodeCubemap", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("VisualShaderNodeCubemap", Godot.VisualShaderNodeCubemap.VisualShaderNodeCubemap'Tag,
        Make'Access);
   end Register;

begin
   Register;
end Godot.VisualShaderNodeCubemap;
