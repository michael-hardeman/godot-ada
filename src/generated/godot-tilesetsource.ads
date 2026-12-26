--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;

package Godot.TileSetSource is

   type TileSetSource is new Godot.Resource.Resource with null record;

   function Get_Tiles_Count (Self : Godot.TileSetSource.TileSetSource) return Integer;

   function Get_Tile_Id (Self : Godot.TileSetSource.TileSetSource; Index : Integer) return Godot.Vector2i;

   function Has_Tile (Self : Godot.TileSetSource.TileSetSource; Atlas_Coords : Godot.Vector2i) return Boolean;

   function Get_Alternative_Tiles_Count
     (Self         : Godot.TileSetSource.TileSetSource;
      Atlas_Coords : Godot.Vector2i) return Integer;

   function Get_Alternative_Tile_Id
     (Self         : Godot.TileSetSource.TileSetSource;
      Atlas_Coords : Godot.Vector2i;
      Index        : Integer) return Integer;

   function Has_Alternative_Tile
     (Self             : Godot.TileSetSource.TileSetSource;
      Atlas_Coords     : Godot.Vector2i;
      Alternative_Tile : Integer) return Boolean;

   --  Make Extended, an Ada type derived from TileSetSource, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TileSetSource.TileSetSource with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.TileSetSource;
