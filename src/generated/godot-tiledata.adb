--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Material;
with Godot.NavigationPolygon;
with Godot.OccluderPolygon2D;
with Godot.Runtime;
with Godot.TileSet;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.TileData is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TileData.TileData do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return TileData'Class is
   begin
      return TileData'Class (Runtime.Construct_Object ("TileData", TileData'Tag));
   end Create;

   Set_Flip_H_Bind : Runtime.Method_Cache;

   procedure Set_Flip_H (Self : Godot.TileData.TileData; Flip_H : Boolean) is
      Flip_H_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Flip_H);
   begin
      Runtime.Call (Set_Flip_H_Bind, "TileData", "set_flip_h", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Flip_H_Argument'Address], System.Null_Address);
   end Set_Flip_H;

   Get_Flip_H_Bind : Runtime.Method_Cache;

   function Get_Flip_H (Self : Godot.TileData.TileData) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Flip_H_Bind, "TileData", "get_flip_h", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Flip_H;

   Set_Flip_V_Bind : Runtime.Method_Cache;

   procedure Set_Flip_V (Self : Godot.TileData.TileData; Flip_V : Boolean) is
      Flip_V_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Flip_V);
   begin
      Runtime.Call (Set_Flip_V_Bind, "TileData", "set_flip_v", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Flip_V_Argument'Address], System.Null_Address);
   end Set_Flip_V;

   Get_Flip_V_Bind : Runtime.Method_Cache;

   function Get_Flip_V (Self : Godot.TileData.TileData) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Flip_V_Bind, "TileData", "get_flip_v", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Flip_V;

   Set_Transpose_Bind : Runtime.Method_Cache;

   procedure Set_Transpose (Self : Godot.TileData.TileData; Transpose : Boolean) is
      Transpose_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Transpose);
   begin
      Runtime.Call (Set_Transpose_Bind, "TileData", "set_transpose", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Transpose_Argument'Address], System.Null_Address);
   end Set_Transpose;

   Get_Transpose_Bind : Runtime.Method_Cache;

   function Get_Transpose (Self : Godot.TileData.TileData) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Transpose_Bind, "TileData", "get_transpose", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Transpose;

   Set_Material_Bind : Runtime.Method_Cache;

   procedure Set_Material (Self : Godot.TileData.TileData; Material_Value : Godot.Material.Material'Class) is
      Material_Value_Argument : aliased constant System.Address := Godot.Handle (Material_Value);
   begin
      Runtime.Call (Set_Material_Bind, "TileData", "set_material", 2757459619, Runtime.Not_Null (Godot.Handle (Self)),
         [Material_Value_Argument'Address], System.Null_Address);
   end Set_Material;

   Get_Material_Bind : Runtime.Method_Cache;

   function Get_Material (Self : Godot.TileData.TileData) return Godot.Material.Material'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Material_Bind, "TileData", "get_material", 5934680, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Material.Material'Class (Runtime.Wrap (Result, Godot.Material.Material'Tag, Owned => True));
   end Get_Material;

   Set_Texture_Origin_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Origin (Self : Godot.TileData.TileData; Texture_Origin : Godot.Vector2i) is
      Texture_Origin_Argument : aliased constant Godot.Vector2i := Texture_Origin;
   begin
      Runtime.Call (Set_Texture_Origin_Bind, "TileData", "set_texture_origin", 1130785943,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Origin_Argument'Address], System.Null_Address);
   end Set_Texture_Origin;

   Get_Texture_Origin_Bind : Runtime.Method_Cache;

   function Get_Texture_Origin (Self : Godot.TileData.TileData) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Texture_Origin_Bind, "TileData", "get_texture_origin", 3690982128,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Texture_Origin;

   Set_Modulate_Bind : Runtime.Method_Cache;

   procedure Set_Modulate (Self : Godot.TileData.TileData; Modulate : Godot.Color) is
      Modulate_Argument : aliased constant Godot.Color := Modulate;
   begin
      Runtime.Call (Set_Modulate_Bind, "TileData", "set_modulate", 2920490490, Runtime.Not_Null (Godot.Handle (Self)),
         [Modulate_Argument'Address], System.Null_Address);
   end Set_Modulate;

   Get_Modulate_Bind : Runtime.Method_Cache;

   function Get_Modulate (Self : Godot.TileData.TileData) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Modulate_Bind, "TileData", "get_modulate", 3444240500, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Modulate;

   Set_Z_Index_Bind : Runtime.Method_Cache;

   procedure Set_Z_Index (Self : Godot.TileData.TileData; Z_Index : Integer) is
      Z_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Z_Index);
   begin
      Runtime.Call (Set_Z_Index_Bind, "TileData", "set_z_index", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Z_Index_Argument'Address], System.Null_Address);
   end Set_Z_Index;

   Get_Z_Index_Bind : Runtime.Method_Cache;

   function Get_Z_Index (Self : Godot.TileData.TileData) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Z_Index_Bind, "TileData", "get_z_index", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Z_Index;

   Set_Y_Sort_Origin_Bind : Runtime.Method_Cache;

   procedure Set_Y_Sort_Origin (Self : Godot.TileData.TileData; Y_Sort_Origin : Integer) is
      Y_Sort_Origin_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Y_Sort_Origin);
   begin
      Runtime.Call (Set_Y_Sort_Origin_Bind, "TileData", "set_y_sort_origin", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Y_Sort_Origin_Argument'Address], System.Null_Address);
   end Set_Y_Sort_Origin;

   Get_Y_Sort_Origin_Bind : Runtime.Method_Cache;

   function Get_Y_Sort_Origin (Self : Godot.TileData.TileData) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Y_Sort_Origin_Bind, "TileData", "get_y_sort_origin", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Y_Sort_Origin;

   Set_Occluder_Polygons_Count_Bind : Runtime.Method_Cache;

   procedure Set_Occluder_Polygons_Count
     (Self           : Godot.TileData.TileData;
      Layer_Id       : Integer;
      Polygons_Count : Integer) is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Polygons_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Polygons_Count);
   begin
      Runtime.Call (Set_Occluder_Polygons_Count_Bind, "TileData", "set_occluder_polygons_count", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address, Polygons_Count_Argument'Address],
         System.Null_Address);
   end Set_Occluder_Polygons_Count;

   Get_Occluder_Polygons_Count_Bind : Runtime.Method_Cache;

   function Get_Occluder_Polygons_Count (Self : Godot.TileData.TileData; Layer_Id : Integer) return Integer is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Occluder_Polygons_Count_Bind, "TileData", "get_occluder_polygons_count", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Occluder_Polygons_Count;

   Add_Occluder_Polygon_Bind : Runtime.Method_Cache;

   procedure Add_Occluder_Polygon (Self : Godot.TileData.TileData; Layer_Id : Integer) is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
   begin
      Runtime.Call (Add_Occluder_Polygon_Bind, "TileData", "add_occluder_polygon", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address], System.Null_Address);
   end Add_Occluder_Polygon;

   Remove_Occluder_Polygon_Bind : Runtime.Method_Cache;

   procedure Remove_Occluder_Polygon
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer) is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Polygon_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Polygon_Index);
   begin
      Runtime.Call (Remove_Occluder_Polygon_Bind, "TileData", "remove_occluder_polygon", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address, Polygon_Index_Argument'Address],
         System.Null_Address);
   end Remove_Occluder_Polygon;

   Set_Occluder_Polygon_Bind : Runtime.Method_Cache;

   procedure Set_Occluder_Polygon
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer;
      Polygon       : Godot.OccluderPolygon2D.OccluderPolygon2D'Class) is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Polygon_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Polygon_Index);
      Polygon_Argument : aliased constant System.Address := Godot.Handle (Polygon);
   begin
      Runtime.Call (Set_Occluder_Polygon_Bind, "TileData", "set_occluder_polygon", 164249167,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address, Polygon_Index_Argument'Address,
         Polygon_Argument'Address], System.Null_Address);
   end Set_Occluder_Polygon;

   Get_Occluder_Polygon_Bind : Runtime.Method_Cache;

   function Get_Occluder_Polygon
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer;
      Flip_H        : Boolean := False;
      Flip_V        : Boolean := False;
      Transpose     : Boolean := False) return Godot.OccluderPolygon2D.OccluderPolygon2D'Class is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Polygon_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Polygon_Index);
      Flip_H_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Flip_H);
      Flip_V_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Flip_V);
      Transpose_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Transpose);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Occluder_Polygon_Bind, "TileData", "get_occluder_polygon", 971166743,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address, Polygon_Index_Argument'Address,
         Flip_H_Argument'Address, Flip_V_Argument'Address, Transpose_Argument'Address], Result'Address);
      return Godot.OccluderPolygon2D.OccluderPolygon2D'Class (Runtime.Wrap (Result,
         Godot.OccluderPolygon2D.OccluderPolygon2D'Tag, Owned => True));
   end Get_Occluder_Polygon;

   Set_Occluder_Bind : Runtime.Method_Cache;

   procedure Set_Occluder
     (Self             : Godot.TileData.TileData;
      Layer_Id         : Integer;
      Occluder_Polygon : Godot.OccluderPolygon2D.OccluderPolygon2D'Class) is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Occluder_Polygon_Argument : aliased constant System.Address := Godot.Handle (Occluder_Polygon);
   begin
      Runtime.Call (Set_Occluder_Bind, "TileData", "set_occluder", 914399637, Runtime.Not_Null (Godot.Handle (Self)),
         [Layer_Id_Argument'Address, Occluder_Polygon_Argument'Address], System.Null_Address);
   end Set_Occluder;

   Get_Occluder_Bind : Runtime.Method_Cache;

   function Get_Occluder
     (Self      : Godot.TileData.TileData;
      Layer_Id  : Integer;
      Flip_H    : Boolean := False;
      Flip_V    : Boolean := False;
      Transpose : Boolean := False) return Godot.OccluderPolygon2D.OccluderPolygon2D'Class is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Flip_H_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Flip_H);
      Flip_V_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Flip_V);
      Transpose_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Transpose);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Occluder_Bind, "TileData", "get_occluder", 2377324099, Runtime.Not_Null (Godot.Handle (Self)),
         [Layer_Id_Argument'Address, Flip_H_Argument'Address, Flip_V_Argument'Address, Transpose_Argument'Address],
         Result'Address);
      return Godot.OccluderPolygon2D.OccluderPolygon2D'Class (Runtime.Wrap (Result,
         Godot.OccluderPolygon2D.OccluderPolygon2D'Tag, Owned => True));
   end Get_Occluder;

   Set_Constant_Linear_Velocity_Bind : Runtime.Method_Cache;

   procedure Set_Constant_Linear_Velocity
     (Self     : Godot.TileData.TileData;
      Layer_Id : Integer;
      Velocity : Godot.Vector2) is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Velocity_Argument : aliased constant Godot.Vector2 := Velocity;
   begin
      Runtime.Call (Set_Constant_Linear_Velocity_Bind, "TileData", "set_constant_linear_velocity", 163021252,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address, Velocity_Argument'Address],
         System.Null_Address);
   end Set_Constant_Linear_Velocity;

   Get_Constant_Linear_Velocity_Bind : Runtime.Method_Cache;

   function Get_Constant_Linear_Velocity (Self : Godot.TileData.TileData; Layer_Id : Integer) return Godot.Vector2 is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Constant_Linear_Velocity_Bind, "TileData", "get_constant_linear_velocity", 2299179447,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address], Result'Address);
      return Result;
   end Get_Constant_Linear_Velocity;

   Set_Constant_Angular_Velocity_Bind : Runtime.Method_Cache;

   procedure Set_Constant_Angular_Velocity
     (Self     : Godot.TileData.TileData;
      Layer_Id : Integer;
      Velocity : Float) is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Velocity_Argument : aliased constant Long_Float := Long_Float (Velocity);
   begin
      Runtime.Call (Set_Constant_Angular_Velocity_Bind, "TileData", "set_constant_angular_velocity", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address, Velocity_Argument'Address],
         System.Null_Address);
   end Set_Constant_Angular_Velocity;

   Get_Constant_Angular_Velocity_Bind : Runtime.Method_Cache;

   function Get_Constant_Angular_Velocity (Self : Godot.TileData.TileData; Layer_Id : Integer) return Float is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Constant_Angular_Velocity_Bind, "TileData", "get_constant_angular_velocity", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Constant_Angular_Velocity;

   Set_Collision_Polygons_Count_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Polygons_Count
     (Self           : Godot.TileData.TileData;
      Layer_Id       : Integer;
      Polygons_Count : Integer) is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Polygons_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Polygons_Count);
   begin
      Runtime.Call (Set_Collision_Polygons_Count_Bind, "TileData", "set_collision_polygons_count", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address, Polygons_Count_Argument'Address],
         System.Null_Address);
   end Set_Collision_Polygons_Count;

   Get_Collision_Polygons_Count_Bind : Runtime.Method_Cache;

   function Get_Collision_Polygons_Count (Self : Godot.TileData.TileData; Layer_Id : Integer) return Integer is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collision_Polygons_Count_Bind, "TileData", "get_collision_polygons_count", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Collision_Polygons_Count;

   Add_Collision_Polygon_Bind : Runtime.Method_Cache;

   procedure Add_Collision_Polygon (Self : Godot.TileData.TileData; Layer_Id : Integer) is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
   begin
      Runtime.Call (Add_Collision_Polygon_Bind, "TileData", "add_collision_polygon", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address], System.Null_Address);
   end Add_Collision_Polygon;

   Remove_Collision_Polygon_Bind : Runtime.Method_Cache;

   procedure Remove_Collision_Polygon
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer) is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Polygon_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Polygon_Index);
   begin
      Runtime.Call (Remove_Collision_Polygon_Bind, "TileData", "remove_collision_polygon", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address, Polygon_Index_Argument'Address],
         System.Null_Address);
   end Remove_Collision_Polygon;

   Set_Collision_Polygon_Points_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Polygon_Points
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer;
      Polygon       : Godot.PackedVector2Array) is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Polygon_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Polygon_Index);
   begin
      Runtime.Call (Set_Collision_Polygon_Points_Bind, "TileData", "set_collision_polygon_points", 3230546541,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address, Polygon_Index_Argument'Address,
         Polygon.Value.Native'Address], System.Null_Address);
   end Set_Collision_Polygon_Points;

   Get_Collision_Polygon_Points_Bind : Runtime.Method_Cache;

   function Get_Collision_Polygon_Points
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer) return Godot.PackedVector2Array is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Polygon_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Polygon_Index);
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Get_Collision_Polygon_Points_Bind, "TileData", "get_collision_polygon_points", 103942801,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address, Polygon_Index_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Collision_Polygon_Points;

   Set_Collision_Polygon_One_Way_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Polygon_One_Way
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer;
      One_Way       : Boolean) is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Polygon_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Polygon_Index);
      One_Way_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (One_Way);
   begin
      Runtime.Call (Set_Collision_Polygon_One_Way_Bind, "TileData", "set_collision_polygon_one_way", 1383440665,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address, Polygon_Index_Argument'Address,
         One_Way_Argument'Address], System.Null_Address);
   end Set_Collision_Polygon_One_Way;

   Is_Collision_Polygon_One_Way_Bind : Runtime.Method_Cache;

   function Is_Collision_Polygon_One_Way
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer) return Boolean is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Polygon_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Polygon_Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Collision_Polygon_One_Way_Bind, "TileData", "is_collision_polygon_one_way", 2522259332,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address, Polygon_Index_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Is_Collision_Polygon_One_Way;

   Set_Collision_Polygon_One_Way_Margin_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Polygon_One_Way_Margin
     (Self           : Godot.TileData.TileData;
      Layer_Id       : Integer;
      Polygon_Index  : Integer;
      One_Way_Margin : Float) is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Polygon_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Polygon_Index);
      One_Way_Margin_Argument : aliased constant Long_Float := Long_Float (One_Way_Margin);
   begin
      Runtime.Call (Set_Collision_Polygon_One_Way_Margin_Bind, "TileData", "set_collision_polygon_one_way_margin",
         3506521499, Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address,
         Polygon_Index_Argument'Address, One_Way_Margin_Argument'Address], System.Null_Address);
   end Set_Collision_Polygon_One_Way_Margin;

   Get_Collision_Polygon_One_Way_Margin_Bind : Runtime.Method_Cache;

   function Get_Collision_Polygon_One_Way_Margin
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer) return Float is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Polygon_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Polygon_Index);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Collision_Polygon_One_Way_Margin_Bind, "TileData", "get_collision_polygon_one_way_margin",
         3085491603, Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address,
         Polygon_Index_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Collision_Polygon_One_Way_Margin;

   Set_Terrain_Set_Bind : Runtime.Method_Cache;

   procedure Set_Terrain_Set (Self : Godot.TileData.TileData; Terrain_Set : Integer) is
      Terrain_Set_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain_Set);
   begin
      Runtime.Call (Set_Terrain_Set_Bind, "TileData", "set_terrain_set", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Terrain_Set_Argument'Address], System.Null_Address);
   end Set_Terrain_Set;

   Get_Terrain_Set_Bind : Runtime.Method_Cache;

   function Get_Terrain_Set (Self : Godot.TileData.TileData) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Terrain_Set_Bind, "TileData", "get_terrain_set", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Terrain_Set;

   Set_Terrain_Bind : Runtime.Method_Cache;

   procedure Set_Terrain (Self : Godot.TileData.TileData; Terrain : Integer) is
      Terrain_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain);
   begin
      Runtime.Call (Set_Terrain_Bind, "TileData", "set_terrain", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Terrain_Argument'Address], System.Null_Address);
   end Set_Terrain;

   Get_Terrain_Bind : Runtime.Method_Cache;

   function Get_Terrain (Self : Godot.TileData.TileData) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Terrain_Bind, "TileData", "get_terrain", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Terrain;

   Set_Terrain_Peering_Bit_Bind : Runtime.Method_Cache;

   procedure Set_Terrain_Peering_Bit
     (Self        : Godot.TileData.TileData;
      Peering_Bit : Godot.TileSet.CellNeighbor;
      Terrain     : Integer) is
      Peering_Bit_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TileSet.CellNeighbor'Enum_Rep (Peering_Bit);
      Terrain_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Terrain);
   begin
      Runtime.Call (Set_Terrain_Peering_Bit_Bind, "TileData", "set_terrain_peering_bit", 1084452308,
         Runtime.Not_Null (Godot.Handle (Self)), [Peering_Bit_Argument'Address, Terrain_Argument'Address],
         System.Null_Address);
   end Set_Terrain_Peering_Bit;

   Get_Terrain_Peering_Bit_Bind : Runtime.Method_Cache;

   function Get_Terrain_Peering_Bit
     (Self        : Godot.TileData.TileData;
      Peering_Bit : Godot.TileSet.CellNeighbor) return Integer is
      Peering_Bit_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TileSet.CellNeighbor'Enum_Rep (Peering_Bit);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Terrain_Peering_Bit_Bind, "TileData", "get_terrain_peering_bit", 3831796792,
         Runtime.Not_Null (Godot.Handle (Self)), [Peering_Bit_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Terrain_Peering_Bit;

   Is_Valid_Terrain_Peering_Bit_Bind : Runtime.Method_Cache;

   function Is_Valid_Terrain_Peering_Bit
     (Self        : Godot.TileData.TileData;
      Peering_Bit : Godot.TileSet.CellNeighbor) return Boolean is
      Peering_Bit_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TileSet.CellNeighbor'Enum_Rep (Peering_Bit);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Valid_Terrain_Peering_Bit_Bind, "TileData", "is_valid_terrain_peering_bit", 845723972,
         Runtime.Not_Null (Godot.Handle (Self)), [Peering_Bit_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Valid_Terrain_Peering_Bit;

   Set_Navigation_Polygon_Bind : Runtime.Method_Cache;

   procedure Set_Navigation_Polygon
     (Self               : Godot.TileData.TileData;
      Layer_Id           : Integer;
      Navigation_Polygon : Godot.NavigationPolygon.NavigationPolygon'Class) is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Navigation_Polygon_Argument : aliased constant System.Address := Godot.Handle (Navigation_Polygon);
   begin
      Runtime.Call (Set_Navigation_Polygon_Bind, "TileData", "set_navigation_polygon", 2224691167,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address, Navigation_Polygon_Argument'Address],
         System.Null_Address);
   end Set_Navigation_Polygon;

   Get_Navigation_Polygon_Bind : Runtime.Method_Cache;

   function Get_Navigation_Polygon
     (Self      : Godot.TileData.TileData;
      Layer_Id  : Integer;
      Flip_H    : Boolean := False;
      Flip_V    : Boolean := False;
      Transpose : Boolean := False) return Godot.NavigationPolygon.NavigationPolygon'Class is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Flip_H_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Flip_H);
      Flip_V_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Flip_V);
      Transpose_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Transpose);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Navigation_Polygon_Bind, "TileData", "get_navigation_polygon", 2907127272,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address, Flip_H_Argument'Address,
         Flip_V_Argument'Address, Transpose_Argument'Address], Result'Address);
      return Godot.NavigationPolygon.NavigationPolygon'Class (Runtime.Wrap (Result,
         Godot.NavigationPolygon.NavigationPolygon'Tag, Owned => True));
   end Get_Navigation_Polygon;

   Set_Probability_Bind : Runtime.Method_Cache;

   procedure Set_Probability (Self : Godot.TileData.TileData; Probability : Float) is
      Probability_Argument : aliased constant Long_Float := Long_Float (Probability);
   begin
      Runtime.Call (Set_Probability_Bind, "TileData", "set_probability", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Probability_Argument'Address], System.Null_Address);
   end Set_Probability;

   Get_Probability_Bind : Runtime.Method_Cache;

   function Get_Probability (Self : Godot.TileData.TileData) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Probability_Bind, "TileData", "get_probability", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Probability;

   Set_Custom_Data_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Data
     (Self       : Godot.TileData.TileData;
      Layer_Name : Godot.GString;
      Value      : Godot.Variant) is
   begin
      Runtime.Call (Set_Custom_Data_Bind, "TileData", "set_custom_data", 402577236,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Name.Value.Native'Address, Value.Value.Native'Address],
         System.Null_Address);
   end Set_Custom_Data;

   Get_Custom_Data_Bind : Runtime.Method_Cache;

   function Get_Custom_Data (Self : Godot.TileData.TileData; Layer_Name : Godot.GString) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Custom_Data_Bind, "TileData", "get_custom_data", 1868160156,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Custom_Data;

   Has_Custom_Data_Bind : Runtime.Method_Cache;

   function Has_Custom_Data (Self : Godot.TileData.TileData; Layer_Name : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Custom_Data_Bind, "TileData", "has_custom_data", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Custom_Data;

   Set_Custom_Data_By_Layer_Id_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Data_By_Layer_Id
     (Self     : Godot.TileData.TileData;
      Layer_Id : Integer;
      Value    : Godot.Variant) is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
   begin
      Runtime.Call (Set_Custom_Data_By_Layer_Id_Bind, "TileData", "set_custom_data_by_layer_id", 2152698145,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address, Value.Value.Native'Address],
         System.Null_Address);
   end Set_Custom_Data_By_Layer_Id;

   Get_Custom_Data_By_Layer_Id_Bind : Runtime.Method_Cache;

   function Get_Custom_Data_By_Layer_Id (Self : Godot.TileData.TileData; Layer_Id : Integer) return Godot.Variant is
      Layer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Id);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Custom_Data_By_Layer_Id_Bind, "TileData", "get_custom_data_by_layer_id", 4227898402,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Custom_Data_By_Layer_Id;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "TileData", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("TileData", Godot.TileData.TileData'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.TileData;
