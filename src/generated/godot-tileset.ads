--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Resource;
with Godot.Signals;
with Interfaces;
limited with Godot.PhysicsMaterial;
limited with Godot.TileMapPattern;
limited with Godot.TileSetSource;

package Godot.TileSet is

   type TileSet is new Godot.Resource.Resource with null record;

   type TileShape is
     (TILE_SHAPE_SQUARE,
      TILE_SHAPE_ISOMETRIC,
      TILE_SHAPE_HALF_OFFSET_SQUARE,
      TILE_SHAPE_HEXAGON);
   for TileShape use
     (TILE_SHAPE_SQUARE => 0,
      TILE_SHAPE_ISOMETRIC => 1,
      TILE_SHAPE_HALF_OFFSET_SQUARE => 2,
      TILE_SHAPE_HEXAGON => 3);
   for TileShape'Size use 64;

   type TileLayout is
     (TILE_LAYOUT_STACKED,
      TILE_LAYOUT_STACKED_OFFSET,
      TILE_LAYOUT_STAIRS_RIGHT,
      TILE_LAYOUT_STAIRS_DOWN,
      TILE_LAYOUT_DIAMOND_RIGHT,
      TILE_LAYOUT_DIAMOND_DOWN);
   for TileLayout use
     (TILE_LAYOUT_STACKED => 0,
      TILE_LAYOUT_STACKED_OFFSET => 1,
      TILE_LAYOUT_STAIRS_RIGHT => 2,
      TILE_LAYOUT_STAIRS_DOWN => 3,
      TILE_LAYOUT_DIAMOND_RIGHT => 4,
      TILE_LAYOUT_DIAMOND_DOWN => 5);
   for TileLayout'Size use 64;

   type TileOffsetAxis is
     (TILE_OFFSET_AXIS_HORIZONTAL,
      TILE_OFFSET_AXIS_VERTICAL);
   for TileOffsetAxis use
     (TILE_OFFSET_AXIS_HORIZONTAL => 0,
      TILE_OFFSET_AXIS_VERTICAL => 1);
   for TileOffsetAxis'Size use 64;

   type CellNeighbor is
     (CELL_NEIGHBOR_RIGHT_SIDE,
      CELL_NEIGHBOR_RIGHT_CORNER,
      CELL_NEIGHBOR_BOTTOM_RIGHT_SIDE,
      CELL_NEIGHBOR_BOTTOM_RIGHT_CORNER,
      CELL_NEIGHBOR_BOTTOM_SIDE,
      CELL_NEIGHBOR_BOTTOM_CORNER,
      CELL_NEIGHBOR_BOTTOM_LEFT_SIDE,
      CELL_NEIGHBOR_BOTTOM_LEFT_CORNER,
      CELL_NEIGHBOR_LEFT_SIDE,
      CELL_NEIGHBOR_LEFT_CORNER,
      CELL_NEIGHBOR_TOP_LEFT_SIDE,
      CELL_NEIGHBOR_TOP_LEFT_CORNER,
      CELL_NEIGHBOR_TOP_SIDE,
      CELL_NEIGHBOR_TOP_CORNER,
      CELL_NEIGHBOR_TOP_RIGHT_SIDE,
      CELL_NEIGHBOR_TOP_RIGHT_CORNER);
   for CellNeighbor use
     (CELL_NEIGHBOR_RIGHT_SIDE => 0,
      CELL_NEIGHBOR_RIGHT_CORNER => 1,
      CELL_NEIGHBOR_BOTTOM_RIGHT_SIDE => 2,
      CELL_NEIGHBOR_BOTTOM_RIGHT_CORNER => 3,
      CELL_NEIGHBOR_BOTTOM_SIDE => 4,
      CELL_NEIGHBOR_BOTTOM_CORNER => 5,
      CELL_NEIGHBOR_BOTTOM_LEFT_SIDE => 6,
      CELL_NEIGHBOR_BOTTOM_LEFT_CORNER => 7,
      CELL_NEIGHBOR_LEFT_SIDE => 8,
      CELL_NEIGHBOR_LEFT_CORNER => 9,
      CELL_NEIGHBOR_TOP_LEFT_SIDE => 10,
      CELL_NEIGHBOR_TOP_LEFT_CORNER => 11,
      CELL_NEIGHBOR_TOP_SIDE => 12,
      CELL_NEIGHBOR_TOP_CORNER => 13,
      CELL_NEIGHBOR_TOP_RIGHT_SIDE => 14,
      CELL_NEIGHBOR_TOP_RIGHT_CORNER => 15);
   for CellNeighbor'Size use 64;

   type TerrainMode is
     (TERRAIN_MODE_MATCH_CORNERS_AND_SIDES,
      TERRAIN_MODE_MATCH_CORNERS,
      TERRAIN_MODE_MATCH_SIDES);
   for TerrainMode use
     (TERRAIN_MODE_MATCH_CORNERS_AND_SIDES => 0,
      TERRAIN_MODE_MATCH_CORNERS => 1,
      TERRAIN_MODE_MATCH_SIDES => 2);
   for TerrainMode'Size use 64;

   --  A new TileSet, like TileSet.new () in GDScript.
   function Create return TileSet'Class;

   function Get_Next_Source_Id (Self : Godot.TileSet.TileSet) return Integer;

   function Add_Source
     (Self                     : Godot.TileSet.TileSet;
      Source                   : Godot.TileSetSource.TileSetSource'Class;
      Atlas_Source_Id_Override : Integer := -1) return Integer;

   procedure Remove_Source (Self : Godot.TileSet.TileSet; Source_Id : Integer);

   procedure Set_Source_Id
     (Self          : Godot.TileSet.TileSet;
      Source_Id     : Integer;
      New_Source_Id : Integer);

   function Get_Source_Count (Self : Godot.TileSet.TileSet) return Integer;

   function Get_Source_Id (Self : Godot.TileSet.TileSet; Index : Integer) return Integer;

   function Has_Source (Self : Godot.TileSet.TileSet; Source_Id : Integer) return Boolean;

   function Get_Source
     (Self      : Godot.TileSet.TileSet;
      Source_Id : Integer) return Godot.TileSetSource.TileSetSource'Class;

   procedure Set_Tile_Shape (Self : Godot.TileSet.TileSet; Shape : Godot.TileSet.TileShape);

   function Get_Tile_Shape (Self : Godot.TileSet.TileSet) return Godot.TileSet.TileShape;

   procedure Set_Tile_Layout (Self : Godot.TileSet.TileSet; Layout : Godot.TileSet.TileLayout);

   function Get_Tile_Layout (Self : Godot.TileSet.TileSet) return Godot.TileSet.TileLayout;

   procedure Set_Tile_Offset_Axis (Self : Godot.TileSet.TileSet; Alignment : Godot.TileSet.TileOffsetAxis);

   function Get_Tile_Offset_Axis (Self : Godot.TileSet.TileSet) return Godot.TileSet.TileOffsetAxis;

   procedure Set_Tile_Size (Self : Godot.TileSet.TileSet; Size : Godot.Vector2i);

   function Get_Tile_Size (Self : Godot.TileSet.TileSet) return Godot.Vector2i;

   procedure Set_Uv_Clipping (Self : Godot.TileSet.TileSet; Uv_Clipping : Boolean);

   function Is_Uv_Clipping (Self : Godot.TileSet.TileSet) return Boolean;

   function Get_Occlusion_Layers_Count (Self : Godot.TileSet.TileSet) return Integer;

   procedure Add_Occlusion_Layer (Self : Godot.TileSet.TileSet; To_Position : Integer := -1);

   procedure Move_Occlusion_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      To_Position : Integer);

   procedure Remove_Occlusion_Layer (Self : Godot.TileSet.TileSet; Layer_Index : Integer);

   procedure Set_Occlusion_Layer_Light_Mask
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Light_Mask  : Integer);

   function Get_Occlusion_Layer_Light_Mask (Self : Godot.TileSet.TileSet; Layer_Index : Integer) return Integer;

   procedure Set_Occlusion_Layer_Sdf_Collision
     (Self          : Godot.TileSet.TileSet;
      Layer_Index   : Integer;
      Sdf_Collision : Boolean);

   function Get_Occlusion_Layer_Sdf_Collision (Self : Godot.TileSet.TileSet; Layer_Index : Integer) return Boolean;

   function Get_Physics_Layers_Count (Self : Godot.TileSet.TileSet) return Integer;

   procedure Add_Physics_Layer (Self : Godot.TileSet.TileSet; To_Position : Integer := -1);

   procedure Move_Physics_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      To_Position : Integer);

   procedure Remove_Physics_Layer (Self : Godot.TileSet.TileSet; Layer_Index : Integer);

   procedure Set_Physics_Layer_Collision_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Layer       : Interfaces.Unsigned_32);

   function Get_Physics_Layer_Collision_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer) return Interfaces.Unsigned_32;

   procedure Set_Physics_Layer_Collision_Mask
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Mask        : Interfaces.Unsigned_32);

   function Get_Physics_Layer_Collision_Mask
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer) return Interfaces.Unsigned_32;

   procedure Set_Physics_Layer_Collision_Priority
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Priority    : Float);

   function Get_Physics_Layer_Collision_Priority (Self : Godot.TileSet.TileSet; Layer_Index : Integer) return Float;

   procedure Set_Physics_Layer_Physics_Material
     (Self             : Godot.TileSet.TileSet;
      Layer_Index      : Integer;
      Physics_Material : Godot.PhysicsMaterial.PhysicsMaterial'Class);

   function Get_Physics_Layer_Physics_Material
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer) return Godot.PhysicsMaterial.PhysicsMaterial'Class;

   function Get_Terrain_Sets_Count (Self : Godot.TileSet.TileSet) return Integer;

   procedure Add_Terrain_Set (Self : Godot.TileSet.TileSet; To_Position : Integer := -1);

   procedure Move_Terrain_Set
     (Self        : Godot.TileSet.TileSet;
      Terrain_Set : Integer;
      To_Position : Integer);

   procedure Remove_Terrain_Set (Self : Godot.TileSet.TileSet; Terrain_Set : Integer);

   procedure Set_Terrain_Set_Mode
     (Self        : Godot.TileSet.TileSet;
      Terrain_Set : Integer;
      Mode        : Godot.TileSet.TerrainMode);

   function Get_Terrain_Set_Mode
     (Self        : Godot.TileSet.TileSet;
      Terrain_Set : Integer) return Godot.TileSet.TerrainMode;

   function Get_Terrains_Count (Self : Godot.TileSet.TileSet; Terrain_Set : Integer) return Integer;

   procedure Add_Terrain
     (Self        : Godot.TileSet.TileSet;
      Terrain_Set : Integer;
      To_Position : Integer := -1);

   procedure Move_Terrain
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer;
      To_Position   : Integer);

   procedure Remove_Terrain
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer);

   procedure Clear_Terrains (Self : Godot.TileSet.TileSet; Terrain_Set : Integer);

   procedure Set_Terrain_Name
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer;
      Name          : Godot.GString);

   function Get_Terrain_Name
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer) return Godot.GString;

   procedure Set_Terrain_Color
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer;
      Color_Value   : Godot.Color);

   function Get_Terrain_Color
     (Self          : Godot.TileSet.TileSet;
      Terrain_Set   : Integer;
      Terrain_Index : Integer) return Godot.Color;

   function Get_Navigation_Layers_Count (Self : Godot.TileSet.TileSet) return Integer;

   procedure Add_Navigation_Layer (Self : Godot.TileSet.TileSet; To_Position : Integer := -1);

   procedure Move_Navigation_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      To_Position : Integer);

   procedure Remove_Navigation_Layer (Self : Godot.TileSet.TileSet; Layer_Index : Integer);

   procedure Set_Navigation_Layer_Layers
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Layers      : Interfaces.Unsigned_32);

   function Get_Navigation_Layer_Layers
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer) return Interfaces.Unsigned_32;

   procedure Set_Navigation_Layer_Layer_Value
     (Self         : Godot.TileSet.TileSet;
      Layer_Index  : Integer;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Navigation_Layer_Layer_Value
     (Self         : Godot.TileSet.TileSet;
      Layer_Index  : Integer;
      Layer_Number : Integer) return Boolean;

   function Get_Custom_Data_Layers_Count (Self : Godot.TileSet.TileSet) return Integer;

   procedure Add_Custom_Data_Layer (Self : Godot.TileSet.TileSet; To_Position : Integer := -1);

   procedure Move_Custom_Data_Layer
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      To_Position : Integer);

   procedure Remove_Custom_Data_Layer (Self : Godot.TileSet.TileSet; Layer_Index : Integer);

   function Get_Custom_Data_Layer_By_Name (Self : Godot.TileSet.TileSet; Layer_Name : Godot.GString) return Integer;

   procedure Set_Custom_Data_Layer_Name
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Layer_Name  : Godot.GString);

   function Has_Custom_Data_Layer_By_Name (Self : Godot.TileSet.TileSet; Layer_Name : Godot.GString) return Boolean;

   function Get_Custom_Data_Layer_Name (Self : Godot.TileSet.TileSet; Layer_Index : Integer) return Godot.GString;

   procedure Set_Custom_Data_Layer_Type
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer;
      Layer_Type  : Godot.Variant_Type);

   function Get_Custom_Data_Layer_Type
     (Self        : Godot.TileSet.TileSet;
      Layer_Index : Integer) return Godot.Variant_Type;

   procedure Set_Source_Level_Tile_Proxy
     (Self        : Godot.TileSet.TileSet;
      Source_From : Integer;
      Source_To   : Integer);

   function Get_Source_Level_Tile_Proxy (Self : Godot.TileSet.TileSet; Source_From : Integer) return Integer;

   function Has_Source_Level_Tile_Proxy (Self : Godot.TileSet.TileSet; Source_From : Integer) return Boolean;

   procedure Remove_Source_Level_Tile_Proxy (Self : Godot.TileSet.TileSet; Source_From : Integer);

   procedure Set_Coords_Level_Tile_Proxy
     (Self        : Godot.TileSet.TileSet;
      Source_From : Integer;
      Coords_From : Godot.Vector2i;
      Source_To   : Integer;
      Coords_To   : Godot.Vector2i);

   function Get_Coords_Level_Tile_Proxy
     (Self        : Godot.TileSet.TileSet;
      Source_From : Integer;
      Coords_From : Godot.Vector2i) return Godot.GArray;

   function Has_Coords_Level_Tile_Proxy
     (Self        : Godot.TileSet.TileSet;
      Source_From : Integer;
      Coords_From : Godot.Vector2i) return Boolean;

   procedure Remove_Coords_Level_Tile_Proxy
     (Self        : Godot.TileSet.TileSet;
      Source_From : Integer;
      Coords_From : Godot.Vector2i);

   procedure Set_Alternative_Level_Tile_Proxy
     (Self             : Godot.TileSet.TileSet;
      Source_From      : Integer;
      Coords_From      : Godot.Vector2i;
      Alternative_From : Integer;
      Source_To        : Integer;
      Coords_To        : Godot.Vector2i;
      Alternative_To   : Integer);

   function Get_Alternative_Level_Tile_Proxy
     (Self             : Godot.TileSet.TileSet;
      Source_From      : Integer;
      Coords_From      : Godot.Vector2i;
      Alternative_From : Integer) return Godot.GArray;

   function Has_Alternative_Level_Tile_Proxy
     (Self             : Godot.TileSet.TileSet;
      Source_From      : Integer;
      Coords_From      : Godot.Vector2i;
      Alternative_From : Integer) return Boolean;

   procedure Remove_Alternative_Level_Tile_Proxy
     (Self             : Godot.TileSet.TileSet;
      Source_From      : Integer;
      Coords_From      : Godot.Vector2i;
      Alternative_From : Integer);

   function Map_Tile_Proxy
     (Self             : Godot.TileSet.TileSet;
      Source_From      : Integer;
      Coords_From      : Godot.Vector2i;
      Alternative_From : Integer) return Godot.GArray;

   procedure Cleanup_Invalid_Tile_Proxies (Self : Godot.TileSet.TileSet);

   procedure Clear_Tile_Proxies (Self : Godot.TileSet.TileSet);

   function Add_Pattern
     (Self    : Godot.TileSet.TileSet;
      Pattern : Godot.TileMapPattern.TileMapPattern'Class;
      Index   : Integer := -1) return Integer;

   function Get_Pattern
     (Self  : Godot.TileSet.TileSet;
      Index : Integer := -1) return Godot.TileMapPattern.TileMapPattern'Class;

   procedure Remove_Pattern (Self : Godot.TileSet.TileSet; Index : Integer);

   function Get_Patterns_Count (Self : Godot.TileSet.TileSet) return Integer;

   --  Make Extended, an Ada type derived from TileSet, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TileSet.TileSet with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

      --  Typed forms of Add_Property and Add_Method, for Ada values instead of Variants. A Value, Argument_N
      --  or Result_Type needs To_Variant and From_Variant, which default to the ones visible where you
      --  instantiate (Godot has them for Boolean, Long_Long_Integer, Long_Float, String, Wrapper'Class and
      --  the built-ins); Kind, Kind_N and Result_Kind are their Variant_Type. Instantiate at library level:
      --
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Typed_Property
      --       (Long_Float, TYPE_FLOAT, Speed, Set_Speed);
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, TYPE_FLOAT, Boolean, TYPE_BOOL, Jump);
      --     ...  after Register: Speed_Property.Add ("speed"); Jump_Method.Add ("jump", "height");
      --
      --  More arguments, defaults and static methods take the Variant forms.
      generic
         type Value (<>) is private;
         Kind : Godot.Variant_Type;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
      package Typed_Property is
         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);
      end Typed_Property;

      generic
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended) return Result_Type;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_0 is
         procedure Add (Method_Name : Standard.String);
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Function_2;

      generic
         with procedure Call (Self : in out Extended);
      package Procedure_0 is
         procedure Add (Method_Name : Standard.String);
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      package Procedure_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      package Procedure_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Procedure_2;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.TileSet;
