--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.TileData;
with Godot.TileMapLayer;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of TileMapLayer.
package Godot.Virtuals.TileMapLayer is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.TileMapLayer.TileMapLayer with private;
      Callback :
        access function
          (Self   : in out Extended;
           Coords : Godot.Vector2i)
          return Boolean;
   procedure Use_Tile_Data_Runtime_Update (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TileMapLayer.TileMapLayer with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Coords    : Godot.Vector2i;
           Tile_Data : Godot.TileData.TileData'Class);
   procedure Tile_Data_Runtime_Update (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TileMapLayer.TileMapLayer with private;
      Callback :
        access procedure
          (Self           : in out Extended;
           Coords         : Godot.GArray;
           Forced_Cleanup : Boolean);
   procedure Update_Cells (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.TileMapLayer;
