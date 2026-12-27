--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.TileSetSource;
limited with Godot.Texture2D;
limited with Godot.TileData;

package Godot.TileSetAtlasSource is

   --  Exposes a 2D atlas texture as a set of tiles for a TileSet resource.
   --
   --  An atlas is a grid of tiles laid out on a texture. Each tile in the grid must be exposed using
   --  Create_Tile. Those tiles are then indexed using their coordinates in the grid.
   --  Each tile can also have a size in the grid coordinates, making it more or less cells in the atlas.
   --  Alternatives version of a tile can be created using Create_Alternative_Tile, which are then indexed using
   --  an alternative ID. The main tile (the one in the grid), is accessed with an alternative ID equal to 0.
   --  Each tile alternate has a set of properties that is defined by the source's TileSet layers. Those
   --  properties are stored in a TileData object that can be accessed and modified using Get_Tile_Data.
   --  As TileData properties are stored directly in the TileSetAtlasSource resource, their properties might also
   --  be set using TileSetAtlasSource.set("<coords_x>:<coords_y>/<alternative_id>/<tile_data_property>").
   type TileSetAtlasSource is new Godot.TileSetSource.TileSetSource with null record;

   --  Represents cell's horizontal flip flag. Should be used directly with TileMapLayer to flip placed tiles by
   --  altering their alternative IDs.
   --
   --    var alternate_id = $TileMapLayer.get_cell_alternative_tile(Vector2i(2, 2))
   --    if not alternate_id & TileSetAtlasSource.TRANSFORM_FLIP_H:
   --        # If tile is not already flipped, flip it.
   --        $TileMapLayer.set_cell(Vector2i(2, 2), source_id, atlas_coords, alternate_id | TileSetAtlasSource.TRANSFORM
   --  _FLIP_H)
   --
   --  Note: These transformations can be combined to do the equivalent of 0, 90, 180, and 270 degree rotations,
   --  as shown below:
   --
   --    enum TileTransform {
   --        ROTATE_0 = 0,
   --        ROTATE_90 = TileSetAtlasSource.TRANSFORM_TRANSPOSE | TileSetAtlasSource.TRANSFORM_FLIP_H,
   --        ROTATE_180 = TileSetAtlasSource.TRANSFORM_FLIP_H | TileSetAtlasSource.TRANSFORM_FLIP_V,
   --        ROTATE_270 = TileSetAtlasSource.TRANSFORM_TRANSPOSE | TileSetAtlasSource.TRANSFORM_FLIP_V,
   --    }
   TRANSFORM_FLIP_H : constant := 4096;
   --  Represents cell's vertical flip flag. See TRANSFORM_FLIP_H for usage.
   TRANSFORM_FLIP_V : constant := 8192;
   --  Represents cell's transposed flag. See TRANSFORM_FLIP_H for usage.
   TRANSFORM_TRANSPOSE : constant := 16384;

   type TileAnimationMode is
      --  Tile animations start at same time, looking identical.
     (TILE_ANIMATION_MODE_DEFAULT,
      --  Tile animations start at random times, looking varied.
      TILE_ANIMATION_MODE_RANDOM_START_TIMES,
      --  Represents the size of the TileAnimationMode enum.
      TILE_ANIMATION_MODE_MAX);
   for TileAnimationMode use
     (TILE_ANIMATION_MODE_DEFAULT => 0,
      TILE_ANIMATION_MODE_RANDOM_START_TIMES => 1,
      TILE_ANIMATION_MODE_MAX => 2);
   for TileAnimationMode'Size use 64;

   --  A new TileSetAtlasSource, like TileSetAtlasSource.new () in GDScript.
   function Create return TileSetAtlasSource'Class;

   --  The atlas texture.
   procedure Set_Texture
     (Self    : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Texture : Godot.Texture2D.Texture2D'Class);

   --  The atlas texture.
   function Get_Texture (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Godot.Texture2D.Texture2D'Class;

   --  Margins, in pixels, to offset the origin of the grid in the texture.
   procedure Set_Margins (Self : Godot.TileSetAtlasSource.TileSetAtlasSource; Margins : Godot.Vector2i);

   --  Margins, in pixels, to offset the origin of the grid in the texture.
   function Get_Margins (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Godot.Vector2i;

   --  Separation, in pixels, between each tile texture region of the grid.
   procedure Set_Separation (Self : Godot.TileSetAtlasSource.TileSetAtlasSource; Separation : Godot.Vector2i);

   --  Separation, in pixels, between each tile texture region of the grid.
   function Get_Separation (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Godot.Vector2i;

   --  The base tile size in the texture (in pixel). This size must be bigger than or equal to the TileSet's
   --  tile_size value.
   procedure Set_Texture_Region_Size
     (Self                : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Texture_Region_Size : Godot.Vector2i);

   --  The base tile size in the texture (in pixel). This size must be bigger than or equal to the TileSet's
   --  tile_size value.
   function Get_Texture_Region_Size (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Godot.Vector2i;

   --  If true, generates an internal texture with an additional one pixel padding around each tile. Texture
   --  padding avoids a common artifact where lines appear between tiles.
   --  Disabling this setting might lead a small performance improvement, as generating the internal texture
   --  requires both memory and processing time when the TileSetAtlasSource resource is modified.
   procedure Set_Use_Texture_Padding
     (Self                : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Use_Texture_Padding : Boolean);

   --  If true, generates an internal texture with an additional one pixel padding around each tile. Texture
   --  padding avoids a common artifact where lines appear between tiles.
   --  Disabling this setting might lead a small performance improvement, as generating the internal texture
   --  requires both memory and processing time when the TileSetAtlasSource resource is modified.
   function Get_Use_Texture_Padding (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Boolean;

   --  Creates a new tile at coordinates Atlas_Coords with the given Size.
   procedure Create_Tile
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Size         : Godot.Vector2i := Godot.Vector2i'(1, 1));

   --  Remove a tile and its alternative at coordinates Atlas_Coords.
   procedure Remove_Tile (Self : Godot.TileSetAtlasSource.TileSetAtlasSource; Atlas_Coords : Godot.Vector2i);

   --  Move the tile and its alternatives at the Atlas_Coords coordinates to the New_Atlas_Coords coordinates
   --  with the New_Size size. This functions will fail if a tile is already present in the given area.
   --  If New_Atlas_Coords is Vector2i(-1, -1), keeps the tile's coordinates. If New_Size is Vector2i(-1, -1),
   --  keeps the tile's size.
   --  To avoid an error, first check if a move is possible using Has_Room_For_Tile.
   procedure Move_Tile_In_Atlas
     (Self             : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords     : Godot.Vector2i;
      New_Atlas_Coords : Godot.Vector2i := Godot.Vector2i'(-1, -1);
      New_Size         : Godot.Vector2i := Godot.Vector2i'(-1, -1));

   --  Returns the size of the tile (in the grid coordinates system) at coordinates Atlas_Coords.
   function Get_Tile_Size_In_Atlas
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Godot.Vector2i;

   --  Returns whether there is enough room in an atlas to create/modify a tile with the given properties. If
   --  Ignored_Tile is provided, act as is the given tile was not present in the atlas. This may be used when you
   --  want to modify a tile's properties.
   function Has_Room_For_Tile
     (Self                 : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords         : Godot.Vector2i;
      Size                 : Godot.Vector2i;
      Animation_Columns    : Integer;
      Animation_Separation : Godot.Vector2i;
      Frames_Count         : Integer;
      Ignored_Tile         : Godot.Vector2i := Godot.Vector2i'(-1, -1)) return Boolean;

   --  Returns an array of tiles coordinates ID that will be automatically removed when modifying one or several
   --  of those properties: Texture, Margins, Separation or Texture_Region_Size. This can be used to undo changes
   --  that would have caused tiles data loss.
   function Get_Tiles_To_Be_Removed_On_Change
     (Self                : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Texture             : Godot.Texture2D.Texture2D'Class;
      Margins             : Godot.Vector2i;
      Separation          : Godot.Vector2i;
      Texture_Region_Size : Godot.Vector2i) return Godot.PackedVector2Array;

   --  If there is a tile covering the Atlas_Coords coordinates, returns the top-left coordinates of the tile
   --  (thus its coordinate ID). Returns Vector2i(-1, -1) otherwise.
   function Get_Tile_At_Coords
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Godot.Vector2i;

   --  Checks if the source has any tiles that don't fit the texture area (either partially or completely).
   function Has_Tiles_Outside_Texture (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Boolean;

   --  Removes all tiles that don't fit the available texture area. This method iterates over all the source's
   --  tiles, so it's advised to use Has_Tiles_Outside_Texture beforehand.
   procedure Clear_Tiles_Outside_Texture (Self : Godot.TileSetAtlasSource.TileSetAtlasSource);

   --  Sets the number of columns in the animation layout of the tile at coordinates Atlas_Coords. If set to 0,
   --  then the different frames of the animation are laid out as a single horizontal line in the atlas.
   procedure Set_Tile_Animation_Columns
     (Self          : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords  : Godot.Vector2i;
      Frame_Columns : Integer);

   --  Returns how many columns the tile at Atlas_Coords has in its animation layout.
   function Get_Tile_Animation_Columns
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Integer;

   --  Sets the margin (in grid tiles) between each tile in the animation layout of the tile at coordinates
   --  Atlas_Coords has.
   procedure Set_Tile_Animation_Separation
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Separation   : Godot.Vector2i);

   --  Returns the separation (as in the atlas grid) between each frame of an animated tile at coordinates
   --  Atlas_Coords.
   function Get_Tile_Animation_Separation
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Godot.Vector2i;

   --  Sets the animation speed of the tile at coordinates Atlas_Coords has.
   procedure Set_Tile_Animation_Speed
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Speed        : Float);

   --  Returns the animation speed of the tile at coordinates Atlas_Coords.
   function Get_Tile_Animation_Speed
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Float;

   --  Sets the tile animation mode of the tile at Atlas_Coords to Mode. See also Get_Tile_Animation_Mode.
   procedure Set_Tile_Animation_Mode
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Mode         : Godot.TileSetAtlasSource.TileAnimationMode);

   --  Returns the tile animation mode of the tile at Atlas_Coords. See also Set_Tile_Animation_Mode.
   function Get_Tile_Animation_Mode
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Godot.TileSetAtlasSource.TileAnimationMode;

   --  Sets how many animation frames the tile at coordinates Atlas_Coords has.
   procedure Set_Tile_Animation_Frames_Count
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Frames_Count : Integer);

   --  Returns how many animation frames has the tile at coordinates Atlas_Coords.
   function Get_Tile_Animation_Frames_Count
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Integer;

   --  Sets the animation frame Duration of frame Frame_Index for the tile at coordinates Atlas_Coords.
   procedure Set_Tile_Animation_Frame_Duration
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Frame_Index  : Integer;
      Duration     : Float);

   --  Returns the animation frame duration of frame Frame_Index for the tile at coordinates Atlas_Coords.
   function Get_Tile_Animation_Frame_Duration
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Frame_Index  : Integer) return Float;

   --  Returns the sum of the sum of the frame durations of the tile at coordinates Atlas_Coords. This value
   --  needs to be divided by the animation speed to get the actual animation loop duration.
   function Get_Tile_Animation_Total_Duration
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Float;

   --  Creates an alternative tile for the tile at coordinates Atlas_Coords. If Alternative_Id_Override is -1,
   --  give it an automatically generated unique ID, or assigns it the given ID otherwise.
   --  Returns the new alternative identifier, or -1 if the alternative could not be created with a provided
   --  Alternative_Id_Override.
   function Create_Alternative_Tile
     (Self                    : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords            : Godot.Vector2i;
      Alternative_Id_Override : Integer := -1) return Integer;

   --  Remove a tile's alternative with alternative ID Alternative_Tile.
   --  Calling this function with Alternative_Tile equals to 0 will fail, as the base tile alternative cannot be
   --  removed.
   procedure Remove_Alternative_Tile
     (Self             : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords     : Godot.Vector2i;
      Alternative_Tile : Integer);

   --  Change a tile's alternative ID from Alternative_Tile to New_Id.
   --  Calling this function with New_Id of 0 will fail, as the base tile alternative cannot be moved.
   procedure Set_Alternative_Tile_Id
     (Self             : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords     : Godot.Vector2i;
      Alternative_Tile : Integer;
      New_Id           : Integer);

   --  Returns the alternative ID a following call to Create_Alternative_Tile would return.
   function Get_Next_Alternative_Tile_Id
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i) return Integer;

   --  Returns the TileData object for the given atlas coordinates and alternative ID.
   function Get_Tile_Data
     (Self             : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords     : Godot.Vector2i;
      Alternative_Tile : Integer) return Godot.TileData.TileData'Class;

   --  Returns the atlas grid size, which depends on how many tiles can fit in the texture. It thus depends on
   --  the texture's size, the atlas margins, and the tiles' texture_region_size.
   function Get_Atlas_Grid_Size (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Godot.Vector2i;

   --  Returns a tile's texture region in the atlas texture. For animated tiles, a Frame argument might be
   --  provided for the different frames of the animation.
   function Get_Tile_Texture_Region
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Frame        : Integer := 0) return Godot.Rect2i;

   --  If use_texture_padding is false, returns texture. Otherwise, returns an internal ImageTexture created that
   --  includes the padding.
   function Get_Runtime_Texture
     (Self : Godot.TileSetAtlasSource.TileSetAtlasSource) return Godot.Texture2D.Texture2D'Class;

   --  Returns the region of the tile at coordinates Atlas_Coords for the given Frame inside the texture returned
   --  by Get_Runtime_Texture.
   --  Note: If use_texture_padding is false, returns the same as Get_Tile_Texture_Region.
   function Get_Runtime_Tile_Texture_Region
     (Self         : Godot.TileSetAtlasSource.TileSetAtlasSource;
      Atlas_Coords : Godot.Vector2i;
      Frame        : Integer) return Godot.Rect2i;

   --  Make Extended, an Ada type derived from TileSetAtlasSource, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TileSetAtlasSource.TileSetAtlasSource with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
      --  Override this method to customize the newly duplicated resource created from
      --  PackedScene.Instantiate, if the original's resource_local_to_scene is set to true. (Godot's
      --  _setup_local_to_scene; in full: Godot.Resource.Extension)
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to return a custom RID when Get_Rid is called. (Godot's _get_rid; in full:
      --  Godot.Resource.Extension)
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  For resources that store state in non-exported properties, such as via Object.Validate_Property or
      --  Object.Get_Property_List, this method must be implemented to clear them. (Godot's _reset_state; in
      --  full: Godot.Resource.Extension)
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to execute additional logic after Set_Path_Cache is called on this object.
      --  (Godot's _set_path_cache; in full: Godot.Resource.Extension)
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "TileSetAtlasSource", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.TileSetAtlasSource;
