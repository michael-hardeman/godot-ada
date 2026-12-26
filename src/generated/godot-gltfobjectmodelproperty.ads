--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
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

   function Get_Node_Paths (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.GArray;

   function Has_Node_Paths (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Boolean;

   procedure Set_Node_Paths (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty; Node_Paths : Godot.GArray);

   function Get_Object_Model_Type
     (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty)
     return Godot.GLTFObjectModelProperty.GLTFObjectModelType;

   procedure Set_Object_Model_Type
     (Self       : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Type_Value : Godot.GLTFObjectModelProperty.GLTFObjectModelType);

   function Get_Json_Pointers (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.GArray;

   function Has_Json_Pointers (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Boolean;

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
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFObjectModelProperty.GLTFObjectModelProperty with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.GLTFObjectModelProperty;
