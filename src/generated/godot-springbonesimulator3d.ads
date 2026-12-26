--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Signals;
with Godot.SkeletonModifier3D;
limited with Godot.Curve;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;

package Godot.SpringBoneSimulator3D is

   type SpringBoneSimulator3D is new Godot.SkeletonModifier3D.SkeletonModifier3D with null record;

   type CenterFrom is
     (CENTER_FROM_WORLD_ORIGIN,
      CENTER_FROM_NODE,
      CENTER_FROM_BONE);
   for CenterFrom use
     (CENTER_FROM_WORLD_ORIGIN => 0,
      CENTER_FROM_NODE => 1,
      CENTER_FROM_BONE => 2);
   for CenterFrom'Size use 64;

   --  A new SpringBoneSimulator3D, like SpringBoneSimulator3D.new () in GDScript.
   function Create return SpringBoneSimulator3D'Class;

   procedure Set_Root_Bone_Name
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Bone_Name : Godot.GString);

   function Get_Root_Bone_Name
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.GString;

   procedure Set_Root_Bone
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Bone  : Integer);

   function Get_Root_Bone (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Integer;

   procedure Set_End_Bone_Name
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Bone_Name : Godot.GString);

   function Get_End_Bone_Name
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.GString;

   procedure Set_End_Bone
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Bone  : Integer);

   function Get_End_Bone (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Integer;

   procedure Set_Extend_End_Bone
     (Self    : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_End_Bone_Extended
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Boolean;

   procedure Set_End_Bone_Direction
     (Self           : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index          : Integer;
      Bone_Direction : Godot.SkeletonModifier3D.BoneDirection);

   function Get_End_Bone_Direction
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.SkeletonModifier3D.BoneDirection;

   procedure Set_End_Bone_Length
     (Self   : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index  : Integer;
      Length : Float);

   function Get_End_Bone_Length
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Float;

   procedure Set_Center_From
     (Self        : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index       : Integer;
      Center_From : Godot.SpringBoneSimulator3D.CenterFrom);

   function Get_Center_From
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.SpringBoneSimulator3D.CenterFrom;

   procedure Set_Center_Node
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Node_Path : Godot.NodePath);

   function Get_Center_Node
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.NodePath;

   procedure Set_Center_Bone_Name
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Bone_Name : Godot.GString);

   function Get_Center_Bone_Name
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.GString;

   procedure Set_Center_Bone
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Bone  : Integer);

   function Get_Center_Bone
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Integer;

   procedure Set_Radius
     (Self   : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index  : Integer;
      Radius : Float);

   function Get_Radius (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Float;

   procedure Set_Rotation_Axis
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Axis  : Godot.SkeletonModifier3D.RotationAxis);

   function Get_Rotation_Axis
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.SkeletonModifier3D.RotationAxis;

   procedure Set_Rotation_Axis_Vector
     (Self   : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index  : Integer;
      Vector : Godot.Vector3);

   function Get_Rotation_Axis_Vector
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Vector3;

   procedure Set_Radius_Damping_Curve
     (Self        : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index       : Integer;
      Curve_Value : Godot.Curve.Curve'Class);

   function Get_Radius_Damping_Curve
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Curve.Curve'Class;

   procedure Set_Stiffness
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Stiffness : Float);

   function Get_Stiffness (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Float;

   procedure Set_Stiffness_Damping_Curve
     (Self        : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index       : Integer;
      Curve_Value : Godot.Curve.Curve'Class);

   function Get_Stiffness_Damping_Curve
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Curve.Curve'Class;

   procedure Set_Drag
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Drag  : Float);

   function Get_Drag (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Float;

   procedure Set_Drag_Damping_Curve
     (Self        : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index       : Integer;
      Curve_Value : Godot.Curve.Curve'Class);

   function Get_Drag_Damping_Curve
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Curve.Curve'Class;

   procedure Set_Gravity
     (Self    : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index   : Integer;
      Gravity : Float);

   function Get_Gravity (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Float;

   procedure Set_Gravity_Damping_Curve
     (Self        : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index       : Integer;
      Curve_Value : Godot.Curve.Curve'Class);

   function Get_Gravity_Damping_Curve
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Curve.Curve'Class;

   procedure Set_Gravity_Direction
     (Self              : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index             : Integer;
      Gravity_Direction : Godot.Vector3);

   function Get_Gravity_Direction
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Vector3;

   procedure Set_Setting_Count (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Count : Integer);

   function Get_Setting_Count (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D) return Integer;

   procedure Clear_Settings (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D);

   procedure Set_Individual_Config
     (Self    : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Config_Individual
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Boolean;

   function Get_Joint_Bone_Name
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Godot.GString;

   function Get_Joint_Bone
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Integer;

   procedure Set_Joint_Rotation_Axis
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer;
      Axis  : Godot.SkeletonModifier3D.RotationAxis);

   function Get_Joint_Rotation_Axis
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Godot.SkeletonModifier3D.RotationAxis;

   procedure Set_Joint_Rotation_Axis_Vector
     (Self   : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index  : Integer;
      Joint  : Integer;
      Vector : Godot.Vector3);

   function Get_Joint_Rotation_Axis_Vector
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Godot.Vector3;

   procedure Set_Joint_Radius
     (Self   : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index  : Integer;
      Joint  : Integer;
      Radius : Float);

   function Get_Joint_Radius
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Float;

   procedure Set_Joint_Stiffness
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Joint     : Integer;
      Stiffness : Float);

   function Get_Joint_Stiffness
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Float;

   procedure Set_Joint_Drag
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer;
      Drag  : Float);

   function Get_Joint_Drag
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Float;

   procedure Set_Joint_Gravity
     (Self    : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index   : Integer;
      Joint   : Integer;
      Gravity : Float);

   function Get_Joint_Gravity
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Float;

   procedure Set_Joint_Gravity_Direction
     (Self              : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index             : Integer;
      Joint             : Integer;
      Gravity_Direction : Godot.Vector3);

   function Get_Joint_Gravity_Direction
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Godot.Vector3;

   function Get_Joint_Count
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Integer;

   procedure Set_Enable_All_Child_Collisions
     (Self    : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index   : Integer;
      Enabled : Boolean);

   function Are_All_Child_Collisions_Enabled
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Boolean;

   procedure Set_Exclude_Collision_Path
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Collision : Integer;
      Node_Path : Godot.NodePath);

   function Get_Exclude_Collision_Path
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Collision : Integer) return Godot.NodePath;

   procedure Set_Exclude_Collision_Count
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Count : Integer);

   function Get_Exclude_Collision_Count
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Integer;

   procedure Clear_Exclude_Collisions (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer);

   procedure Set_Collision_Path
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Collision : Integer;
      Node_Path : Godot.NodePath);

   function Get_Collision_Path
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Collision : Integer) return Godot.NodePath;

   procedure Set_Collision_Count
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Count : Integer);

   function Get_Collision_Count
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Integer;

   procedure Clear_Collisions (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer);

   procedure Set_External_Force (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Force : Godot.Vector3);

   function Get_External_Force (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D) return Godot.Vector3;

   procedure Set_Mutable_Bone_Axes (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Enabled : Boolean);

   function Are_Bone_Axes_Mutable (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D) return Boolean;

   procedure Reset (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D);

   --  Make Extended, an Ada type derived from SpringBoneSimulator3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SpringBoneSimulator3D.SpringBoneSimulator3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Process_Modification_With_Delta :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Process_Modification :
        access procedure
          (Self : in out Extended) := null;
      Skeleton_Changed :
        access procedure
          (Self         : in out Extended;
           Old_Skeleton : Godot.Skeleton3D.Skeleton3D'Class;
           New_Skeleton : Godot.Skeleton3D.Skeleton3D'Class) := null;
      Validate_Bone_Names :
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

      --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you
      --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):
      --  Register adds every one to the class, in the order they were instantiated. Nothing else need name
      --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.
      --
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Property
      --       (Long_Float, Speed, Set_Speed, "speed") with Unreferenced;
      --     package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");
      --     ...  Landed.Emit (Self, 3.5);
      --
      --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones
      --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,
      --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.
      --  More than 4 arguments, defaults and static methods take Add_Method and its kin.

      --  The property Property_Name, read by Get and written by Set, as @export does in GDScript; Hint and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Property is
      private
         procedure Add_To_Class;
      end Property;

      --  The property Property_Name, read by Get, shown read-only in the inspector, as @export does in GDScript; Hint
      --  and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Read_Only_Property is
      private
         procedure Add_To_Class;
      end Read_Only_Property;

      generic
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended) return Result_Type;
         Method_Name : Standard.String;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_0 is
      private
         procedure Add_To_Class;
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_1 is
      private
         procedure Add_To_Class;
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_2 is
      private
         procedure Add_To_Class;
      end Function_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_3 is
      private
         procedure Add_To_Class;
      end Function_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self :
             in out Extended; Item_1 :
             Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_4 is
      private
         procedure Add_To_Class;
      end Function_4;

      generic
         with procedure Call (Self : in out Extended);
         Method_Name : Standard.String;
      package Procedure_0 is
      private
         procedure Add_To_Class;
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Procedure_1 is
      private
         procedure Add_To_Class;
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Procedure_2 is
      private
         procedure Add_To_Class;
      end Procedure_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Procedure_3 is
      private
         procedure Add_To_Class;
      end Procedure_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         with procedure Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Procedure_4 is
      private
         procedure Add_To_Class;
      end Procedure_4;

      --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if Godot
      --  refuses it (connecting and emitting is Godot.Object's Connect and so on).

      generic
         Signal_Name : Standard.String;
      package Signal_0 is
         procedure Emit (Self : Extended);
      private
         procedure Add_To_Class;
      end Signal_0;

      generic
         type Argument_1 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Signal_1 is
         procedure Emit (Self : Extended; Item_1 : Argument_1);
      private
         procedure Add_To_Class;
      end Signal_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Signal_2 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
      private
         procedure Add_To_Class;
      end Signal_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Signal_3 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
      private
         procedure Add_To_Class;
      end Signal_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Signal_4 is
         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
      private
         procedure Add_To_Class;
      end Signal_4;
   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.SpringBoneSimulator3D;
