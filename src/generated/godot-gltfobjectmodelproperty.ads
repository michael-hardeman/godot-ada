--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.Expression;
limited with Godot.GLTFAccessor;

package Godot.GLTFObjectModelProperty is

   type GLTFObjectModelProperty is new Godot.RefCounted.RefCounted with null record;

   type GLTFObjectModelType is
     (GLTF_OBJECT_MODEL_TYPE_UNKNOWN,
      GLTF_OBJECT_MODEL_TYPE_BOOL,
      GLTF_OBJECT_MODEL_TYPE_FLOAT,
      GLTF_OBJECT_MODEL_TYPE_FLOAT_ARRAY,
      GLTF_OBJECT_MODEL_TYPE_FLOAT2,
      GLTF_OBJECT_MODEL_TYPE_FLOAT3,
      GLTF_OBJECT_MODEL_TYPE_FLOAT4,
      GLTF_OBJECT_MODEL_TYPE_FLOAT2X2,
      GLTF_OBJECT_MODEL_TYPE_FLOAT3X3,
      GLTF_OBJECT_MODEL_TYPE_FLOAT4X4,
      GLTF_OBJECT_MODEL_TYPE_INT);
   for GLTFObjectModelType use
     (GLTF_OBJECT_MODEL_TYPE_UNKNOWN => 0,
      GLTF_OBJECT_MODEL_TYPE_BOOL => 1,
      GLTF_OBJECT_MODEL_TYPE_FLOAT => 2,
      GLTF_OBJECT_MODEL_TYPE_FLOAT_ARRAY => 3,
      GLTF_OBJECT_MODEL_TYPE_FLOAT2 => 4,
      GLTF_OBJECT_MODEL_TYPE_FLOAT3 => 5,
      GLTF_OBJECT_MODEL_TYPE_FLOAT4 => 6,
      GLTF_OBJECT_MODEL_TYPE_FLOAT2X2 => 7,
      GLTF_OBJECT_MODEL_TYPE_FLOAT3X3 => 8,
      GLTF_OBJECT_MODEL_TYPE_FLOAT4X4 => 9,
      GLTF_OBJECT_MODEL_TYPE_INT => 10);
   for GLTFObjectModelType'Size use 64;

   --  A new GLTFObjectModelProperty, like GLTFObjectModelProperty.new () in GDScript.
   function Create return GLTFObjectModelProperty'Class;

   procedure Append_Node_Path
     (Self      : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Node_Path : Godot.NodePath);

   procedure Append_Path_To_Property
     (Self      : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Node_Path : Godot.NodePath;
      Prop_Name : Godot.StringName);

   function Get_Accessor_Type
     (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.GLTFAccessor.GLTFAccessorType;

   function Get_Gltf_To_Godot_Expression
     (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.Expression.Expression'Class;

   procedure Set_Gltf_To_Godot_Expression
     (Self               : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Gltf_To_Godot_Expr : Godot.Expression.Expression'Class);

   function Get_Godot_To_Gltf_Expression
     (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.Expression.Expression'Class;

   procedure Set_Godot_To_Gltf_Expression
     (Self               : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Godot_To_Gltf_Expr : Godot.Expression.Expression'Class);

   --  Godot types: the result is Array[NodePath].
   function Get_Node_Paths (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.GArray;

   function Has_Node_Paths (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Boolean;

   --  Godot types: Node_Paths is Array[NodePath].
   procedure Set_Node_Paths (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty; Node_Paths : Godot.GArray);

   function Get_Object_Model_Type
     (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty)
     return Godot.GLTFObjectModelProperty.GLTFObjectModelType;

   procedure Set_Object_Model_Type
     (Self       : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Type_Value : Godot.GLTFObjectModelProperty.GLTFObjectModelType);

   --  Godot types: the result is Array[PackedStringArray].
   function Get_Json_Pointers (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.GArray;

   function Has_Json_Pointers (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Boolean;

   --  Godot types: Json_Pointers is Array[PackedStringArray].
   procedure Set_Json_Pointers
     (Self          : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Json_Pointers : Godot.GArray);

   function Get_Variant_Type (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.Variant_Type;

   procedure Set_Variant_Type
     (Self               : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Variant_Type_Value : Godot.Variant_Type);

   procedure Set_Types
     (Self               : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Variant_Type_Value : Godot.Variant_Type;
      Obj_Model_Type     : Godot.GLTFObjectModelProperty.GLTFObjectModelType);

   --  Make Extended, an Ada type derived from GLTFObjectModelProperty, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFObjectModelProperty.GLTFObjectModelProperty with private;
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

end Godot.GLTFObjectModelProperty;
