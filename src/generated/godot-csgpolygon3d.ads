--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CSGPrimitive3D;
with Godot.Callables;
with Godot.Global_Scope;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.Material;

package Godot.CSGPolygon3D is

   type CSGPolygon3D is new Godot.CSGPrimitive3D.CSGPrimitive3D with null record;

   type Mode is
     (MODE_DEPTH,
      MODE_SPIN,
      MODE_PATH);
   for Mode use
     (MODE_DEPTH => 0,
      MODE_SPIN => 1,
      MODE_PATH => 2);
   for Mode'Size use 64;

   type PathRotation is
     (PATH_ROTATION_POLYGON,
      PATH_ROTATION_PATH,
      PATH_ROTATION_PATH_FOLLOW);
   for PathRotation use
     (PATH_ROTATION_POLYGON => 0,
      PATH_ROTATION_PATH => 1,
      PATH_ROTATION_PATH_FOLLOW => 2);
   for PathRotation'Size use 64;

   type PathIntervalType is
     (PATH_INTERVAL_DISTANCE,
      PATH_INTERVAL_SUBDIVIDE);
   for PathIntervalType use
     (PATH_INTERVAL_DISTANCE => 0,
      PATH_INTERVAL_SUBDIVIDE => 1);
   for PathIntervalType'Size use 64;

   --  A new CSGPolygon3D, like CSGPolygon3D.new () in GDScript.
   function Create return CSGPolygon3D'Class;

   procedure Set_Polygon (Self : Godot.CSGPolygon3D.CSGPolygon3D; Polygon : Godot.PackedVector2Array);

   function Get_Polygon (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Godot.PackedVector2Array;

   procedure Set_Mode (Self : Godot.CSGPolygon3D.CSGPolygon3D; Mode_Value : Godot.CSGPolygon3D.Mode);

   function Get_Mode (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Godot.CSGPolygon3D.Mode;

   procedure Set_Depth (Self : Godot.CSGPolygon3D.CSGPolygon3D; Depth : Float);

   function Get_Depth (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Float;

   procedure Set_Spin_Degrees (Self : Godot.CSGPolygon3D.CSGPolygon3D; Degrees : Float);

   function Get_Spin_Degrees (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Float;

   procedure Set_Spin_Sides (Self : Godot.CSGPolygon3D.CSGPolygon3D; Spin_Sides : Integer);

   function Get_Spin_Sides (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Integer;

   procedure Set_Path_Node (Self : Godot.CSGPolygon3D.CSGPolygon3D; Path : Godot.NodePath);

   function Get_Path_Node (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Godot.NodePath;

   procedure Set_Path_Interval_Type
     (Self          : Godot.CSGPolygon3D.CSGPolygon3D;
      Interval_Type : Godot.CSGPolygon3D.PathIntervalType);

   function Get_Path_Interval_Type
     (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Godot.CSGPolygon3D.PathIntervalType;

   procedure Set_Path_Interval (Self : Godot.CSGPolygon3D.CSGPolygon3D; Interval : Float);

   function Get_Path_Interval (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Float;

   procedure Set_Path_Simplify_Angle (Self : Godot.CSGPolygon3D.CSGPolygon3D; Degrees : Float);

   function Get_Path_Simplify_Angle (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Float;

   procedure Set_Path_Rotation
     (Self          : Godot.CSGPolygon3D.CSGPolygon3D;
      Path_Rotation : Godot.CSGPolygon3D.PathRotation);

   function Get_Path_Rotation (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Godot.CSGPolygon3D.PathRotation;

   procedure Set_Path_Rotation_Accurate (Self : Godot.CSGPolygon3D.CSGPolygon3D; Enable : Boolean);

   function Get_Path_Rotation_Accurate (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Boolean;

   procedure Set_Path_Local (Self : Godot.CSGPolygon3D.CSGPolygon3D; Enable : Boolean);

   function Is_Path_Local (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Boolean;

   procedure Set_Path_Continuous_U (Self : Godot.CSGPolygon3D.CSGPolygon3D; Enable : Boolean);

   function Is_Path_Continuous_U (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Boolean;

   procedure Set_Path_U_Distance (Self : Godot.CSGPolygon3D.CSGPolygon3D; Distance : Float);

   function Get_Path_U_Distance (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Float;

   procedure Set_Path_Joined (Self : Godot.CSGPolygon3D.CSGPolygon3D; Enable : Boolean);

   function Is_Path_Joined (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Boolean;

   procedure Set_Material (Self : Godot.CSGPolygon3D.CSGPolygon3D; Material_Value : Godot.Material.Material'Class);

   function Get_Material (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Godot.Material.Material'Class;

   procedure Set_Smooth_Faces (Self : Godot.CSGPolygon3D.CSGPolygon3D; Smooth_Faces : Boolean);

   function Get_Smooth_Faces (Self : Godot.CSGPolygon3D.CSGPolygon3D) return Boolean;

   --  Make Extended, an Ada type derived from CSGPolygon3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CSGPolygon3D.CSGPolygon3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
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

end Godot.CSGPolygon3D;
