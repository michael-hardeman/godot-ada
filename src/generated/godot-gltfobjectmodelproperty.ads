--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.Expression;
limited with Godot.GLTFAccessor;

package Godot.GLTFObjectModelProperty is

   --  Describes how to access a property as defined in the glTF object model.
   --
   --  GLTFObjectModelProperty defines a mapping between a property in the glTF object model and a NodePath in
   --  the Godot scene tree. This can be used to animate properties in a glTF file using the
   --  KHR_animation_pointer extension, or to access them through an engine-agnostic script such as a behavior
   --  graph as defined by the KHR_interactivity extension.
   --  The glTF property is identified by JSON pointer(s) stored in json_pointers, while the Godot property it
   --  maps to is defined by node_paths. In most cases json_pointers and node_paths will each only have one item,
   --  but in some cases a single glTF JSON pointer will map to multiple Godot properties, or a single Godot
   --  property will be mapped to multiple glTF JSON pointers, or it might be a many-to-many relationship.
   --  Expression objects can be used to define conversions between the data, such as when glTF defines an angle
   --  in radians and Godot uses degrees. The object_model_type property defines the type of data stored in the
   --  glTF file as defined by the object model, see GLTFObjectModelType for possible values.
   type GLTFObjectModelProperty is new Godot.RefCounted.RefCounted with null record;

   type GLTFObjectModelType is
      --  Unknown or not set object model type. If the object model type is set to this value, the real type
      --  still needs to be determined.
     (GLTF_OBJECT_MODEL_TYPE_UNKNOWN,
      --  Object model type "bool". Represented in the glTF JSON as a boolean, and encoded in a GLTFAccessor
      --  as "SCALAR". When encoded in an accessor, a value of 0 is false, and any other value is true.
      GLTF_OBJECT_MODEL_TYPE_BOOL,
      --  Object model type "float". Represented in the glTF JSON as a number, and encoded in a GLTFAccessor
      --  as "SCALAR".
      GLTF_OBJECT_MODEL_TYPE_FLOAT,
      --  Object model type "float[]". Represented in the glTF JSON as an array of numbers, and encoded in a
      --  GLTFAccessor as "SCALAR".
      GLTF_OBJECT_MODEL_TYPE_FLOAT_ARRAY,
      --  Object model type "float2". Represented in the glTF JSON as an array of two numbers, and encoded in
      --  a GLTFAccessor as "VEC2".
      GLTF_OBJECT_MODEL_TYPE_FLOAT2,
      --  Object model type "float3". Represented in the glTF JSON as an array of three numbers, and encoded
      --  in a GLTFAccessor as "VEC3".
      GLTF_OBJECT_MODEL_TYPE_FLOAT3,
      --  Object model type "float4". Represented in the glTF JSON as an array of four numbers, and encoded in
      --  a GLTFAccessor as "VEC4".
      GLTF_OBJECT_MODEL_TYPE_FLOAT4,
      --  Object model type "float2x2". Represented in the glTF JSON as an array of four numbers, and encoded
      --  in a GLTFAccessor as "MAT2".
      GLTF_OBJECT_MODEL_TYPE_FLOAT2X2,
      --  Object model type "float3x3". Represented in the glTF JSON as an array of nine numbers, and encoded
      --  in a GLTFAccessor as "MAT3".
      GLTF_OBJECT_MODEL_TYPE_FLOAT3X3,
      --  Object model type "float4x4". Represented in the glTF JSON as an array of sixteen numbers, and
      --  encoded in a GLTFAccessor as "MAT4".
      GLTF_OBJECT_MODEL_TYPE_FLOAT4X4,
      --  Object model type "int". Represented in the glTF JSON as a number, and encoded in a GLTFAccessor as
      --  "SCALAR". The range of values is limited to signed integers. For KHR_interactivity, only 32-bit
      --  integers are supported.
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

   --  Appends a NodePath to node_paths. This can be used by GLTFDocumentExtension classes to define how a glTF
   --  object model property maps to a Godot property, or multiple Godot properties. Prefer using
   --  Append_Path_To_Property for simple cases. Be sure to also call Set_Types once (the order does not matter).
   procedure Append_Node_Path
     (Self      : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Node_Path : Godot.NodePath);

   --  High-level wrapper over Append_Node_Path that handles the most common cases. It constructs a new NodePath
   --  using Node_Path as a base and appends Prop_Name to the subpath. Be sure to also call Set_Types once (the
   --  order does not matter).
   procedure Append_Path_To_Property
     (Self      : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Node_Path : Godot.NodePath;
      Prop_Name : Godot.StringName);

   --  The GLTF accessor type associated with this property's object_model_type. See GLTFAccessor.accessor_type
   --  for possible values, and see GLTFObjectModelType for how the object model type maps to accessor types.
   function Get_Accessor_Type
     (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.GLTFAccessor.GLTFAccessorType;

   --  If set, this Expression will be used to convert the property value from the glTF object model to the value
   --  expected by the Godot property. This is useful when the glTF object model uses a different unit system, or
   --  when the data needs to be transformed in some way. If null, the value will be copied as-is.
   function Get_Gltf_To_Godot_Expression
     (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.Expression.Expression'Class;

   --  If set, this Expression will be used to convert the property value from the glTF object model to the value
   --  expected by the Godot property. This is useful when the glTF object model uses a different unit system, or
   --  when the data needs to be transformed in some way. If null, the value will be copied as-is.
   procedure Set_Gltf_To_Godot_Expression
     (Self               : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Gltf_To_Godot_Expr : Godot.Expression.Expression'Class);

   --  If set, this Expression will be used to convert the property value from the Godot property to the value
   --  expected by the glTF object model. This is useful when the glTF object model uses a different unit system,
   --  or when the data needs to be transformed in some way. If null, the value will be copied as-is.
   function Get_Godot_To_Gltf_Expression
     (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.Expression.Expression'Class;

   --  If set, this Expression will be used to convert the property value from the Godot property to the value
   --  expected by the glTF object model. This is useful when the glTF object model uses a different unit system,
   --  or when the data needs to be transformed in some way. If null, the value will be copied as-is.
   procedure Set_Godot_To_Gltf_Expression
     (Self               : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Godot_To_Gltf_Expr : Godot.Expression.Expression'Class);

   --  An array of NodePaths that point to a property, or multiple properties, in the Godot scene tree. On
   --  import, this will either be set by GLTFDocument, or by a GLTFDocumentExtension class. For simple cases,
   --  use Append_Path_To_Property to add properties to this array.
   --  In most cases node_paths will only have one item, but in some cases a single glTF JSON pointer will map to
   --  multiple Godot properties. For example, a GLTFCamera or GLTFLight used on multiple glTF nodes will be
   --  represented by multiple Godot nodes.
   --  Godot types: the result is Array[NodePath].
   function Get_Node_Paths (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.GArray;

   --  Returns true if node_paths is not empty. This is used during import to determine if a
   --  GLTFObjectModelProperty can handle converting a glTF object model property to a Godot property.
   function Has_Node_Paths (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Boolean;

   --  An array of NodePaths that point to a property, or multiple properties, in the Godot scene tree. On
   --  import, this will either be set by GLTFDocument, or by a GLTFDocumentExtension class. For simple cases,
   --  use Append_Path_To_Property to add properties to this array.
   --  In most cases node_paths will only have one item, but in some cases a single glTF JSON pointer will map to
   --  multiple Godot properties. For example, a GLTFCamera or GLTFLight used on multiple glTF nodes will be
   --  represented by multiple Godot nodes.
   --  Godot types: Node_Paths is Array[NodePath].
   procedure Set_Node_Paths (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty; Node_Paths : Godot.GArray);

   --  The type of data stored in the glTF file as defined by the object model. This is a superset of the
   --  available accessor types, and determines the accessor type.
   function Get_Object_Model_Type
     (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty)
     return Godot.GLTFObjectModelProperty.GLTFObjectModelType;

   --  The type of data stored in the glTF file as defined by the object model. This is a superset of the
   --  available accessor types, and determines the accessor type.
   procedure Set_Object_Model_Type
     (Self       : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Type_Value : Godot.GLTFObjectModelProperty.GLTFObjectModelType);

   --  The glTF object model JSON pointers used to identify the property in the glTF object model. In most cases,
   --  there will be only one item in this array, but specific cases may require multiple pointers. The items are
   --  themselves arrays which represent the JSON pointer split into its components.
   --  Godot types: the result is Array[PackedStringArray].
   function Get_Json_Pointers (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.GArray;

   --  Returns true if json_pointers is not empty. This is used during export to determine if a
   --  GLTFObjectModelProperty can handle converting a Godot property to a glTF object model property.
   function Has_Json_Pointers (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Boolean;

   --  The glTF object model JSON pointers used to identify the property in the glTF object model. In most cases,
   --  there will be only one item in this array, but specific cases may require multiple pointers. The items are
   --  themselves arrays which represent the JSON pointer split into its components.
   --  Godot types: Json_Pointers is Array[PackedStringArray].
   procedure Set_Json_Pointers
     (Self          : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Json_Pointers : Godot.GArray);

   --  The type of data stored in the Godot property. This is the type of the property that the node_paths point
   --  to.
   function Get_Variant_Type (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.Variant_Type;

   --  The type of data stored in the Godot property. This is the type of the property that the node_paths point
   --  to.
   procedure Set_Variant_Type
     (Self               : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Variant_Type_Value : Godot.Variant_Type);

   --  Sets the variant_type and object_model_type properties. This is a convenience method to set both
   --  properties at once, since they are almost always known at the same time. This method should be called
   --  once. Calling it again with the same values will have no effect.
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
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "GLTFObjectModelProperty", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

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
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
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
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.GLTFObjectModelProperty;
