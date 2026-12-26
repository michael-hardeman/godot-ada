--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Texture2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.VisualShaderNodeTexture is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.VisualShaderNodeTexture.VisualShaderNodeTexture do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return VisualShaderNodeTexture'Class is
   begin
      return VisualShaderNodeTexture'Class (Runtime.Construct_Object ("VisualShaderNodeTexture",
        VisualShaderNodeTexture'Tag));
   end Create;

   Set_Source_Bind : Runtime.Method_Cache;

   procedure Set_Source
     (Self  : Godot.VisualShaderNodeTexture.VisualShaderNodeTexture;
      Value : Godot.VisualShaderNodeTexture.Source) is
      Value_Argument : aliased constant Interfaces.Integer_64 := Godot.VisualShaderNodeTexture.Source'Enum_Rep (Value);
   begin
      Runtime.Call (Set_Source_Bind, "VisualShaderNodeTexture", "set_source", 905262939,
         Runtime.Not_Null (Godot.Handle (Self)), [Value_Argument'Address], System.Null_Address);
   end Set_Source;

   Get_Source_Bind : Runtime.Method_Cache;

   function Get_Source
     (Self : Godot.VisualShaderNodeTexture.VisualShaderNodeTexture) return Godot.VisualShaderNodeTexture.Source is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Source_Bind, "VisualShaderNodeTexture", "get_source", 2896297444,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VisualShaderNodeTexture.Source'Enum_Val (Result);
   end Get_Source;

   Set_Texture_Bind : Runtime.Method_Cache;

   procedure Set_Texture
     (Self  : Godot.VisualShaderNodeTexture.VisualShaderNodeTexture;
      Value : Godot.Texture2D.Texture2D'Class) is
      Value_Argument : aliased constant System.Address := Godot.Handle (Value);
   begin
      Runtime.Call (Set_Texture_Bind, "VisualShaderNodeTexture", "set_texture", 4051416890,
         Runtime.Not_Null (Godot.Handle (Self)), [Value_Argument'Address], System.Null_Address);
   end Set_Texture;

   Get_Texture_Bind : Runtime.Method_Cache;

   function Get_Texture
     (Self : Godot.VisualShaderNodeTexture.VisualShaderNodeTexture) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Texture_Bind, "VisualShaderNodeTexture", "get_texture", 3635182373,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Texture;

   Set_Texture_Type_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Type
     (Self  : Godot.VisualShaderNodeTexture.VisualShaderNodeTexture;
      Value : Godot.VisualShaderNodeTexture.TextureType) is
      Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNodeTexture.TextureType'Enum_Rep (Value);
   begin
      Runtime.Call (Set_Texture_Type_Bind, "VisualShaderNodeTexture", "set_texture_type", 986314081,
         Runtime.Not_Null (Godot.Handle (Self)), [Value_Argument'Address], System.Null_Address);
   end Set_Texture_Type;

   Get_Texture_Type_Bind : Runtime.Method_Cache;

   function Get_Texture_Type
     (Self : Godot.VisualShaderNodeTexture.VisualShaderNodeTexture) return Godot.VisualShaderNodeTexture.TextureType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Texture_Type_Bind, "VisualShaderNodeTexture", "get_texture_type", 3290430153,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VisualShaderNodeTexture.TextureType'Enum_Val (Result);
   end Get_Texture_Type;

   package body Extension is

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
         Shared.Start_Class;
         if Setup_Local_To_Scene /= null then
            Shared.Add_Virtual ("_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Shared.Add_Virtual ("_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Shared.Add_Virtual ("_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Shared.Add_Virtual ("_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("VisualShaderNodeTexture", Godot.VisualShaderNodeTexture.VisualShaderNodeTexture'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.VisualShaderNodeTexture;
