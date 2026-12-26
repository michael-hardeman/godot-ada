--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Image;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.HeightMapShape3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.HeightMapShape3D.HeightMapShape3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return HeightMapShape3D'Class is
   begin
      return HeightMapShape3D'Class (Runtime.Construct_Object ("HeightMapShape3D", HeightMapShape3D'Tag));
   end Create;

   Set_Map_Width_Bind : Runtime.Method_Cache;

   procedure Set_Map_Width (Self : Godot.HeightMapShape3D.HeightMapShape3D; Width : Integer) is
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
   begin
      Runtime.Call (Set_Map_Width_Bind, "HeightMapShape3D", "set_map_width", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Width_Argument'Address], System.Null_Address);
   end Set_Map_Width;

   Get_Map_Width_Bind : Runtime.Method_Cache;

   function Get_Map_Width (Self : Godot.HeightMapShape3D.HeightMapShape3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Map_Width_Bind, "HeightMapShape3D", "get_map_width", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Map_Width;

   Set_Map_Depth_Bind : Runtime.Method_Cache;

   procedure Set_Map_Depth (Self : Godot.HeightMapShape3D.HeightMapShape3D; Height : Integer) is
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
   begin
      Runtime.Call (Set_Map_Depth_Bind, "HeightMapShape3D", "set_map_depth", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Height_Argument'Address], System.Null_Address);
   end Set_Map_Depth;

   Get_Map_Depth_Bind : Runtime.Method_Cache;

   function Get_Map_Depth (Self : Godot.HeightMapShape3D.HeightMapShape3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Map_Depth_Bind, "HeightMapShape3D", "get_map_depth", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Map_Depth;

   Set_Map_Data_Bind : Runtime.Method_Cache;

   procedure Set_Map_Data (Self : Godot.HeightMapShape3D.HeightMapShape3D; Data : Godot.PackedFloat32Array) is
   begin
      Runtime.Call (Set_Map_Data_Bind, "HeightMapShape3D", "set_map_data", 2899603908,
         Runtime.Not_Null (Godot.Handle (Self)), [Data.Value.Native'Address], System.Null_Address);
   end Set_Map_Data;

   Get_Map_Data_Bind : Runtime.Method_Cache;

   function Get_Map_Data (Self : Godot.HeightMapShape3D.HeightMapShape3D) return Godot.PackedFloat32Array is
      Result : aliased Godot.PackedFloat32Array;
   begin
      Runtime.Call (Get_Map_Data_Bind, "HeightMapShape3D", "get_map_data", 675695659,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Map_Data;

   Get_Min_Height_Bind : Runtime.Method_Cache;

   function Get_Min_Height (Self : Godot.HeightMapShape3D.HeightMapShape3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Min_Height_Bind, "HeightMapShape3D", "get_min_height", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Min_Height;

   Get_Max_Height_Bind : Runtime.Method_Cache;

   function Get_Max_Height (Self : Godot.HeightMapShape3D.HeightMapShape3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Max_Height_Bind, "HeightMapShape3D", "get_max_height", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Max_Height;

   Update_Map_Data_From_Image_Bind : Runtime.Method_Cache;

   procedure Update_Map_Data_From_Image
     (Self        : Godot.HeightMapShape3D.HeightMapShape3D;
      Image_Value : Godot.Image.Image'Class;
      Height_Min  : Float;
      Height_Max  : Float) is
      Image_Value_Argument : aliased constant System.Address := Godot.Handle (Image_Value);
      Height_Min_Argument : aliased constant Long_Float := Long_Float (Height_Min);
      Height_Max_Argument : aliased constant Long_Float := Long_Float (Height_Max);
   begin
      Runtime.Call (Update_Map_Data_From_Image_Bind, "HeightMapShape3D", "update_map_data_from_image", 2636652979,
         Runtime.Not_Null (Godot.Handle (Self)), [Image_Value_Argument'Address, Height_Min_Argument'Address,
         Height_Max_Argument'Address], System.Null_Address);
   end Update_Map_Data_From_Image;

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
      Runtime.Register_Class ("HeightMapShape3D", Godot.HeightMapShape3D.HeightMapShape3D'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.HeightMapShape3D;
