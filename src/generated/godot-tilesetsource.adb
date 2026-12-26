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

package body Godot.TileSetSource is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TileSetSource.TileSetSource do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Get_Tiles_Count_Bind : Runtime.Method_Cache;

   function Get_Tiles_Count (Self : Godot.TileSetSource.TileSetSource) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tiles_Count_Bind, "TileSetSource", "get_tiles_count", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Tiles_Count;

   Get_Tile_Id_Bind : Runtime.Method_Cache;

   function Get_Tile_Id (Self : Godot.TileSetSource.TileSetSource; Index : Integer) return Godot.Vector2i is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Tile_Id_Bind, "TileSetSource", "get_tile_id", 880721226, Godot.Handle (Self),
         [Index_Argument'Address], Result'Address);
      return Result;
   end Get_Tile_Id;

   Has_Tile_Bind : Runtime.Method_Cache;

   function Has_Tile (Self : Godot.TileSetSource.TileSetSource; Atlas_Coords : Godot.Vector2i) return Boolean is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Tile_Bind, "TileSetSource", "has_tile", 3900751641, Godot.Handle (Self),
         [Atlas_Coords_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Tile;

   Get_Alternative_Tiles_Count_Bind : Runtime.Method_Cache;

   function Get_Alternative_Tiles_Count
     (Self         : Godot.TileSetSource.TileSetSource;
      Atlas_Coords : Godot.Vector2i) return Integer is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Alternative_Tiles_Count_Bind, "TileSetSource", "get_alternative_tiles_count", 2485466453,
         Godot.Handle (Self), [Atlas_Coords_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Alternative_Tiles_Count;

   Get_Alternative_Tile_Id_Bind : Runtime.Method_Cache;

   function Get_Alternative_Tile_Id
     (Self         : Godot.TileSetSource.TileSetSource;
      Atlas_Coords : Godot.Vector2i;
      Index        : Integer) return Integer is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Alternative_Tile_Id_Bind, "TileSetSource", "get_alternative_tile_id", 89881719,
         Godot.Handle (Self), [Atlas_Coords_Argument'Address, Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Alternative_Tile_Id;

   Has_Alternative_Tile_Bind : Runtime.Method_Cache;

   function Has_Alternative_Tile
     (Self             : Godot.TileSetSource.TileSetSource;
      Atlas_Coords     : Godot.Vector2i;
      Alternative_Tile : Integer) return Boolean is
      Atlas_Coords_Argument : aliased constant Godot.Vector2i := Atlas_Coords;
      Alternative_Tile_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Alternative_Tile);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Alternative_Tile_Bind, "TileSetSource", "has_alternative_tile", 1073731340,
         Godot.Handle (Self), [Atlas_Coords_Argument'Address, Alternative_Tile_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Alternative_Tile;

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
         Class := Registry.New_Class (Name, "TileSetSource", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("TileSetSource", Godot.TileSetSource.TileSetSource'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.TileSetSource;
