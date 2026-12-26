--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;

package Godot.AStarGrid2D is

   type AStarGrid2D is new Godot.RefCounted.RefCounted with null record;

   type Heuristic is
     (HEURISTIC_EUCLIDEAN,
      HEURISTIC_MANHATTAN,
      HEURISTIC_OCTILE,
      HEURISTIC_CHEBYSHEV,
      HEURISTIC_MAX);
   for Heuristic use
     (HEURISTIC_EUCLIDEAN => 0,
      HEURISTIC_MANHATTAN => 1,
      HEURISTIC_OCTILE => 2,
      HEURISTIC_CHEBYSHEV => 3,
      HEURISTIC_MAX => 4);
   for Heuristic'Size use 64;

   type DiagonalMode is
     (DIAGONAL_MODE_ALWAYS,
      DIAGONAL_MODE_NEVER,
      DIAGONAL_MODE_AT_LEAST_ONE_WALKABLE,
      DIAGONAL_MODE_ONLY_IF_NO_OBSTACLES,
      DIAGONAL_MODE_MAX);
   for DiagonalMode use
     (DIAGONAL_MODE_ALWAYS => 0,
      DIAGONAL_MODE_NEVER => 1,
      DIAGONAL_MODE_AT_LEAST_ONE_WALKABLE => 2,
      DIAGONAL_MODE_ONLY_IF_NO_OBSTACLES => 3,
      DIAGONAL_MODE_MAX => 4);
   for DiagonalMode'Size use 64;

   type CellShape is
     (CELL_SHAPE_SQUARE,
      CELL_SHAPE_ISOMETRIC_RIGHT,
      CELL_SHAPE_ISOMETRIC_DOWN,
      CELL_SHAPE_MAX);
   for CellShape use
     (CELL_SHAPE_SQUARE => 0,
      CELL_SHAPE_ISOMETRIC_RIGHT => 1,
      CELL_SHAPE_ISOMETRIC_DOWN => 2,
      CELL_SHAPE_MAX => 3);
   for CellShape'Size use 64;

   --  A new AStarGrid2D, like AStarGrid2D.new () in GDScript.
   function Create return AStarGrid2D'Class;

   procedure Set_Region (Self : Godot.AStarGrid2D.AStarGrid2D; Region : Godot.Rect2i);

   function Get_Region (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.Rect2i;

   procedure Set_Size (Self : Godot.AStarGrid2D.AStarGrid2D; Size : Godot.Vector2i);

   function Get_Size (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.Vector2i;

   procedure Set_Offset (Self : Godot.AStarGrid2D.AStarGrid2D; Offset : Godot.Vector2);

   function Get_Offset (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.Vector2;

   procedure Set_Cell_Size (Self : Godot.AStarGrid2D.AStarGrid2D; Cell_Size : Godot.Vector2);

   function Get_Cell_Size (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.Vector2;

   procedure Set_Cell_Shape (Self : Godot.AStarGrid2D.AStarGrid2D; Cell_Shape : Godot.AStarGrid2D.CellShape);

   function Get_Cell_Shape (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.AStarGrid2D.CellShape;

   function Is_In_Bounds
     (Self : Godot.AStarGrid2D.AStarGrid2D;
      X    : Integer;
      Y    : Integer) return Boolean;

   function Is_In_Boundsv (Self : Godot.AStarGrid2D.AStarGrid2D; Id : Godot.Vector2i) return Boolean;

   function Is_Dirty (Self : Godot.AStarGrid2D.AStarGrid2D) return Boolean;

   procedure Update (Self : Godot.AStarGrid2D.AStarGrid2D);

   procedure Set_Jumping_Enabled (Self : Godot.AStarGrid2D.AStarGrid2D; Enabled : Boolean);

   function Is_Jumping_Enabled (Self : Godot.AStarGrid2D.AStarGrid2D) return Boolean;

   procedure Set_Diagonal_Mode (Self : Godot.AStarGrid2D.AStarGrid2D; Mode : Godot.AStarGrid2D.DiagonalMode);

   function Get_Diagonal_Mode (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.AStarGrid2D.DiagonalMode;

   procedure Set_Default_Compute_Heuristic
     (Self            : Godot.AStarGrid2D.AStarGrid2D;
      Heuristic_Value : Godot.AStarGrid2D.Heuristic);

   function Get_Default_Compute_Heuristic (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.AStarGrid2D.Heuristic;

   procedure Set_Default_Estimate_Heuristic
     (Self            : Godot.AStarGrid2D.AStarGrid2D;
      Heuristic_Value : Godot.AStarGrid2D.Heuristic);

   function Get_Default_Estimate_Heuristic (Self : Godot.AStarGrid2D.AStarGrid2D) return Godot.AStarGrid2D.Heuristic;

   procedure Set_Point_Solid
     (Self  : Godot.AStarGrid2D.AStarGrid2D;
      Id    : Godot.Vector2i;
      Solid : Boolean := True);

   function Is_Point_Solid (Self : Godot.AStarGrid2D.AStarGrid2D; Id : Godot.Vector2i) return Boolean;

   procedure Set_Point_Weight_Scale
     (Self         : Godot.AStarGrid2D.AStarGrid2D;
      Id           : Godot.Vector2i;
      Weight_Scale : Float);

   function Get_Point_Weight_Scale (Self : Godot.AStarGrid2D.AStarGrid2D; Id : Godot.Vector2i) return Float;

   procedure Fill_Solid_Region
     (Self   : Godot.AStarGrid2D.AStarGrid2D;
      Region : Godot.Rect2i;
      Solid  : Boolean := True);

   procedure Fill_Weight_Scale_Region
     (Self         : Godot.AStarGrid2D.AStarGrid2D;
      Region       : Godot.Rect2i;
      Weight_Scale : Float);

   procedure Clear (Self : Godot.AStarGrid2D.AStarGrid2D);

   function Get_Point_Position (Self : Godot.AStarGrid2D.AStarGrid2D; Id : Godot.Vector2i) return Godot.Vector2;

   --  Godot types: the result is Array[Dictionary].
   function Get_Point_Data_In_Region
     (Self   : Godot.AStarGrid2D.AStarGrid2D;
      Region : Godot.Rect2i) return Godot.GArray;

   function Get_Point_Path
     (Self               : Godot.AStarGrid2D.AStarGrid2D;
      From_Id            : Godot.Vector2i;
      To_Id              : Godot.Vector2i;
      Allow_Partial_Path : Boolean := False) return Godot.PackedVector2Array;

   --  Godot types: the result is Array[Vector2i].
   function Get_Id_Path
     (Self               : Godot.AStarGrid2D.AStarGrid2D;
      From_Id            : Godot.Vector2i;
      To_Id              : Godot.Vector2i;
      Allow_Partial_Path : Boolean := False) return Godot.GArray;

   --  Make Extended, an Ada type derived from AStarGrid2D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AStarGrid2D.AStarGrid2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Estimate_Cost :
        access function
          (Self    : in out Extended;
           From_Id : Godot.Vector2i;
           End_Id  : Godot.Vector2i)
          return Float := null;
      Compute_Cost :
        access function
          (Self    : in out Extended;
           From_Id : Godot.Vector2i;
           To_Id   : Godot.Vector2i)
          return Float := null;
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

end Godot.AStarGrid2D;
