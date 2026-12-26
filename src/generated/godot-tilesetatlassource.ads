--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.TileSetSource;
limited with Godot.Texture2D;
limited with Godot.TileData;

package Godot.TileSetAtlasSource is

   type TileSetAtlasSource is new Godot.TileSetSource.TileSetSource with null record;

   TRANSFORM_FLIP_H : constant := 4096;
   TRANSFORM_FLIP_V : constant := 8192;
   TRANSFORM_TRANSPOSE : constant := 16384;

   type TileAnimationMode is
     (TILE_ANIMATION_MODE_DEFAULT,
      TILE_ANIMATION_MODE_RANDOM_START_TIMES,
      TILE_ANIMATION_MODE_MAX);
   for TileAnimationMode use
     (TILE_ANIMATION_MODE_DEFAULT => 0,
      TILE_ANIMATION_MODE_RANDOM_START_TIMES => 1,
      TILE_ANIMATION_MODE_MAX => 2);
   for TileAnimationMode'Size use 64;

   --  A new TileSetAtlasSource, like TileSetAtlasSource.new () in GDScript.
   function Create return TileSetAtlasSource'Class;

   procedure Set_Texture
     (Self    : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Texture (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Margins (Self : Godot.TileSetAtlasSource.TileSetAtlasSource; Margins : Godot.Vector2i);

   function Get_Margins (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Godot.Vector2i;

   procedure Set_Separation (Self : Godot.TileSetAtlasSource.TileSetAtlasSource; Separation : Godot.Vector2i);

   function Get_Separation (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Godot.Vector2i;

   procedure Set_Texture_Region_Size
     (Self                : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Texture_Region_Size : Godot.Vector2i);

   function Get_Texture_Region_Size (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Godot.Vector2i;

   procedure Set_Use_Texture_Padding
     (Self                : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Use_Texture_Padding : Boolean);

   function Get_Use_Texture_Padding (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Boolean;

   procedure Create_Tile
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Size         : Godot.Vector2i := Godot.Vector2i'(1, 1));

   procedure Remove_Tile (Self : Godot.TileSetAtlasSource.TileSetAtlasSource; Atlas_Coords : Godot.Vector2i);

   procedure Move_Tile_In_Atlas
     (Self             : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords     : Godot.Vector2i;
      New_Atlas_Coords : Godot.Vector2i := Godot.Vector2i'(-1, -1);
      New_Size         : Godot.Vector2i := Godot.Vector2i'(-1, -1));

   function Get_Tile_Size_In_Atlas
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Godot.Vector2i;

   function Has_Room_For_Tile
     (Self                 : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords         : Godot.Vector2i;
      Size                 : Godot.Vector2i;
      Animation_Columns    : Integer;
      Animation_Separation : Godot.Vector2i;
      Frames_Count         : Integer;
      Ignored_Tile         : Godot.Vector2i := Godot.Vector2i'(-1, -1)) return Boolean;

   function Get_Tiles_To_Be_Removed_On_Change
     (Self                : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Texture             : Godot.Texture2D.Texture2D'Class;
      Margins             : Godot.Vector2i;
      Separation          : Godot.Vector2i;
      Texture_Region_Size : Godot.Vector2i) return Godot.PackedVector2Array;

   function Get_Tile_At_Coords
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Godot.Vector2i;

   function Has_Tiles_Outside_Texture (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Boolean;

   procedure Clear_Tiles_Outside_Texture (Self : Godot.TileSetAtlasSource.TileSetAtlasSource);

   procedure Set_Tile_Animation_Columns
     (Self          : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords  : Godot.Vector2i;
      Frame_Columns : Integer);

   function Get_Tile_Animation_Columns
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Integer;

   procedure Set_Tile_Animation_Separation
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Separation   : Godot.Vector2i);

   function Get_Tile_Animation_Separation
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Godot.Vector2i;

   procedure Set_Tile_Animation_Speed
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Speed        : Float);

   function Get_Tile_Animation_Speed
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Float;

   procedure Set_Tile_Animation_Mode
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Mode         : Godot.TileSetAtlasSource.TileAnimationMode);

   function Get_Tile_Animation_Mode
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Godot.TileSetAtlasSource.TileAnimationMode;

   procedure Set_Tile_Animation_Frames_Count
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Frames_Count : Integer);

   function Get_Tile_Animation_Frames_Count
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Integer;

   procedure Set_Tile_Animation_Frame_Duration
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Frame_Index  : Integer;
      Duration     : Float);

   function Get_Tile_Animation_Frame_Duration
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Frame_Index  : Integer) return Float;

   function Get_Tile_Animation_Total_Duration
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Float;

   function Create_Alternative_Tile
     (Self                    : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords            : Godot.Vector2i;
      Alternative_Id_Override : Integer := -1) return Integer;

   procedure Remove_Alternative_Tile
     (Self             : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords     : Godot.Vector2i;
      Alternative_Tile : Integer);

   procedure Set_Alternative_Tile_Id
     (Self             : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords     : Godot.Vector2i;
      Alternative_Tile : Integer;
      New_Id           : Integer);

   function Get_Next_Alternative_Tile_Id
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Integer;

   function Get_Tile_Data
     (Self             : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords     : Godot.Vector2i;
      Alternative_Tile : Integer) return Godot.TileData.TileData'Class;

   function Get_Atlas_Grid_Size (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Godot.Vector2i;

   function Get_Tile_Texture_Region
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Frame        : Integer := 0) return Godot.Rect2i;

   function Get_Runtime_Texture
     (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Godot.Texture2D.Texture2D'Class;

   function Get_Runtime_Tile_Texture_Region
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Frame        : Integer) return Godot.Rect2i;

   --  Make Extended, an Ada type derived from TileSetAtlasSource, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TileSetAtlasSource.TileSetAtlasSource with private;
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

end Godot.TileSetAtlasSource;
