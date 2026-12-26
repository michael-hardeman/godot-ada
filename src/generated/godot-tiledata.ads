--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;
limited with Godot.Material;
limited with Godot.NavigationPolygon;
limited with Godot.OccluderPolygon2D;
limited with Godot.TileSet;

package Godot.TileData is

   type TileData is new Godot.Object.Object with null record;

   --  A new TileData, like TileData.new () in GDScript.
   function Create return TileData'Class;

   procedure Set_Flip_H (Self : Godot.TileData.TileData; Flip_H : Boolean);

   function Get_Flip_H (Self : Godot.TileData.TileData) return Boolean;

   procedure Set_Flip_V (Self : Godot.TileData.TileData; Flip_V : Boolean);

   function Get_Flip_V (Self : Godot.TileData.TileData) return Boolean;

   procedure Set_Transpose (Self : Godot.TileData.TileData; Transpose : Boolean);

   function Get_Transpose (Self : Godot.TileData.TileData) return Boolean;

   procedure Set_Material (Self : Godot.TileData.TileData; Material_Value : Godot.Material.Material'Class);

   function Get_Material (Self : Godot.TileData.TileData) return Godot.Material.Material'Class;

   procedure Set_Texture_Origin (Self : Godot.TileData.TileData; Texture_Origin : Godot.Vector2i);

   function Get_Texture_Origin (Self : Godot.TileData.TileData) return Godot.Vector2i;

   procedure Set_Modulate (Self : Godot.TileData.TileData; Modulate : Godot.Color);

   function Get_Modulate (Self : Godot.TileData.TileData) return Godot.Color;

   procedure Set_Z_Index (Self : Godot.TileData.TileData; Z_Index : Integer);

   function Get_Z_Index (Self : Godot.TileData.TileData) return Integer;

   procedure Set_Y_Sort_Origin (Self : Godot.TileData.TileData; Y_Sort_Origin : Integer);

   function Get_Y_Sort_Origin (Self : Godot.TileData.TileData) return Integer;

   procedure Set_Occluder_Polygons_Count
     (Self           : Godot.TileData.TileData;
      Layer_Id       : Integer;
      Polygons_Count : Integer);

   function Get_Occluder_Polygons_Count (Self : Godot.TileData.TileData; Layer_Id : Integer) return Integer;

   procedure Add_Occluder_Polygon (Self : Godot.TileData.TileData; Layer_Id : Integer);

   procedure Remove_Occluder_Polygon
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer);

   procedure Set_Occluder_Polygon
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer;
      Polygon       : Godot.OccluderPolygon2D.OccluderPolygon2D'Class);

   function Get_Occluder_Polygon
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer;
      Flip_H        : Boolean := False;
      Flip_V        : Boolean := False;
      Transpose     : Boolean := False) return Godot.OccluderPolygon2D.OccluderPolygon2D'Class;

   procedure Set_Occluder
     (Self             : Godot.TileData.TileData;
      Layer_Id         : Integer;
      Occluder_Polygon : Godot.OccluderPolygon2D.OccluderPolygon2D'Class);

   function Get_Occluder
     (Self      : Godot.TileData.TileData;
      Layer_Id  : Integer;
      Flip_H    : Boolean := False;
      Flip_V    : Boolean := False;
      Transpose : Boolean := False) return Godot.OccluderPolygon2D.OccluderPolygon2D'Class;

   procedure Set_Constant_Linear_Velocity
     (Self     : Godot.TileData.TileData;
      Layer_Id : Integer;
      Velocity : Godot.Vector2);

   function Get_Constant_Linear_Velocity (Self : Godot.TileData.TileData; Layer_Id : Integer) return Godot.Vector2;

   procedure Set_Constant_Angular_Velocity
     (Self     : Godot.TileData.TileData;
      Layer_Id : Integer;
      Velocity : Float);

   function Get_Constant_Angular_Velocity (Self : Godot.TileData.TileData; Layer_Id : Integer) return Float;

   procedure Set_Collision_Polygons_Count
     (Self           : Godot.TileData.TileData;
      Layer_Id       : Integer;
      Polygons_Count : Integer);

   function Get_Collision_Polygons_Count (Self : Godot.TileData.TileData; Layer_Id : Integer) return Integer;

   procedure Add_Collision_Polygon (Self : Godot.TileData.TileData; Layer_Id : Integer);

   procedure Remove_Collision_Polygon
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer);

   procedure Set_Collision_Polygon_Points
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer;
      Polygon       : Godot.PackedVector2Array);

   function Get_Collision_Polygon_Points
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer) return Godot.PackedVector2Array;

   procedure Set_Collision_Polygon_One_Way
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer;
      One_Way       : Boolean);

   function Is_Collision_Polygon_One_Way
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer) return Boolean;

   procedure Set_Collision_Polygon_One_Way_Margin
     (Self           : Godot.TileData.TileData;
      Layer_Id       : Integer;
      Polygon_Index  : Integer;
      One_Way_Margin : Float);

   function Get_Collision_Polygon_One_Way_Margin
     (Self          : Godot.TileData.TileData;
      Layer_Id      : Integer;
      Polygon_Index : Integer) return Float;

   procedure Set_Terrain_Set (Self : Godot.TileData.TileData; Terrain_Set : Integer);

   function Get_Terrain_Set (Self : Godot.TileData.TileData) return Integer;

   procedure Set_Terrain (Self : Godot.TileData.TileData; Terrain : Integer);

   function Get_Terrain (Self : Godot.TileData.TileData) return Integer;

   procedure Set_Terrain_Peering_Bit
     (Self        : Godot.TileData.TileData;
      Peering_Bit : Godot.TileSet.CellNeighbor;
      Terrain     : Integer);

   function Get_Terrain_Peering_Bit
     (Self        : Godot.TileData.TileData;
      Peering_Bit : Godot.TileSet.CellNeighbor) return Integer;

   function Is_Valid_Terrain_Peering_Bit
     (Self        : Godot.TileData.TileData;
      Peering_Bit : Godot.TileSet.CellNeighbor) return Boolean;

   procedure Set_Navigation_Polygon
     (Self               : Godot.TileData.TileData;
      Layer_Id           : Integer;
      Navigation_Polygon : Godot.NavigationPolygon.NavigationPolygon'Class);

   function Get_Navigation_Polygon
     (Self      : Godot.TileData.TileData;
      Layer_Id  : Integer;
      Flip_H    : Boolean := False;
      Flip_V    : Boolean := False;
      Transpose : Boolean := False) return Godot.NavigationPolygon.NavigationPolygon'Class;

   procedure Set_Probability (Self : Godot.TileData.TileData; Probability : Float);

   function Get_Probability (Self : Godot.TileData.TileData) return Float;

   procedure Set_Custom_Data
     (Self       : Godot.TileData.TileData;
      Layer_Name : Godot.GString;
      Value      : Godot.Variant);

   function Get_Custom_Data (Self : Godot.TileData.TileData; Layer_Name : Godot.GString) return Godot.Variant;

   function Has_Custom_Data (Self : Godot.TileData.TileData; Layer_Name : Godot.GString) return Boolean;

   procedure Set_Custom_Data_By_Layer_Id
     (Self     : Godot.TileData.TileData;
      Layer_Id : Integer;
      Value    : Godot.Variant);

   function Get_Custom_Data_By_Layer_Id (Self : Godot.TileData.TileData; Layer_Id : Integer) return Godot.Variant;

   --  Make Extended, an Ada type derived from TileData, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TileData.TileData with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

end Godot.TileData;
