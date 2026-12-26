--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Expression;
with Godot.GLTFAccessor;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.GLTFObjectModelProperty is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GLTFObjectModelProperty'Class is
   begin
      return GLTFObjectModelProperty'Class (Runtime.Construct_Object ("GLTFObjectModelProperty",
        GLTFObjectModelProperty'Tag, Counted => True));
   end Create;

   Append_Node_Path_Bind : Runtime.Method_Cache;

   procedure Append_Node_Path
     (Self      : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Node_Path : Godot.NodePath) is
   begin
      Runtime.Call (Append_Node_Path_Bind, "GLTFObjectModelProperty", "append_node_path", 1348162250,
         Godot.Handle (Self), [Node_Path.Value.Native'Address], System.Null_Address);
   end Append_Node_Path;

   Append_Path_To_Property_Bind : Runtime.Method_Cache;

   procedure Append_Path_To_Property
     (Self      : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Node_Path : Godot.NodePath;
      Prop_Name : Godot.StringName) is
   begin
      Runtime.Call (Append_Path_To_Property_Bind, "GLTFObjectModelProperty", "append_path_to_property", 1331931644,
         Godot.Handle (Self), [Node_Path.Value.Native'Address, Prop_Name.Value.Native'Address], System.Null_Address);
   end Append_Path_To_Property;

   Get_Accessor_Type_Bind : Runtime.Method_Cache;

   function Get_Accessor_Type
     (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.GLTFAccessor.GLTFAccessorType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Accessor_Type_Bind, "GLTFObjectModelProperty", "get_accessor_type", 1998183368,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GLTFAccessor.GLTFAccessorType'Enum_Val (Result);
   end Get_Accessor_Type;

   Get_Gltf_To_Godot_Expression_Bind : Runtime.Method_Cache;

   function Get_Gltf_To_Godot_Expression
     (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.Expression.Expression'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Gltf_To_Godot_Expression_Bind, "GLTFObjectModelProperty", "get_gltf_to_godot_expression",
         2240072449, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Expression.Expression'Class (Runtime.Wrap (Result, Godot.Expression.Expression'Tag,
         Counted => True, Owned => True));
   end Get_Gltf_To_Godot_Expression;

   Set_Gltf_To_Godot_Expression_Bind : Runtime.Method_Cache;

   procedure Set_Gltf_To_Godot_Expression
     (Self               : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Gltf_To_Godot_Expr : Godot.Expression.Expression'Class) is
      Gltf_To_Godot_Expr_Argument : aliased constant System.Address := Godot.Handle (Gltf_To_Godot_Expr);
   begin
      Runtime.Call (Set_Gltf_To_Godot_Expression_Bind, "GLTFObjectModelProperty", "set_gltf_to_godot_expression",
         1815845073, Godot.Handle (Self), [Gltf_To_Godot_Expr_Argument'Address], System.Null_Address);
   end Set_Gltf_To_Godot_Expression;

   Get_Godot_To_Gltf_Expression_Bind : Runtime.Method_Cache;

   function Get_Godot_To_Gltf_Expression
     (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.Expression.Expression'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Godot_To_Gltf_Expression_Bind, "GLTFObjectModelProperty", "get_godot_to_gltf_expression",
         2240072449, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Expression.Expression'Class (Runtime.Wrap (Result, Godot.Expression.Expression'Tag,
         Counted => True, Owned => True));
   end Get_Godot_To_Gltf_Expression;

   Set_Godot_To_Gltf_Expression_Bind : Runtime.Method_Cache;

   procedure Set_Godot_To_Gltf_Expression
     (Self               : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Godot_To_Gltf_Expr : Godot.Expression.Expression'Class) is
      Godot_To_Gltf_Expr_Argument : aliased constant System.Address := Godot.Handle (Godot_To_Gltf_Expr);
   begin
      Runtime.Call (Set_Godot_To_Gltf_Expression_Bind, "GLTFObjectModelProperty", "set_godot_to_gltf_expression",
         1815845073, Godot.Handle (Self), [Godot_To_Gltf_Expr_Argument'Address], System.Null_Address);
   end Set_Godot_To_Gltf_Expression;

   Get_Node_Paths_Bind : Runtime.Method_Cache;

   function Get_Node_Paths (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Node_Paths_Bind, "GLTFObjectModelProperty", "get_node_paths", 3995934104, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Node_Paths;

   Has_Node_Paths_Bind : Runtime.Method_Cache;

   function Has_Node_Paths (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Node_Paths_Bind, "GLTFObjectModelProperty", "has_node_paths", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Node_Paths;

   Set_Node_Paths_Bind : Runtime.Method_Cache;

   procedure Set_Node_Paths (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty; Node_Paths : Godot.GArray) is
   begin
      Runtime.Call (Set_Node_Paths_Bind, "GLTFObjectModelProperty", "set_node_paths", 381264803, Godot.Handle (Self),
         [Node_Paths.Value.Native'Address], System.Null_Address);
   end Set_Node_Paths;

   Get_Object_Model_Type_Bind : Runtime.Method_Cache;

   function Get_Object_Model_Type
     (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty)
     return Godot.GLTFObjectModelProperty.GLTFObjectModelType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Object_Model_Type_Bind, "GLTFObjectModelProperty", "get_object_model_type", 1094778507,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GLTFObjectModelProperty.GLTFObjectModelType'Enum_Val (Result);
   end Get_Object_Model_Type;

   Set_Object_Model_Type_Bind : Runtime.Method_Cache;

   procedure Set_Object_Model_Type
     (Self       : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Type_Value : Godot.GLTFObjectModelProperty.GLTFObjectModelType) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.GLTFObjectModelProperty.GLTFObjectModelType'Enum_Rep (Type_Value);
   begin
      Runtime.Call (Set_Object_Model_Type_Bind, "GLTFObjectModelProperty", "set_object_model_type", 4108684086,
         Godot.Handle (Self), [Type_Value_Argument'Address], System.Null_Address);
   end Set_Object_Model_Type;

   Get_Json_Pointers_Bind : Runtime.Method_Cache;

   function Get_Json_Pointers (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Json_Pointers_Bind, "GLTFObjectModelProperty", "get_json_pointers", 3995934104,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Json_Pointers;

   Has_Json_Pointers_Bind : Runtime.Method_Cache;

   function Has_Json_Pointers (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Json_Pointers_Bind, "GLTFObjectModelProperty", "has_json_pointers", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Json_Pointers;

   Set_Json_Pointers_Bind : Runtime.Method_Cache;

   procedure Set_Json_Pointers
     (Self          : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Json_Pointers : Godot.GArray) is
   begin
      Runtime.Call (Set_Json_Pointers_Bind, "GLTFObjectModelProperty", "set_json_pointers", 381264803,
         Godot.Handle (Self), [Json_Pointers.Value.Native'Address], System.Null_Address);
   end Set_Json_Pointers;

   Get_Variant_Type_Bind : Runtime.Method_Cache;

   function Get_Variant_Type (Self : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty) return Godot.Variant_Type is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Variant_Type_Bind, "GLTFObjectModelProperty", "get_variant_type", 3416842102,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Variant_Type'Enum_Val (Result);
   end Get_Variant_Type;

   Set_Variant_Type_Bind : Runtime.Method_Cache;

   procedure Set_Variant_Type
     (Self               : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Variant_Type_Value : Godot.Variant_Type) is
      Variant_Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Variant_Type'Enum_Rep (Variant_Type_Value);
   begin
      Runtime.Call (Set_Variant_Type_Bind, "GLTFObjectModelProperty", "set_variant_type", 2887708385,
         Godot.Handle (Self), [Variant_Type_Value_Argument'Address], System.Null_Address);
   end Set_Variant_Type;

   Set_Types_Bind : Runtime.Method_Cache;

   procedure Set_Types
     (Self               : Godot.GLTFObjectModelProperty.GLTFObjectModelProperty;
      Variant_Type_Value : Godot.Variant_Type;
      Obj_Model_Type     : Godot.GLTFObjectModelProperty.GLTFObjectModelType) is
      Variant_Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Variant_Type'Enum_Rep (Variant_Type_Value);
      Obj_Model_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.GLTFObjectModelProperty.GLTFObjectModelType'Enum_Rep (Obj_Model_Type);
   begin
      Runtime.Call (Set_Types_Bind, "GLTFObjectModelProperty", "set_types", 4150728237, Godot.Handle (Self),
         [Variant_Type_Value_Argument'Address, Obj_Model_Type_Argument'Address], System.Null_Address);
   end Set_Types;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "GLTFObjectModelProperty", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("GLTFObjectModelProperty", Godot.GLTFObjectModelProperty.GLTFObjectModelProperty'Tag,
        Make'Access);
   end Register;

begin
   Register;
end Godot.GLTFObjectModelProperty;
