--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PackedScene;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.TileSetScenesCollectionSource is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return TileSetScenesCollectionSource'Class is
   begin
      return TileSetScenesCollectionSource'Class (Runtime.Construct_Object ("TileSetScenesCollectionSource",
        TileSetScenesCollectionSource'Tag));
   end Create;

   Get_Scene_Tiles_Count_Bind : Runtime.Method_Cache;

   function Get_Scene_Tiles_Count
     (Self : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Scene_Tiles_Count_Bind, "TileSetScenesCollectionSource", "get_scene_tiles_count", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Scene_Tiles_Count;

   Get_Scene_Tile_Id_Bind : Runtime.Method_Cache;

   function Get_Scene_Tile_Id
     (Self  : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Scene_Tile_Id_Bind, "TileSetScenesCollectionSource", "get_scene_tile_id", 3744713108,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Scene_Tile_Id;

   Has_Scene_Tile_Id_Bind : Runtime.Method_Cache;

   function Has_Scene_Tile_Id
     (Self : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Id   : Integer) return Boolean is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Scene_Tile_Id_Bind, "TileSetScenesCollectionSource", "has_scene_tile_id", 3067735520,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Scene_Tile_Id;

   Create_Scene_Tile_Bind : Runtime.Method_Cache;

   function Create_Scene_Tile
     (Self         : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Packed_Scene : Godot.PackedScene.PackedScene'Class;
      Id_Override  : Integer := -1) return Integer is
      Packed_Scene_Argument : aliased constant System.Address := Godot.Handle (Packed_Scene);
      Id_Override_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id_Override);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Scene_Tile_Bind, "TileSetScenesCollectionSource", "create_scene_tile", 1117465415,
         Runtime.Not_Null (Godot.Handle (Self)), [Packed_Scene_Argument'Address, Id_Override_Argument'Address],
         Result'Address);
      return Integer (Result);
   end Create_Scene_Tile;

   Set_Scene_Tile_Id_Bind : Runtime.Method_Cache;

   procedure Set_Scene_Tile_Id
     (Self   : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Id     : Integer;
      New_Id : Integer) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      New_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (New_Id);
   begin
      Runtime.Call (Set_Scene_Tile_Id_Bind, "TileSetScenesCollectionSource", "set_scene_tile_id", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, New_Id_Argument'Address], System.Null_Address);
   end Set_Scene_Tile_Id;

   Set_Scene_Tile_Scene_Bind : Runtime.Method_Cache;

   procedure Set_Scene_Tile_Scene
     (Self         : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Id           : Integer;
      Packed_Scene : Godot.PackedScene.PackedScene'Class) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Packed_Scene_Argument : aliased constant System.Address := Godot.Handle (Packed_Scene);
   begin
      Runtime.Call (Set_Scene_Tile_Scene_Bind, "TileSetScenesCollectionSource", "set_scene_tile_scene", 3435852839,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Packed_Scene_Argument'Address],
         System.Null_Address);
   end Set_Scene_Tile_Scene;

   Get_Scene_Tile_Scene_Bind : Runtime.Method_Cache;

   function Get_Scene_Tile_Scene
     (Self : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Id   : Integer) return Godot.PackedScene.PackedScene'Class is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Scene_Tile_Scene_Bind, "TileSetScenesCollectionSource", "get_scene_tile_scene", 511017218,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Godot.PackedScene.PackedScene'Class (Runtime.Wrap (Result, Godot.PackedScene.PackedScene'Tag,
         Owned => True));
   end Get_Scene_Tile_Scene;

   Set_Scene_Tile_Display_Placeholder_Bind : Runtime.Method_Cache;

   procedure Set_Scene_Tile_Display_Placeholder
     (Self                : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Id                  : Integer;
      Display_Placeholder : Boolean) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Display_Placeholder_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Display_Placeholder);
   begin
      Runtime.Call (Set_Scene_Tile_Display_Placeholder_Bind, "TileSetScenesCollectionSource",
         "set_scene_tile_display_placeholder", 300928843, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Display_Placeholder_Argument'Address], System.Null_Address);
   end Set_Scene_Tile_Display_Placeholder;

   Get_Scene_Tile_Display_Placeholder_Bind : Runtime.Method_Cache;

   function Get_Scene_Tile_Display_Placeholder
     (Self : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Id   : Integer) return Boolean is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Scene_Tile_Display_Placeholder_Bind, "TileSetScenesCollectionSource",
         "get_scene_tile_display_placeholder", 1116898809, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Scene_Tile_Display_Placeholder;

   Remove_Scene_Tile_Bind : Runtime.Method_Cache;

   procedure Remove_Scene_Tile
     (Self : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Id   : Integer) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Remove_Scene_Tile_Bind, "TileSetScenesCollectionSource", "remove_scene_tile", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], System.Null_Address);
   end Remove_Scene_Tile;

   Get_Next_Scene_Tile_Id_Bind : Runtime.Method_Cache;

   function Get_Next_Scene_Tile_Id
     (Self : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Next_Scene_Tile_Id_Bind, "TileSetScenesCollectionSource", "get_next_scene_tile_id",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Next_Scene_Tile_Id;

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
      Runtime.Register_Class ("TileSetScenesCollectionSource",
        Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.TileSetScenesCollectionSource;
