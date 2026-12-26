--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.CapsuleShape2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.CapsuleShape2D.CapsuleShape2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return CapsuleShape2D'Class is
   begin
      return CapsuleShape2D'Class (Runtime.Construct_Object ("CapsuleShape2D", CapsuleShape2D'Tag));
   end Create;

   Set_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Radius (Self : Godot.CapsuleShape2D.CapsuleShape2D; Radius : Float) is
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Set_Radius_Bind, "CapsuleShape2D", "set_radius", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Radius_Argument'Address], System.Null_Address);
   end Set_Radius;

   Get_Radius_Bind : Runtime.Method_Cache;

   function Get_Radius (Self : Godot.CapsuleShape2D.CapsuleShape2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Radius_Bind, "CapsuleShape2D", "get_radius", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Radius;

   Set_Height_Bind : Runtime.Method_Cache;

   procedure Set_Height (Self : Godot.CapsuleShape2D.CapsuleShape2D; Height : Float) is
      Height_Argument : aliased constant Long_Float := Long_Float (Height);
   begin
      Runtime.Call (Set_Height_Bind, "CapsuleShape2D", "set_height", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Height_Argument'Address], System.Null_Address);
   end Set_Height;

   Get_Height_Bind : Runtime.Method_Cache;

   function Get_Height (Self : Godot.CapsuleShape2D.CapsuleShape2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Height_Bind, "CapsuleShape2D", "get_height", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Height;

   Set_Mid_Height_Bind : Runtime.Method_Cache;

   procedure Set_Mid_Height (Self : Godot.CapsuleShape2D.CapsuleShape2D; Mid_Height : Float) is
      Mid_Height_Argument : aliased constant Long_Float := Long_Float (Mid_Height);
   begin
      Runtime.Call (Set_Mid_Height_Bind, "CapsuleShape2D", "set_mid_height", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Mid_Height_Argument'Address], System.Null_Address);
   end Set_Mid_Height;

   Get_Mid_Height_Bind : Runtime.Method_Cache;

   function Get_Mid_Height (Self : Godot.CapsuleShape2D.CapsuleShape2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Mid_Height_Bind, "CapsuleShape2D", "get_mid_height", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Mid_Height;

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
      Runtime.Register_Class ("CapsuleShape2D", Godot.CapsuleShape2D.CapsuleShape2D'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.CapsuleShape2D;
