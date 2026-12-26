--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Image;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.BitMap is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.BitMap.BitMap do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return BitMap'Class is
   begin
      return BitMap'Class (Runtime.Construct_Object ("BitMap", BitMap'Tag));
   end Create;

   Create_Bind : Runtime.Method_Cache;

   procedure Create (Self : Godot.BitMap.BitMap; Size : Godot.Vector2i) is
      Size_Argument : aliased constant Godot.Vector2i := Size;
   begin
      Runtime.Call (Create_Bind, "BitMap", "create", 1130785943, Runtime.Not_Null (Godot.Handle (Self)),
         [Size_Argument'Address], System.Null_Address);
   end Create;

   Create_From_Image_Alpha_Bind : Runtime.Method_Cache;

   procedure Create_From_Image_Alpha
     (Self        : Godot.BitMap.BitMap;
      Image_Value : Godot.Image.Image'Class;
      Threshold   : Float := 0.1) is
      Image_Value_Argument : aliased constant System.Address := Godot.Handle (Image_Value);
      Threshold_Argument : aliased constant Long_Float := Long_Float (Threshold);
   begin
      Runtime.Call (Create_From_Image_Alpha_Bind, "BitMap", "create_from_image_alpha", 106271684,
         Runtime.Not_Null (Godot.Handle (Self)), [Image_Value_Argument'Address, Threshold_Argument'Address],
         System.Null_Address);
   end Create_From_Image_Alpha;

   Set_Bitv_Bind : Runtime.Method_Cache;

   procedure Set_Bitv
     (Self     : Godot.BitMap.BitMap;
      Position : Godot.Vector2i;
      Bit      : Boolean) is
      Position_Argument : aliased constant Godot.Vector2i := Position;
      Bit_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Bit);
   begin
      Runtime.Call (Set_Bitv_Bind, "BitMap", "set_bitv", 4153096796, Runtime.Not_Null (Godot.Handle (Self)),
         [Position_Argument'Address, Bit_Argument'Address], System.Null_Address);
   end Set_Bitv;

   Set_Bit_Bind : Runtime.Method_Cache;

   procedure Set_Bit
     (Self : Godot.BitMap.BitMap;
      X    : Integer;
      Y    : Integer;
      Bit  : Boolean) is
      X_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (X);
      Y_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Y);
      Bit_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Bit);
   begin
      Runtime.Call (Set_Bit_Bind, "BitMap", "set_bit", 1383440665, Runtime.Not_Null (Godot.Handle (Self)),
         [X_Argument'Address, Y_Argument'Address, Bit_Argument'Address], System.Null_Address);
   end Set_Bit;

   Get_Bitv_Bind : Runtime.Method_Cache;

   function Get_Bitv (Self : Godot.BitMap.BitMap; Position : Godot.Vector2i) return Boolean is
      Position_Argument : aliased constant Godot.Vector2i := Position;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Bitv_Bind, "BitMap", "get_bitv", 3900751641, Runtime.Not_Null (Godot.Handle (Self)),
         [Position_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Bitv;

   Get_Bit_Bind : Runtime.Method_Cache;

   function Get_Bit
     (Self : Godot.BitMap.BitMap;
      X    : Integer;
      Y    : Integer) return Boolean is
      X_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (X);
      Y_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Y);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Bit_Bind, "BitMap", "get_bit", 2522259332, Runtime.Not_Null (Godot.Handle (Self)),
         [X_Argument'Address, Y_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Bit;

   Set_Bit_Rect_Bind : Runtime.Method_Cache;

   procedure Set_Bit_Rect
     (Self : Godot.BitMap.BitMap;
      Rect : Godot.Rect2i;
      Bit  : Boolean) is
      Rect_Argument : aliased constant Godot.Rect2i := Rect;
      Bit_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Bit);
   begin
      Runtime.Call (Set_Bit_Rect_Bind, "BitMap", "set_bit_rect", 472162941, Runtime.Not_Null (Godot.Handle (Self)),
         [Rect_Argument'Address, Bit_Argument'Address], System.Null_Address);
   end Set_Bit_Rect;

   Get_True_Bit_Count_Bind : Runtime.Method_Cache;

   function Get_True_Bit_Count (Self : Godot.BitMap.BitMap) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_True_Bit_Count_Bind, "BitMap", "get_true_bit_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_True_Bit_Count;

   Get_Size_Bind : Runtime.Method_Cache;

   function Get_Size (Self : Godot.BitMap.BitMap) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Size_Bind, "BitMap", "get_size", 3690982128, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Size;

   Resize_Bind : Runtime.Method_Cache;

   procedure Resize (Self : Godot.BitMap.BitMap; New_Size : Godot.Vector2i) is
      New_Size_Argument : aliased constant Godot.Vector2i := New_Size;
   begin
      Runtime.Call (Resize_Bind, "BitMap", "resize", 1130785943, Runtime.Not_Null (Godot.Handle (Self)),
         [New_Size_Argument'Address], System.Null_Address);
   end Resize;

   Grow_Mask_Bind : Runtime.Method_Cache;

   procedure Grow_Mask
     (Self   : Godot.BitMap.BitMap;
      Pixels : Integer;
      Rect   : Godot.Rect2i) is
      Pixels_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Pixels);
      Rect_Argument : aliased constant Godot.Rect2i := Rect;
   begin
      Runtime.Call (Grow_Mask_Bind, "BitMap", "grow_mask", 3317281434, Runtime.Not_Null (Godot.Handle (Self)),
         [Pixels_Argument'Address, Rect_Argument'Address], System.Null_Address);
   end Grow_Mask;

   Convert_To_Image_Bind : Runtime.Method_Cache;

   function Convert_To_Image (Self : Godot.BitMap.BitMap) return Godot.Image.Image'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Convert_To_Image_Bind, "BitMap", "convert_to_image", 4190603485,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Owned => True));
   end Convert_To_Image;

   Opaque_To_Polygons_Bind : Runtime.Method_Cache;

   function Opaque_To_Polygons
     (Self    : Godot.BitMap.BitMap;
      Rect    : Godot.Rect2i;
      Epsilon : Float := 2.0) return Godot.GArray is
      Rect_Argument : aliased constant Godot.Rect2i := Rect;
      Epsilon_Argument : aliased constant Long_Float := Long_Float (Epsilon);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Opaque_To_Polygons_Bind, "BitMap", "opaque_to_polygons", 48478126,
         Runtime.Not_Null (Godot.Handle (Self)), [Rect_Argument'Address, Epsilon_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Opaque_To_Polygons;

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
      Runtime.Register_Class ("BitMap", Godot.BitMap.BitMap'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.BitMap;
