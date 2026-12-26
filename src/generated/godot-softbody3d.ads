--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.MeshInstance3D;
with Godot.Node;
with Godot.Signals;
with Interfaces;
limited with Godot.InputEvent;

package Godot.SoftBody3D is

   type SoftBody3D is new Godot.MeshInstance3D.MeshInstance3D with null record;

   type DisableMode is
     (DISABLE_MODE_REMOVE,
      DISABLE_MODE_KEEP_ACTIVE);
   for DisableMode use
     (DISABLE_MODE_REMOVE => 0,
      DISABLE_MODE_KEEP_ACTIVE => 1);
   for DisableMode'Size use 64;

   --  A new SoftBody3D, like SoftBody3D.new () in GDScript.
   function Create return SoftBody3D'Class;

   function Get_Physics_Rid (Self : Godot.SoftBody3D.SoftBody3D) return Godot.RID;

   procedure Set_Collision_Mask (Self : Godot.SoftBody3D.SoftBody3D; Collision_Mask : Interfaces.Unsigned_32);

   function Get_Collision_Mask (Self : Godot.SoftBody3D.SoftBody3D) return Interfaces.Unsigned_32;

   procedure Set_Collision_Layer (Self : Godot.SoftBody3D.SoftBody3D; Collision_Layer : Interfaces.Unsigned_32);

   function Get_Collision_Layer (Self : Godot.SoftBody3D.SoftBody3D) return Interfaces.Unsigned_32;

   procedure Set_Collision_Mask_Value
     (Self         : Godot.SoftBody3D.SoftBody3D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Collision_Mask_Value (Self : Godot.SoftBody3D.SoftBody3D; Layer_Number : Integer) return Boolean;

   procedure Set_Collision_Layer_Value
     (Self         : Godot.SoftBody3D.SoftBody3D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Collision_Layer_Value (Self : Godot.SoftBody3D.SoftBody3D; Layer_Number : Integer) return Boolean;

   procedure Set_Parent_Collision_Ignore
     (Self                    : Godot.SoftBody3D.SoftBody3D;
      Parent_Collision_Ignore : Godot.NodePath);

   function Get_Parent_Collision_Ignore (Self : Godot.SoftBody3D.SoftBody3D) return Godot.NodePath;

   procedure Set_Disable_Mode (Self : Godot.SoftBody3D.SoftBody3D; Mode : Godot.SoftBody3D.DisableMode);

   function Get_Disable_Mode (Self : Godot.SoftBody3D.SoftBody3D) return Godot.SoftBody3D.DisableMode;

   --  Godot types: the result is Array[PhysicsBody3D].
   function Get_Collision_Exceptions (Self : Godot.SoftBody3D.SoftBody3D) return Godot.GArray;

   procedure Add_Collision_Exception_With (Self : Godot.SoftBody3D.SoftBody3D; Body_Value : Godot.Node.Node'Class);

   procedure Remove_Collision_Exception_With (Self : Godot.SoftBody3D.SoftBody3D; Body_Value : Godot.Node.Node'Class);

   procedure Set_Simulation_Precision (Self : Godot.SoftBody3D.SoftBody3D; Simulation_Precision : Integer);

   function Get_Simulation_Precision (Self : Godot.SoftBody3D.SoftBody3D) return Integer;

   procedure Set_Total_Mass (Self : Godot.SoftBody3D.SoftBody3D; Mass : Float);

   function Get_Total_Mass (Self : Godot.SoftBody3D.SoftBody3D) return Float;

   procedure Set_Linear_Stiffness (Self : Godot.SoftBody3D.SoftBody3D; Linear_Stiffness : Float);

   function Get_Linear_Stiffness (Self : Godot.SoftBody3D.SoftBody3D) return Float;

   procedure Set_Shrinking_Factor (Self : Godot.SoftBody3D.SoftBody3D; Shrinking_Factor : Float);

   function Get_Shrinking_Factor (Self : Godot.SoftBody3D.SoftBody3D) return Float;

   procedure Set_Pressure_Coefficient (Self : Godot.SoftBody3D.SoftBody3D; Pressure_Coefficient : Float);

   function Get_Pressure_Coefficient (Self : Godot.SoftBody3D.SoftBody3D) return Float;

   procedure Set_Damping_Coefficient (Self : Godot.SoftBody3D.SoftBody3D; Damping_Coefficient : Float);

   function Get_Damping_Coefficient (Self : Godot.SoftBody3D.SoftBody3D) return Float;

   procedure Set_Drag_Coefficient (Self : Godot.SoftBody3D.SoftBody3D; Drag_Coefficient : Float);

   function Get_Drag_Coefficient (Self : Godot.SoftBody3D.SoftBody3D) return Float;

   function Get_Point_Transform (Self : Godot.SoftBody3D.SoftBody3D; Point_Index : Integer) return Godot.Vector3;

   procedure Apply_Impulse
     (Self        : Godot.SoftBody3D.SoftBody3D;
      Point_Index : Integer;
      Impulse     : Godot.Vector3);

   procedure Apply_Force
     (Self        : Godot.SoftBody3D.SoftBody3D;
      Point_Index : Integer;
      Force       : Godot.Vector3);

   procedure Apply_Central_Impulse (Self : Godot.SoftBody3D.SoftBody3D; Impulse : Godot.Vector3);

   procedure Apply_Central_Force (Self : Godot.SoftBody3D.SoftBody3D; Force : Godot.Vector3);

   procedure Set_Point_Pinned
     (Self            : Godot.SoftBody3D.SoftBody3D;
      Point_Index     : Integer;
      Pinned          : Boolean;
      Attachment_Path : Godot.NodePath := "";
      Insert_At       : Integer := -1);

   function Is_Point_Pinned (Self : Godot.SoftBody3D.SoftBody3D; Point_Index : Integer) return Boolean;

   function Get_Point_Count (Self : Godot.SoftBody3D.SoftBody3D) return Integer;

   procedure Set_Ray_Pickable (Self : Godot.SoftBody3D.SoftBody3D; Ray_Pickable : Boolean);

   function Is_Ray_Pickable (Self : Godot.SoftBody3D.SoftBody3D) return Boolean;

   --  Make Extended, an Ada type derived from SoftBody3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SoftBody3D.SoftBody3D with private;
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

end Godot.SoftBody3D;
