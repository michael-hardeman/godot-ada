--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Signals;
with Godot.VisualShaderNode;

package Godot.VisualShaderNodeCompare is

   type VisualShaderNodeCompare is new Godot.VisualShaderNode.VisualShaderNode with null record;

   type ComparisonType is
     (CTYPE_SCALAR,
      CTYPE_SCALAR_INT,
      CTYPE_SCALAR_UINT,
      CTYPE_VECTOR_2D,
      CTYPE_VECTOR_3D,
      CTYPE_VECTOR_4D,
      CTYPE_BOOLEAN,
      CTYPE_TRANSFORM,
      CTYPE_MAX);
   for ComparisonType use
     (CTYPE_SCALAR => 0,
      CTYPE_SCALAR_INT => 1,
      CTYPE_SCALAR_UINT => 2,
      CTYPE_VECTOR_2D => 3,
      CTYPE_VECTOR_3D => 4,
      CTYPE_VECTOR_4D => 5,
      CTYPE_BOOLEAN => 6,
      CTYPE_TRANSFORM => 7,
      CTYPE_MAX => 8);
   for ComparisonType'Size use 64;

   type Function_Kind is
     (FUNC_EQUAL,
      FUNC_NOT_EQUAL,
      FUNC_GREATER_THAN,
      FUNC_GREATER_THAN_EQUAL,
      FUNC_LESS_THAN,
      FUNC_LESS_THAN_EQUAL,
      FUNC_MAX);
   for Function_Kind use
     (FUNC_EQUAL => 0,
      FUNC_NOT_EQUAL => 1,
      FUNC_GREATER_THAN => 2,
      FUNC_GREATER_THAN_EQUAL => 3,
      FUNC_LESS_THAN => 4,
      FUNC_LESS_THAN_EQUAL => 5,
      FUNC_MAX => 6);
   for Function_Kind'Size use 64;

   type Condition is
     (COND_ALL,
      COND_ANY,
      COND_MAX);
   for Condition use
     (COND_ALL => 0,
      COND_ANY => 1,
      COND_MAX => 2);
   for Condition'Size use 64;

   --  A new VisualShaderNodeCompare, like VisualShaderNodeCompare.new () in GDScript.
   function Create return VisualShaderNodeCompare'Class;

   procedure Set_Comparison_Type
     (Self       : Godot.VisualShaderNodeCompare.VisualShaderNodeCompare;
      Type_Value : Godot.VisualShaderNodeCompare.ComparisonType);

   function Get_Comparison_Type
     (Self : Godot.VisualShaderNodeCompare.VisualShaderNodeCompare)
     return Godot.VisualShaderNodeCompare.ComparisonType;

   procedure Set_Function
     (Self : Godot.VisualShaderNodeCompare.VisualShaderNodeCompare;
      Func : Godot.VisualShaderNodeCompare.Function_Kind);

   function Get_Function
     (Self : Godot.VisualShaderNodeCompare.VisualShaderNodeCompare)
     return Godot.VisualShaderNodeCompare.Function_Kind;

   procedure Set_Condition
     (Self            : Godot.VisualShaderNodeCompare.VisualShaderNodeCompare;
      Condition_Value : Godot.VisualShaderNodeCompare.Condition);

   function Get_Condition
     (Self : Godot.VisualShaderNodeCompare.VisualShaderNodeCompare) return Godot.VisualShaderNodeCompare.Condition;

   --  Make Extended, an Ada type derived from VisualShaderNodeCompare, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeCompare.VisualShaderNodeCompare with private;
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
      --  the declared type. Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL);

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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.VisualShaderNodeCompare;
