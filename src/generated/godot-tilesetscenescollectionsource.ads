--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.TileSetSource;
limited with Godot.PackedScene;

package Godot.TileSetScenesCollectionSource is

   type TileSetScenesCollectionSource is new Godot.TileSetSource.TileSetSource with null record;

   --  A new TileSetScenesCollectionSource, like TileSetScenesCollectionSource.new () in GDScript.
   function Create return TileSetScenesCollectionSource'Class;

   function Get_Scene_Tiles_Count
     (Self : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource) return Integer;

   function Get_Scene_Tile_Id
     (Self  : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Index : Integer) return Integer;

   function Has_Scene_Tile_Id
     (Self : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Id   : Integer) return Boolean;

   function Create_Scene_Tile
     (Self         : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Packed_Scene : Godot.PackedScene.PackedScene'Class;
      Id_Override  : Integer := -1) return Integer;

   procedure Set_Scene_Tile_Id
     (Self   : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Id     : Integer;
      New_Id : Integer);

   procedure Set_Scene_Tile_Scene
     (Self         : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Id           : Integer;
      Packed_Scene : Godot.PackedScene.PackedScene'Class);

   function Get_Scene_Tile_Scene
     (Self : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Id   : Integer) return Godot.PackedScene.PackedScene'Class;

   procedure Set_Scene_Tile_Display_Placeholder
     (Self                : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Id                  : Integer;
      Display_Placeholder : Boolean);

   function Get_Scene_Tile_Display_Placeholder
     (Self : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Id   : Integer) return Boolean;

   procedure Remove_Scene_Tile
     (Self : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource;
      Id   : Integer);

   function Get_Next_Scene_Tile_Id
     (Self : Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource) return Integer;

   --  Make Extended, an Ada type derived from TileSetScenesCollectionSource, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TileSetScenesCollectionSource.TileSetScenesCollectionSource with private;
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

end Godot.TileSetScenesCollectionSource;
