--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Texture2D;
with Godot.TileData;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.TileSetAtlasSource is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TileSetAtlasSource.TileSetAtlasSource do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return TileSetAtlasSource'Class is
   begin
      return TileSetAtlasSource'Class (Runtime.Construct_Object ("TileSetAtlasSource", TileSetAtlasSource'Tag));
   end Create;

   Set_Texture_Bind : Runtime.Method_Cache;

   procedure Set_Texture
     (Self    : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Texture : Godot.Texture2D.Texture2D'Class) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Set_Texture_Bind, "TileSetAtlasSource", "set_texture", 4051416890,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address], System.Null_Address);
   end Set_Texture;

   Get_Texture_Bind : Runtime.Method_Cache;

   function Get_Texture (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Texture_Bind, "TileSetAtlasSource", "get_texture", 3635182373,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Texture;

   Set_Margins_Bind : Runtime.Method_Cache;

   procedure Set_Margins (Self : Godot.TileSetAtlasSource.TileSetAtlasSource; Margins : Godot.Vector2i) is
      Margins_Argument : aliased constant Godot.Vector2i := Margins;
   begin
      Runtime.Call (Set_Margins_Bind, "TileSetAtlasSource", "set_margins", 1130785943,
         Runtime.Not_Null (Godot.Handle (Self)), [Margins_Argument'Address], System.Null_Address);
   end Set_Margins;

   Get_Margins_Bind : Runtime.Method_Cache;

   function Get_Margins (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Margins_Bind, "TileSetAtlasSource", "get_margins", 3690982128,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Margins;

   Set_Separation_Bind : Runtime.Method_Cache;

   procedure Set_Separation (Self : Godot.TileSetAtlasSource.TileSetAtlasSource; Separation : Godot.Vector2i) is
      Separation_Argument : aliased constant Godot.Vector2i := Separation;
   begin
      Runtime.Call (Set_Separation_Bind, "TileSetAtlasSource", "set_separation", 1130785943,
         Runtime.Not_Null (Godot.Handle (Self)), [Separation_Argument'Address], System.Null_Address);
   end Set_Separation;

   Get_Separation_Bind : Runtime.Method_Cache;

   function Get_Separation (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Separation_Bind, "TileSetAtlasSource", "get_separation", 3690982128,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Separation;

   Set_Texture_Region_Size_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Region_Size
     (Self                : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Texture_Region_Size : Godot.Vector2i) is
      Texture_Region_Size_Argument : aliased constant Godot.Vector2i := Texture_Region_Size;
   begin
      Runtime.Call (Set_Texture_Region_Size_Bind, "TileSetAtlasSource", "set_texture_region_size", 1130785943,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Region_Size_Argument'Address], System.Null_Address);
   end Set_Texture_Region_Size;

   Get_Texture_Region_Size_Bind : Runtime.Method_Cache;

   function Get_Texture_Region_Size (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Texture_Region_Size_Bind, "TileSetAtlasSource", "get_texture_region_size", 3690982128,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Texture_Region_Size;

   Set_Use_Texture_Padding_Bind : Runtime.Method_Cache;

   procedure Set_Use_Texture_Padding
     (Self                : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Use_Texture_Padding : Boolean) is
      Use_Texture_Padding_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Texture_Padding);
   begin
      Runtime.Call (Set_Use_Texture_Padding_Bind, "TileSetAtlasSource", "set_use_texture_padding", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Use_Texture_Padding_Argument'Address], System.Null_Address);
   end Set_Use_Texture_Padding;

   Get_Use_Texture_Padding_Bind : Runtime.Method_Cache;

   function Get_Use_Texture_Padding (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Use_Texture_Padding_Bind, "TileSetAtlasSource", "get_use_texture_padding", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Use_Texture_Padding;

   Create_Tile_Bind : Runtime.Method_Cache;

   procedure Create_Tile
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Size         : Godot.Vector2i := Godot.Vector2i'(1, 1)) is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Size_Argument : aliased constant Godot.Vector2i := Size;
   begin
      Runtime.Call (Create_Tile_Bind, "TileSetAtlasSource", "create_tile", 190528769,
         Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address, Size_Argument'Address],
         System.Null_Address);
   end Create_Tile;

   Remove_Tile_Bind : Runtime.Method_Cache;

   procedure Remove_Tile (Self : Godot.TileSetAtlasSource.TileSetAtlasSource; Atlas_Coords : Godot.Vector2i) is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
   begin
      Runtime.Call (Remove_Tile_Bind, "TileSetAtlasSource", "remove_tile", 1130785943,
         Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address], System.Null_Address);
   end Remove_Tile;

   Move_Tile_In_Atlas_Bind : Runtime.Method_Cache;

   procedure Move_Tile_In_Atlas
     (Self             : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords     : Godot.Vector2i;
      New_Atlas_Coords : Godot.Vector2i := Godot.Vector2i'(-1, -1);
      New_Size         : Godot.Vector2i := Godot.Vector2i'(-1, -1)) is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      New_Atlas_Coords_Argument : aliased constant Godot.Vector2i := New_Atlas_Coords;
      New_Size_Argument : aliased constant Godot.Vector2i := New_Size;
   begin
      Runtime.Call (Move_Tile_In_Atlas_Bind, "TileSetAtlasSource", "move_tile_in_atlas", 3870111920,
         Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address, New_Atlas_Coords_Argument'Address,
         New_Size_Argument'Address], System.Null_Address);
   end Move_Tile_In_Atlas;

   Get_Tile_Size_In_Atlas_Bind : Runtime.Method_Cache;

   function Get_Tile_Size_In_Atlas
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Godot.Vector2i is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Tile_Size_In_Atlas_Bind, "TileSetAtlasSource", "get_tile_size_in_atlas", 3050897911,
         Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address], Result'Address);
      return Result;
   end Get_Tile_Size_In_Atlas;

   Has_Room_For_Tile_Bind : Runtime.Method_Cache;

   function Has_Room_For_Tile
     (Self                 : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords         : Godot.Vector2i;
      Size                 : Godot.Vector2i;
      Animation_Columns    : Integer;
      Animation_Separation : Godot.Vector2i;
      Frames_Count         : Integer;
      Ignored_Tile         : Godot.Vector2i := Godot.Vector2i'(-1, -1)) return Boolean is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Animation_Columns_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Animation_Columns);
      Animation_Separation_Argument : aliased constant Godot.Vector2i := Animation_Separation;
      Frames_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frames_Count);
      Ignored_Tile_Argument : aliased constant Godot.Vector2i := Ignored_Tile;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Room_For_Tile_Bind, "TileSetAtlasSource", "has_room_for_tile", 3018597268,
         Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address, Size_Argument'Address,
         Animation_Columns_Argument'Address, Animation_Separation_Argument'Address, Frames_Count_Argument'Address,
         Ignored_Tile_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Room_For_Tile;

   Get_Tiles_To_Be_Removed_On_Change_Bind : Runtime.Method_Cache;

   function Get_Tiles_To_Be_Removed_On_Change
     (Self                : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Texture             : Godot.Texture2D.Texture2D'Class;
      Margins             : Godot.Vector2i;
      Separation          : Godot.Vector2i;
      Texture_Region_Size : Godot.Vector2i) return Godot.PackedVector2Array is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
      Margins_Argument : aliased constant Godot.Vector2i := Margins;
      Separation_Argument : aliased constant Godot.Vector2i := Separation;
      Texture_Region_Size_Argument : aliased constant Godot.Vector2i := Texture_Region_Size;
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Get_Tiles_To_Be_Removed_On_Change_Bind, "TileSetAtlasSource", "get_tiles_to_be_removed_on_change",
         1240378054, Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Margins_Argument'Address,
         Separation_Argument'Address, Texture_Region_Size_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Tiles_To_Be_Removed_On_Change;

   Get_Tile_At_Coords_Bind : Runtime.Method_Cache;

   function Get_Tile_At_Coords
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Godot.Vector2i is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Tile_At_Coords_Bind, "TileSetAtlasSource", "get_tile_at_coords", 3050897911,
         Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address], Result'Address);
      return Result;
   end Get_Tile_At_Coords;

   Has_Tiles_Outside_Texture_Bind : Runtime.Method_Cache;

   function Has_Tiles_Outside_Texture (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Tiles_Outside_Texture_Bind, "TileSetAtlasSource", "has_tiles_outside_texture", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Tiles_Outside_Texture;

   Clear_Tiles_Outside_Texture_Bind : Runtime.Method_Cache;

   procedure Clear_Tiles_Outside_Texture (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) is
   begin
      Runtime.Call (Clear_Tiles_Outside_Texture_Bind, "TileSetAtlasSource", "clear_tiles_outside_texture", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Tiles_Outside_Texture;

   Set_Tile_Animation_Columns_Bind : Runtime.Method_Cache;

   procedure Set_Tile_Animation_Columns
     (Self          : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords  : Godot.Vector2i;
      Frame_Columns : Integer) is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Frame_Columns_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frame_Columns);
   begin
      Runtime.Call (Set_Tile_Animation_Columns_Bind, "TileSetAtlasSource", "set_tile_animation_columns", 3200960707,
         Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address, Frame_Columns_Argument'Address],
         System.Null_Address);
   end Set_Tile_Animation_Columns;

   Get_Tile_Animation_Columns_Bind : Runtime.Method_Cache;

   function Get_Tile_Animation_Columns
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Integer is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tile_Animation_Columns_Bind, "TileSetAtlasSource", "get_tile_animation_columns", 2485466453,
         Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Tile_Animation_Columns;

   Set_Tile_Animation_Separation_Bind : Runtime.Method_Cache;

   procedure Set_Tile_Animation_Separation
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Separation   : Godot.Vector2i) is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Separation_Argument : aliased constant Godot.Vector2i := Separation;
   begin
      Runtime.Call (Set_Tile_Animation_Separation_Bind, "TileSetAtlasSource", "set_tile_animation_separation",
         1941061099, Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address,
         Separation_Argument'Address], System.Null_Address);
   end Set_Tile_Animation_Separation;

   Get_Tile_Animation_Separation_Bind : Runtime.Method_Cache;

   function Get_Tile_Animation_Separation
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Godot.Vector2i is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Tile_Animation_Separation_Bind, "TileSetAtlasSource", "get_tile_animation_separation",
         3050897911, Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address], Result'Address);
      return Result;
   end Get_Tile_Animation_Separation;

   Set_Tile_Animation_Speed_Bind : Runtime.Method_Cache;

   procedure Set_Tile_Animation_Speed
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Speed        : Float) is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Speed_Argument : aliased constant Long_Float := Long_Float (Speed);
   begin
      Runtime.Call (Set_Tile_Animation_Speed_Bind, "TileSetAtlasSource", "set_tile_animation_speed", 2262553149,
         Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address, Speed_Argument'Address],
         System.Null_Address);
   end Set_Tile_Animation_Speed;

   Get_Tile_Animation_Speed_Bind : Runtime.Method_Cache;

   function Get_Tile_Animation_Speed
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Float is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Tile_Animation_Speed_Bind, "TileSetAtlasSource", "get_tile_animation_speed", 719993801,
         Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Tile_Animation_Speed;

   Set_Tile_Animation_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Tile_Animation_Mode
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Mode         : Godot.TileSetAtlasSource.TileAnimationMode) is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TileSetAtlasSource.TileAnimationMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Tile_Animation_Mode_Bind, "TileSetAtlasSource", "set_tile_animation_mode", 3192753483,
         Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address, Mode_Argument'Address],
         System.Null_Address);
   end Set_Tile_Animation_Mode;

   Get_Tile_Animation_Mode_Bind : Runtime.Method_Cache;

   function Get_Tile_Animation_Mode
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Godot.TileSetAtlasSource.TileAnimationMode is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tile_Animation_Mode_Bind, "TileSetAtlasSource", "get_tile_animation_mode", 4025349959,
         Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address], Result'Address);
      return Godot.TileSetAtlasSource.TileAnimationMode'Enum_Val (Result);
   end Get_Tile_Animation_Mode;

   Set_Tile_Animation_Frames_Count_Bind : Runtime.Method_Cache;

   procedure Set_Tile_Animation_Frames_Count
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Frames_Count : Integer) is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Frames_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frames_Count);
   begin
      Runtime.Call (Set_Tile_Animation_Frames_Count_Bind, "TileSetAtlasSource", "set_tile_animation_frames_count",
         3200960707, Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address,
         Frames_Count_Argument'Address], System.Null_Address);
   end Set_Tile_Animation_Frames_Count;

   Get_Tile_Animation_Frames_Count_Bind : Runtime.Method_Cache;

   function Get_Tile_Animation_Frames_Count
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Integer is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tile_Animation_Frames_Count_Bind, "TileSetAtlasSource", "get_tile_animation_frames_count",
         2485466453, Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Tile_Animation_Frames_Count;

   Set_Tile_Animation_Frame_Duration_Bind : Runtime.Method_Cache;

   procedure Set_Tile_Animation_Frame_Duration
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Frame_Index  : Integer;
      Duration     : Float) is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Frame_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frame_Index);
      Duration_Argument : aliased constant Long_Float := Long_Float (Duration);
   begin
      Runtime.Call (Set_Tile_Animation_Frame_Duration_Bind, "TileSetAtlasSource", "set_tile_animation_frame_duration",
         2843487787, Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address,
         Frame_Index_Argument'Address, Duration_Argument'Address], System.Null_Address);
   end Set_Tile_Animation_Frame_Duration;

   Get_Tile_Animation_Frame_Duration_Bind : Runtime.Method_Cache;

   function Get_Tile_Animation_Frame_Duration
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Frame_Index  : Integer) return Float is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Frame_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frame_Index);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Tile_Animation_Frame_Duration_Bind, "TileSetAtlasSource", "get_tile_animation_frame_duration",
         1802448425, Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address,
         Frame_Index_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Tile_Animation_Frame_Duration;

   Get_Tile_Animation_Total_Duration_Bind : Runtime.Method_Cache;

   function Get_Tile_Animation_Total_Duration
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Float is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Tile_Animation_Total_Duration_Bind, "TileSetAtlasSource", "get_tile_animation_total_duration",
         719993801, Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Tile_Animation_Total_Duration;

   Create_Alternative_Tile_Bind : Runtime.Method_Cache;

   function Create_Alternative_Tile
     (Self                    : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords            : Godot.Vector2i;
      Alternative_Id_Override : Integer := -1) return Integer is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Alternative_Id_Override_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Alternative_Id_Override);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Alternative_Tile_Bind, "TileSetAtlasSource", "create_alternative_tile", 2226298068,
         Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address,
         Alternative_Id_Override_Argument'Address], Result'Address);
      return Integer (Result);
   end Create_Alternative_Tile;

   Remove_Alternative_Tile_Bind : Runtime.Method_Cache;

   procedure Remove_Alternative_Tile
     (Self             : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords     : Godot.Vector2i;
      Alternative_Tile : Integer) is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Alternative_Tile_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Alternative_Tile);
   begin
      Runtime.Call (Remove_Alternative_Tile_Bind, "TileSetAtlasSource", "remove_alternative_tile", 3200960707,
         Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address, Alternative_Tile_Argument'Address],
         System.Null_Address);
   end Remove_Alternative_Tile;

   Set_Alternative_Tile_Id_Bind : Runtime.Method_Cache;

   procedure Set_Alternative_Tile_Id
     (Self             : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords     : Godot.Vector2i;
      Alternative_Tile : Integer;
      New_Id           : Integer) is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Alternative_Tile_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Alternative_Tile);
      New_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (New_Id);
   begin
      Runtime.Call (Set_Alternative_Tile_Id_Bind, "TileSetAtlasSource", "set_alternative_tile_id", 1499785778,
         Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address, Alternative_Tile_Argument'Address,
         New_Id_Argument'Address], System.Null_Address);
   end Set_Alternative_Tile_Id;

   Get_Next_Alternative_Tile_Id_Bind : Runtime.Method_Cache;

   function Get_Next_Alternative_Tile_Id
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Integer is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Next_Alternative_Tile_Id_Bind, "TileSetAtlasSource", "get_next_alternative_tile_id",
         2485466453, Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Next_Alternative_Tile_Id;

   Get_Tile_Data_Bind : Runtime.Method_Cache;

   function Get_Tile_Data
     (Self             : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords     : Godot.Vector2i;
      Alternative_Tile : Integer) return Godot.TileData.TileData'Class is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Alternative_Tile_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Alternative_Tile);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Tile_Data_Bind, "TileSetAtlasSource", "get_tile_data", 3534028207,
         Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address, Alternative_Tile_Argument'Address],
         Result'Address);
      return Godot.TileData.TileData'Class (Runtime.Wrap (Result, Godot.TileData.TileData'Tag, Owned => False));
   end Get_Tile_Data;

   Get_Atlas_Grid_Size_Bind : Runtime.Method_Cache;

   function Get_Atlas_Grid_Size (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Atlas_Grid_Size_Bind, "TileSetAtlasSource", "get_atlas_grid_size", 3690982128,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Atlas_Grid_Size;

   Get_Tile_Texture_Region_Bind : Runtime.Method_Cache;

   function Get_Tile_Texture_Region
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Frame        : Integer := 0) return Godot.Rect2i is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Frame_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frame);
      Result : aliased Godot.Rect2i;
   begin
      Runtime.Call (Get_Tile_Texture_Region_Bind, "TileSetAtlasSource", "get_tile_texture_region", 241857547,
         Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address, Frame_Argument'Address],
         Result'Address);
      return Result;
   end Get_Tile_Texture_Region;

   Get_Runtime_Texture_Bind : Runtime.Method_Cache;

   function Get_Runtime_Texture
     (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Runtime_Texture_Bind, "TileSetAtlasSource", "get_runtime_texture", 3635182373,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Runtime_Texture;

   Get_Runtime_Tile_Texture_Region_Bind : Runtime.Method_Cache;

   function Get_Runtime_Tile_Texture_Region
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Frame        : Integer) return Godot.Rect2i is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Frame_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frame);
      Result : aliased Godot.Rect2i;
   begin
      Runtime.Call (Get_Runtime_Tile_Texture_Region_Bind, "TileSetAtlasSource", "get_runtime_tile_texture_region",
         104874263, Runtime.Not_Null (Godot.Handle (Self)), [Atlas_Coords_Argument'Address, Frame_Argument'Address],
         Result'Address);
      return Result;
   end Get_Runtime_Tile_Texture_Region;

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
         Class := Registry.New_Class (Name, "TileSetAtlasSource", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("TileSetAtlasSource", Godot.TileSetAtlasSource.TileSetAtlasSource'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.TileSetAtlasSource;
