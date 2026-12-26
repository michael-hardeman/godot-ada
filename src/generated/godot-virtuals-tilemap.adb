--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.TileMap is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Use_Tile_Data_Runtime_Update (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Layer_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Coords_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Integer (Layer_Value), Coords_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Use_Tile_Data_Runtime_Update;

   procedure Tile_Data_Runtime_Update (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Layer_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Coords_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
      Tile_Data_Value : System.Address with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Integer (Layer_Value), Coords_Value,
        Godot.TileData.TileData'Class (Runtime.Wrap (Tile_Data_Value, Godot.TileData.TileData'Tag, Counted => False,
        Owned => False)));
   end Tile_Data_Runtime_Update;

end Godot.Virtuals.TileMap;
