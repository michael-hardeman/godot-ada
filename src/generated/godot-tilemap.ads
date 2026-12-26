--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node2D;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.TileData;
limited with Godot.TileMapPattern;
limited with Godot.TileSet;

package Godot.TileMap is

   type TileMap is new Godot.Node2D.Node2D with null record;

   type VisibilityMode is
     (VISIBILITY_MODE_DEFAULT,
      VISIBILITY_MODE_FORCE_SHOW,
      VISIBILITY_MODE_FORCE_HIDE);
   for VisibilityMode use
     (VISIBILITY_MODE_DEFAULT => 0,
      VISIBILITY_MODE_FORCE_SHOW => 1,
      VISIBILITY_MODE_FORCE_HIDE => 2);
   for VisibilityMode'Size use 64;

   --  A new TileMap, like TileMap.new () in GDScript.
   function Create return TileMap'Class;

   procedure Set_Navigation_Map
     (Self  : Godot.TileMap.TileMap;
      Layer : Integer;
      Map   : Godot.RID);

   function Get_Navigation_Map (Self : Godot.TileMap.TileMap; Layer : Integer) return Godot.RID;

   procedure Force_Update (Self : Godot.TileMap.TileMap; Layer : Integer := -1);

   procedure Set_Tileset (Self : Godot.TileMap.TileMap; Tileset_Value : Godot.TileSet.TileSet'Class);

   function Get_Tileset (Self : Godot.TileMap.TileMap) return Godot.TileSet.TileSet'Class;

   procedure Set_Rendering_Quadrant_Size (Self : Godot.TileMap.TileMap; Size : Integer);

   function Get_Rendering_Quadrant_Size (Self : Godot.TileMap.TileMap) return Integer;

   function Get_Layers_Count (Self : Godot.TileMap.TileMap) return Integer;

   procedure Add_Layer (Self : Godot.TileMap.TileMap; To_Position : Integer);

   procedure Move_Layer
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      To_Position : Integer);

   procedure Remove_Layer (Self : Godot.TileMap.TileMap; Layer : Integer);

   procedure Set_Layer_Name
     (Self  : Godot.TileMap.TileMap;
      Layer : Integer;
      Name  : Godot.GString);

   function Get_Layer_Name (Self : Godot.TileMap.TileMap; Layer : Integer) return Godot.GString;

   procedure Set_Layer_Enabled
     (Self    : Godot.TileMap.TileMap;
      Layer   : Integer;
      Enabled : Boolean);

   function Is_Layer_Enabled (Self : Godot.TileMap.TileMap; Layer : Integer) return Boolean;

   procedure Set_Layer_Modulate
     (Self     : Godot.TileMap.TileMap;
      Layer    : Integer;
      Modulate : Godot.Color);

   function Get_Layer_Modulate (Self : Godot.TileMap.TileMap; Layer : Integer) return Godot.Color;

   procedure Set_Layer_Y_Sort_Enabled
     (Self           : Godot.TileMap.TileMap;
      Layer          : Integer;
      Y_Sort_Enabled : Boolean);

   function Is_Layer_Y_Sort_Enabled (Self : Godot.TileMap.TileMap; Layer : Integer) return Boolean;

   procedure Set_Layer_Y_Sort_Origin
     (Self          : Godot.TileMap.TileMap;
      Layer         : Integer;
      Y_Sort_Origin : Integer);

   function Get_Layer_Y_Sort_Origin (Self : Godot.TileMap.TileMap; Layer : Integer) return Integer;

   procedure Set_Layer_Z_Index
     (Self    : Godot.TileMap.TileMap;
      Layer   : Integer;
      Z_Index : Integer);

   function Get_Layer_Z_Index (Self : Godot.TileMap.TileMap; Layer : Integer) return Integer;

   procedure Set_Layer_Navigation_Enabled
     (Self    : Godot.TileMap.TileMap;
      Layer   : Integer;
      Enabled : Boolean);

   function Is_Layer_Navigation_Enabled (Self : Godot.TileMap.TileMap; Layer : Integer) return Boolean;

   procedure Set_Layer_Navigation_Map
     (Self  : Godot.TileMap.TileMap;
      Layer : Integer;
      Map   : Godot.RID);

   function Get_Layer_Navigation_Map (Self : Godot.TileMap.TileMap; Layer : Integer) return Godot.RID;

   procedure Set_Collision_Animatable (Self : Godot.TileMap.TileMap; Enabled : Boolean);

   function Is_Collision_Animatable (Self : Godot.TileMap.TileMap) return Boolean;

   procedure Set_Collision_Visibility_Mode
     (Self                      : Godot.TileMap.TileMap;
      Collision_Visibility_Mode : Godot.TileMap.VisibilityMode);

   function Get_Collision_Visibility_Mode (Self : Godot.TileMap.TileMap) return Godot.TileMap.VisibilityMode;

   procedure Set_Navigation_Visibility_Mode
     (Self                       : Godot.TileMap.TileMap;
      Navigation_Visibility_Mode : Godot.TileMap.VisibilityMode);

   function Get_Navigation_Visibility_Mode (Self : Godot.TileMap.TileMap) return Godot.TileMap.VisibilityMode;

   procedure Set_Cell
     (Self             : Godot.TileMap.TileMap;
      Layer            : Integer;
      Coords           : Godot.Vector2i;
      Source_Id        : Integer := -1;
      Atlas_Coords     : Godot.Vector2i := Godot.Vector2i'(-1, -1);
      Alternative_Tile : Integer := 0);

   procedure Erase_Cell
     (Self   : Godot.TileMap.TileMap;
      Layer  : Integer;
      Coords : Godot.Vector2i);

   function Get_Cell_Source_Id
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      Coords      : Godot.Vector2i;
      Use_Proxies : Boolean := False) return Integer;

   function Get_Cell_Atlas_Coords
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      Coords      : Godot.Vector2i;
      Use_Proxies : Boolean := False) return Godot.Vector2i;

   function Get_Cell_Alternative_Tile
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      Coords      : Godot.Vector2i;
      Use_Proxies : Boolean := False) return Integer;

   function Get_Cell_Tile_Data
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      Coords      : Godot.Vector2i;
      Use_Proxies : Boolean := False) return Godot.TileData.TileData'Class;

   function Is_Cell_Flipped_H
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      Coords      : Godot.Vector2i;
      Use_Proxies : Boolean := False) return Boolean;

   function Is_Cell_Flipped_V
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      Coords      : Godot.Vector2i;
      Use_Proxies : Boolean := False) return Boolean;

   function Is_Cell_Transposed
     (Self        : Godot.TileMap.TileMap;
      Layer       : Integer;
      Coords      : Godot.Vector2i;
      Use_Proxies : Boolean := False) return Boolean;

   function Get_Coords_For_Body_Rid (Self : Godot.TileMap.TileMap; Body_Value : Godot.RID) return Godot.Vector2i;

   function Get_Layer_For_Body_Rid (Self : Godot.TileMap.TileMap; Body_Value : Godot.RID) return Integer;

   --  Godot types: Coords_Array is Array[Vector2i].
   function Get_Pattern
     (Self         : Godot.TileMap.TileMap;
      Layer        : Integer;
      Coords_Array : Godot.GArray) return Godot.TileMapPattern.TileMapPattern'Class;

   function Map_Pattern
     (Self                : Godot.TileMap.TileMap;
      Position_In_Tilemap : Godot.Vector2i;
      Coords_In_Pattern   : Godot.Vector2i;
      Pattern             : Godot.TileMapPattern.TileMapPattern'Class) return Godot.Vector2i;

   procedure Set_Pattern
     (Self     : Godot.TileMap.TileMap;
      Layer    : Integer;
      Position : Godot.Vector2i;
      Pattern  : Godot.TileMapPattern.TileMapPattern'Class);

   --  Godot types: Cells is Array[Vector2i].
   procedure Set_Cells_Terrain_Connect
     (Self                  : Godot.TileMap.TileMap;
      Layer                 : Integer;
      Cells                 : Godot.GArray;
      Terrain_Set           : Integer;
      Terrain               : Integer;
      Ignore_Empty_Terrains : Boolean := True);

   --  Godot types: Path is Array[Vector2i].
   procedure Set_Cells_Terrain_Path
     (Self                  : Godot.TileMap.TileMap;
      Layer                 : Integer;
      Path                  : Godot.GArray;
      Terrain_Set           : Integer;
      Terrain               : Integer;
      Ignore_Empty_Terrains : Boolean := True);

   procedure Fix_Invalid_Tiles (Self : Godot.TileMap.TileMap);

   procedure Clear_Layer (Self : Godot.TileMap.TileMap; Layer : Integer);

   procedure Clear (Self : Godot.TileMap.TileMap);

   procedure Update_Internals (Self : Godot.TileMap.TileMap);

   procedure Notify_Runtime_Tile_Data_Update (Self : Godot.TileMap.TileMap; Layer : Integer := -1);

   --  Godot types: the result is Array[Vector2i].
   function Get_Surrounding_Cells (Self : Godot.TileMap.TileMap; Coords : Godot.Vector2i) return Godot.GArray;

   --  Godot types: the result is Array[Vector2i].
   function Get_Used_Cells (Self : Godot.TileMap.TileMap; Layer : Integer) return Godot.GArray;

   --  Godot types: the result is Array[Vector2i].
   function Get_Used_Cells_By_Id
     (Self             : Godot.TileMap.TileMap;
      Layer            : Integer;
      Source_Id        : Integer := -1;
      Atlas_Coords     : Godot.Vector2i := Godot.Vector2i'(-1, -1);
      Alternative_Tile : Integer := -1) return Godot.GArray;

   function Get_Used_Rect (Self : Godot.TileMap.TileMap) return Godot.Rect2i;

   function Map_To_Local (Self : Godot.TileMap.TileMap; Map_Position : Godot.Vector2i) return Godot.Vector2;

   function Local_To_Map (Self : Godot.TileMap.TileMap; Local_Position : Godot.Vector2) return Godot.Vector2i;

   function Get_Neighbor_Cell
     (Self     : Godot.TileMap.TileMap;
      Coords   : Godot.Vector2i;
      Neighbor : Godot.TileSet.CellNeighbor) return Godot.Vector2i;

   --  Make Extended, an Ada type derived from TileMap, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TileMap.TileMap with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Use_Tile_Data_Runtime_Update :
        access function
          (Self   : in out Extended;
           Layer  : Integer;
           Coords : Godot.Vector2i)
          return Boolean := null;
      Tile_Data_Runtime_Update :
        access procedure
          (Self      : in out Extended;
           Layer     : Integer;
           Coords    : Godot.Vector2i;
           Tile_Data : Godot.TileData.TileData'Class) := null;
      Draw :
        access procedure
          (Self : in out Extended) := null;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "TileMap", Runs_In_Editor, Notification);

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
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.TileMap;
