--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.TileData;
with Godot.TileMap;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of TileMap.
package Godot.Virtuals.TileMap is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.TileMap.TileMap with private;
      Callback :
        access function
          (Self   : in out Extended;
           Layer  : Integer;
           Coords : Godot.Vector2i)
          return Boolean;
   procedure Use_Tile_Data_Runtime_Update (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TileMap.TileMap with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Layer     : Integer;
           Coords    : Godot.Vector2i;
           Tile_Data : Godot.TileData.TileData'Class);
   procedure Tile_Data_Runtime_Update (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.TileMap;
