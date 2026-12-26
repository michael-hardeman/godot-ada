--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Signals;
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

end Godot.TileSetAtlasSource;
