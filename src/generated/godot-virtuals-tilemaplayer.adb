--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.TileMapLayer is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Use_Tile_Data_Runtime_Update (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Coords_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Coords_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Use_Tile_Data_Runtime_Update;

   procedure Tile_Data_Runtime_Update (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Coords_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 1);
      Tile_Data_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Coords_Value, Godot.TileData.TileData'Class (Runtime.Wrap (Tile_Data_Value,
        Godot.TileData.TileData'Tag, Counted => False, Owned => False)));
   end Tile_Data_Runtime_Update;

   procedure Update_Cells (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Forced_Cleanup_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.GArray_At (Registry.Argument (Arguments, 1)), Forced_Cleanup_Value /= 0);
   end Update_Cells;

end Godot.Virtuals.TileMapLayer;
