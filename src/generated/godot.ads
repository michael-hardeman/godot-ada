--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Ada.Finalization;
with Interfaces;
with System;

--  Godot's built-in types, as GDScript has them: Vector2, Color, GString, GArray, Dictionary, Variant...
--  Engine classes are in child packages named after the class: Godot.Node, Godot.Node2D, Godot.Input...
--
--  Names: types keep Godot's spelling (Vector2i, Transform2D). Godot's String, Array and Range are GString, GArray and
--  GRange, since Ada already uses those names. Methods and parameters are Ada style: get_node is Get_Node.
--  Godot's int is Long_Long_Integer and float is Long_Float, unless the API says the value is 32-bit.
--
--  Values of the types with storage in the engine (GString, GArray, Dictionary, Variant...) can only exist while
--  the engine has your library loaded: declare them in subprograms and records, never at library level.
package Godot is

   --  Every engine object is a Wrapper: a reference to an object that lives in the engine. Copying a wrapper copies
   --  the reference, not the object. A wrapper of a RefCounted object (a Resource, for example) keeps it alive.
   type Wrapper is abstract tagged private;

   --  A default-initialized wrapper refers to no object. Pass one where Godot accepts null.
   function Is_Null (Item : Wrapper'Class) return Boolean;

   --  The engine object, for calls through Godot.Thin. Item keeps it alive while you use it.
   function Handle (Item : Wrapper'Class) return System.Address;

   --  The engine refused or could not do what was asked; the message says what.
   Godot_Error : exception;

   ---------------
   -- Built-ins --
   ---------------

   REAL_IS_DOUBLE : constant Boolean := False;

   type GString is private with String_Literal => GString_Literal;

   type Vector2 is record
      X : Float;
      Y : Float;
   end record
     with Convention => C;

   type Vector2i is record
      X : Integer;
      Y : Integer;
   end record
     with Convention => C;

   type Rect2 is record
      Position : Godot.Vector2;
      Size     : Godot.Vector2;
   end record
     with Convention => C;

   type Rect2i is record
      Position : Godot.Vector2i;
      Size     : Godot.Vector2i;
   end record
     with Convention => C;

   type Vector3 is record
      X : Float;
      Y : Float;
      Z : Float;
   end record
     with Convention => C;

   type Vector3i is record
      X : Integer;
      Y : Integer;
      Z : Integer;
   end record
     with Convention => C;

   type Transform2D is record
      X      : Godot.Vector2;
      Y      : Godot.Vector2;
      Origin : Godot.Vector2;
   end record
     with Convention => C;

   type Vector4 is record
      X : Float;
      Y : Float;
      Z : Float;
      W : Float;
   end record
     with Convention => C;

   type Vector4i is record
      X : Integer;
      Y : Integer;
      Z : Integer;
      W : Integer;
   end record
     with Convention => C;

   type Plane is record
      Normal : Godot.Vector3;
      D      : Float;
   end record
     with Convention => C;

   type Quaternion is record
      X : Float;
      Y : Float;
      Z : Float;
      W : Float;
   end record
     with Convention => C;

   type AABB is record
      Position : Godot.Vector3;
      Size     : Godot.Vector3;
   end record
     with Convention => C;

   type Basis is record
      X : Godot.Vector3;
      Y : Godot.Vector3;
      Z : Godot.Vector3;
   end record
     with Convention => C;

   type Transform3D is record
      Basis  : Godot.Basis;
      Origin : Godot.Vector3;
   end record
     with Convention => C;

   type Projection is record
      X : Godot.Vector4;
      Y : Godot.Vector4;
      Z : Godot.Vector4;
      W : Godot.Vector4;
   end record
     with Convention => C;

   type Color is record
      R : Float;
      G : Float;
      B : Float;
      A : Float;
   end record
     with Convention => C;

   type StringName is private with String_Literal => StringName_Literal;

   type NodePath is private with String_Literal => NodePath_Literal;

   type RID is private;

   type Callable is private;

   type Signal is private;

   type Dictionary is private;

   type GArray is private;

   type PackedByteArray is private;

   type PackedInt32Array is private;

   type PackedInt64Array is private;

   type PackedFloat32Array is private;

   type PackedFloat64Array is private;

   type PackedStringArray is private;

   type PackedVector2Array is private;

   type PackedVector3Array is private;

   type PackedColorArray is private;

   type PackedVector4Array is private;

   --  Any Godot value. Literals convert to it directly: Result := "done"; Arguments => [1, 2.5, "x"].
   --  To_Variant ("x") is ambiguous, since GString, StringName, NodePath and Variant all take string
   --  literals: write the literal alone, or To_Variant (String'("x")).
   type Variant is private
     with Integer_Literal => Variant_Integer_Literal,
          Real_Literal    => Variant_Real_Literal,
          String_Literal  => Variant_String_Literal;

   type Variant_Array is array (Positive range <>) of Variant;

   --  The nil Variant, and no Variants.
   NIL         : constant Variant;
   NO_VARIANTS : constant Variant_Array;

   --  Literals: "text" is a GString, StringName, NodePath or Variant wherever one is expected, and 7 or
   --  1.5 is a Variant: Get_Node ("Player"), Emit_Signal ("hit", [7, "sword"]). Text is UTF-8 Godot-side.
   function GString_Literal (Text : Wide_Wide_String) return GString;
   function StringName_Literal (Text : Wide_Wide_String) return StringName;
   function NodePath_Literal (Text : Wide_Wide_String) return NodePath;
   function Variant_Integer_Literal (Text : Standard.String) return Variant;
   function Variant_Real_Literal (Text : Standard.String) return Variant;
   function Variant_String_Literal (Text : Wide_Wide_String) return Variant;

   type Vector2_Axis is
     (AXIS_X,
      AXIS_Y);
   for Vector2_Axis use
     (AXIS_X => 0,
      AXIS_Y => 1);
   for Vector2_Axis'Size use 64;

   type Vector2i_Axis is
     (AXIS_X,
      AXIS_Y);
   for Vector2i_Axis use
     (AXIS_X => 0,
      AXIS_Y => 1);
   for Vector2i_Axis'Size use 64;

   type Vector3_Axis is
     (AXIS_X,
      AXIS_Y,
      AXIS_Z);
   for Vector3_Axis use
     (AXIS_X => 0,
      AXIS_Y => 1,
      AXIS_Z => 2);
   for Vector3_Axis'Size use 64;

   type Vector3i_Axis is
     (AXIS_X,
      AXIS_Y,
      AXIS_Z);
   for Vector3i_Axis use
     (AXIS_X => 0,
      AXIS_Y => 1,
      AXIS_Z => 2);
   for Vector3i_Axis'Size use 64;

   type Vector4_Axis is
     (AXIS_X,
      AXIS_Y,
      AXIS_Z,
      AXIS_W);
   for Vector4_Axis use
     (AXIS_X => 0,
      AXIS_Y => 1,
      AXIS_Z => 2,
      AXIS_W => 3);
   for Vector4_Axis'Size use 64;

   type Vector4i_Axis is
     (AXIS_X,
      AXIS_Y,
      AXIS_Z,
      AXIS_W);
   for Vector4i_Axis use
     (AXIS_X => 0,
      AXIS_Y => 1,
      AXIS_Z => 2,
      AXIS_W => 3);
   for Vector4i_Axis'Size use 64;

   type Projection_Planes is
     (PLANE_NEAR,
      PLANE_FAR,
      PLANE_LEFT,
      PLANE_TOP,
      PLANE_RIGHT,
      PLANE_BOTTOM);
   for Projection_Planes use
     (PLANE_NEAR => 0,
      PLANE_FAR => 1,
      PLANE_LEFT => 2,
      PLANE_TOP => 3,
      PLANE_RIGHT => 4,
      PLANE_BOTTOM => 5);
   for Projection_Planes'Size use 64;

   type Variant_Type is
     (TYPE_NIL,
      TYPE_BOOL,
      TYPE_INT,
      TYPE_FLOAT,
      TYPE_STRING,
      TYPE_VECTOR2,
      TYPE_VECTOR2I,
      TYPE_RECT2,
      TYPE_RECT2I,
      TYPE_VECTOR3,
      TYPE_VECTOR3I,
      TYPE_TRANSFORM2D,
      TYPE_VECTOR4,
      TYPE_VECTOR4I,
      TYPE_PLANE,
      TYPE_QUATERNION,
      TYPE_AABB,
      TYPE_BASIS,
      TYPE_TRANSFORM3D,
      TYPE_PROJECTION,
      TYPE_COLOR,
      TYPE_STRING_NAME,
      TYPE_NODE_PATH,
      TYPE_RID,
      TYPE_OBJECT,
      TYPE_CALLABLE,
      TYPE_SIGNAL,
      TYPE_DICTIONARY,
      TYPE_ARRAY,
      TYPE_PACKED_BYTE_ARRAY,
      TYPE_PACKED_INT32_ARRAY,
      TYPE_PACKED_INT64_ARRAY,
      TYPE_PACKED_FLOAT32_ARRAY,
      TYPE_PACKED_FLOAT64_ARRAY,
      TYPE_PACKED_STRING_ARRAY,
      TYPE_PACKED_VECTOR2_ARRAY,
      TYPE_PACKED_VECTOR3_ARRAY,
      TYPE_PACKED_COLOR_ARRAY,
      TYPE_PACKED_VECTOR4_ARRAY,
      TYPE_MAX);
   for Variant_Type use
     (TYPE_NIL => 0,
      TYPE_BOOL => 1,
      TYPE_INT => 2,
      TYPE_FLOAT => 3,
      TYPE_STRING => 4,
      TYPE_VECTOR2 => 5,
      TYPE_VECTOR2I => 6,
      TYPE_RECT2 => 7,
      TYPE_RECT2I => 8,
      TYPE_VECTOR3 => 9,
      TYPE_VECTOR3I => 10,
      TYPE_TRANSFORM2D => 11,
      TYPE_VECTOR4 => 12,
      TYPE_VECTOR4I => 13,
      TYPE_PLANE => 14,
      TYPE_QUATERNION => 15,
      TYPE_AABB => 16,
      TYPE_BASIS => 17,
      TYPE_TRANSFORM3D => 18,
      TYPE_PROJECTION => 19,
      TYPE_COLOR => 20,
      TYPE_STRING_NAME => 21,
      TYPE_NODE_PATH => 22,
      TYPE_RID => 23,
      TYPE_OBJECT => 24,
      TYPE_CALLABLE => 25,
      TYPE_SIGNAL => 26,
      TYPE_DICTIONARY => 27,
      TYPE_ARRAY => 28,
      TYPE_PACKED_BYTE_ARRAY => 29,
      TYPE_PACKED_INT32_ARRAY => 30,
      TYPE_PACKED_INT64_ARRAY => 31,
      TYPE_PACKED_FLOAT32_ARRAY => 32,
      TYPE_PACKED_FLOAT64_ARRAY => 33,
      TYPE_PACKED_STRING_ARRAY => 34,
      TYPE_PACKED_VECTOR2_ARRAY => 35,
      TYPE_PACKED_VECTOR3_ARRAY => 36,
      TYPE_PACKED_COLOR_ARRAY => 37,
      TYPE_PACKED_VECTOR4_ARRAY => 38,
      TYPE_MAX => 39);
   for Variant_Type'Size use 64;

   type Variant_Operator is
     (OP_EQUAL,
      OP_NOT_EQUAL,
      OP_LESS,
      OP_LESS_EQUAL,
      OP_GREATER,
      OP_GREATER_EQUAL,
      OP_ADD,
      OP_SUBTRACT,
      OP_MULTIPLY,
      OP_DIVIDE,
      OP_NEGATE,
      OP_POSITIVE,
      OP_MODULE,
      OP_POWER,
      OP_SHIFT_LEFT,
      OP_SHIFT_RIGHT,
      OP_BIT_AND,
      OP_BIT_OR,
      OP_BIT_XOR,
      OP_BIT_NEGATE,
      OP_AND,
      OP_OR,
      OP_XOR,
      OP_NOT,
      OP_IN,
      OP_MAX);
   for Variant_Operator use
     (OP_EQUAL => 0,
      OP_NOT_EQUAL => 1,
      OP_LESS => 2,
      OP_LESS_EQUAL => 3,
      OP_GREATER => 4,
      OP_GREATER_EQUAL => 5,
      OP_ADD => 6,
      OP_SUBTRACT => 7,
      OP_MULTIPLY => 8,
      OP_DIVIDE => 9,
      OP_NEGATE => 10,
      OP_POSITIVE => 11,
      OP_MODULE => 12,
      OP_POWER => 13,
      OP_SHIFT_LEFT => 14,
      OP_SHIFT_RIGHT => 15,
      OP_BIT_AND => 16,
      OP_BIT_OR => 17,
      OP_BIT_XOR => 18,
      OP_BIT_NEGATE => 19,
      OP_AND => 20,
      OP_OR => 21,
      OP_XOR => 22,
      OP_NOT => 23,
      OP_IN => 24,
      OP_MAX => 25);
   for Variant_Operator'Size use 64;

   --  The opaque built-ins start out empty. Empty is a fresh empty value of any of them.
   function Empty return GString;
   function Empty return StringName;
   function Empty return NodePath;
   function Empty return RID;
   function Empty return Callable;
   function Empty return Signal;
   function Empty return Dictionary;
   function Empty return GArray;
   function Empty return PackedByteArray;
   function Empty return PackedInt32Array;
   function Empty return PackedInt64Array;
   function Empty return PackedFloat32Array;
   function Empty return PackedFloat64Array;
   function Empty return PackedStringArray;
   function Empty return PackedVector2Array;
   function Empty return PackedVector3Array;
   function Empty return PackedColorArray;
   function Empty return PackedVector4Array;

   --  The address of Item's first element, for reading or writing all of it at once: overlay an Ada array of
   --  Size (Item) elements (X : My_Array (1 .. N) with Import, Address => Data (Item)). Item gets storage of
   --  its own first (Godot shares packed arrays until one is written). The address is valid until Item is
   --  resized, assigned or finalized. Godot_Error if Item is empty.
   function Data (Item : in out PackedByteArray) return System.Address;
   function Data (Item : in out PackedInt32Array) return System.Address;
   function Data (Item : in out PackedInt64Array) return System.Address;
   function Data (Item : in out PackedFloat32Array) return System.Address;
   function Data (Item : in out PackedFloat64Array) return System.Address;
   function Data (Item : in out PackedVector2Array) return System.Address;
   function Data (Item : in out PackedVector3Array) return System.Address;
   function Data (Item : in out PackedVector4Array) return System.Address;
   function Data (Item : in out PackedColorArray) return System.Address;

   --  Text. Ada strings are taken as UTF-8.
   function "+" (Text : Standard.String) return GString;
   function "+" (Text : Standard.String) return StringName;
   function "+" (Text : Standard.String) return NodePath;
   function To_String (Text : GString) return Standard.String;
   function To_String (Text : StringName) return Standard.String;
   function To_String (Text : NodePath) return Standard.String;

   --  Variants.
   function Get_Type (Item : Variant) return Variant_Type;
   function To_Variant (Item : Boolean) return Variant;
   function To_Variant (Item : Long_Long_Integer) return Variant;
   function To_Variant (Item : Long_Float) return Variant;
   function To_Variant (Item : Standard.String) return Variant;
   function To_Variant (Item : Wrapper'Class) return Variant;
   function To_Boolean (Item : Variant) return Boolean;
   function To_Integer (Item : Variant) return Long_Long_Integer;
   function To_Float (Item : Variant) return Long_Float;
   --  The engine object a Variant holds, in the Ada type of its class. Godot_Error unless it holds one.
   function To_Object (Item : Variant) return Wrapper'Class;
   function To_Variant (Item : GString) return Variant;
   function To_GString (Item : Variant) return GString;
   function To_Variant (Item : Vector2) return Variant;
   function To_Vector2 (Item : Variant) return Vector2;
   function To_Variant (Item : Vector2i) return Variant;
   function To_Vector2i (Item : Variant) return Vector2i;
   function To_Variant (Item : Rect2) return Variant;
   function To_Rect2 (Item : Variant) return Rect2;
   function To_Variant (Item : Rect2i) return Variant;
   function To_Rect2i (Item : Variant) return Rect2i;
   function To_Variant (Item : Vector3) return Variant;
   function To_Vector3 (Item : Variant) return Vector3;
   function To_Variant (Item : Vector3i) return Variant;
   function To_Vector3i (Item : Variant) return Vector3i;
   function To_Variant (Item : Transform2D) return Variant;
   function To_Transform2D (Item : Variant) return Transform2D;
   function To_Variant (Item : Vector4) return Variant;
   function To_Vector4 (Item : Variant) return Vector4;
   function To_Variant (Item : Vector4i) return Variant;
   function To_Vector4i (Item : Variant) return Vector4i;
   function To_Variant (Item : Plane) return Variant;
   function To_Plane (Item : Variant) return Plane;
   function To_Variant (Item : Quaternion) return Variant;
   function To_Quaternion (Item : Variant) return Quaternion;
   function To_Variant (Item : AABB) return Variant;
   function To_AABB (Item : Variant) return AABB;
   function To_Variant (Item : Basis) return Variant;
   function To_Basis (Item : Variant) return Basis;
   function To_Variant (Item : Transform3D) return Variant;
   function To_Transform3D (Item : Variant) return Transform3D;
   function To_Variant (Item : Projection) return Variant;
   function To_Projection (Item : Variant) return Projection;
   function To_Variant (Item : Color) return Variant;
   function To_Color (Item : Variant) return Color;
   function To_Variant (Item : StringName) return Variant;
   function To_StringName (Item : Variant) return StringName;
   function To_Variant (Item : NodePath) return Variant;
   function To_NodePath (Item : Variant) return NodePath;
   function To_Variant (Item : RID) return Variant;
   function To_RID (Item : Variant) return RID;
   function To_Variant (Item : Callable) return Variant;
   function To_Callable (Item : Variant) return Callable;
   function To_Variant (Item : Signal) return Variant;
   function To_Signal (Item : Variant) return Signal;
   function To_Variant (Item : Dictionary) return Variant;
   function To_Dictionary (Item : Variant) return Dictionary;
   function To_Variant (Item : GArray) return Variant;
   function To_GArray (Item : Variant) return GArray;
   function To_Variant (Item : PackedByteArray) return Variant;
   function To_PackedByteArray (Item : Variant) return PackedByteArray;
   function To_Variant (Item : PackedInt32Array) return Variant;
   function To_PackedInt32Array (Item : Variant) return PackedInt32Array;
   function To_Variant (Item : PackedInt64Array) return Variant;
   function To_PackedInt64Array (Item : Variant) return PackedInt64Array;
   function To_Variant (Item : PackedFloat32Array) return Variant;
   function To_PackedFloat32Array (Item : Variant) return PackedFloat32Array;
   function To_Variant (Item : PackedFloat64Array) return Variant;
   function To_PackedFloat64Array (Item : Variant) return PackedFloat64Array;
   function To_Variant (Item : PackedStringArray) return Variant;
   function To_PackedStringArray (Item : Variant) return PackedStringArray;
   function To_Variant (Item : PackedVector2Array) return Variant;
   function To_PackedVector2Array (Item : Variant) return PackedVector2Array;
   function To_Variant (Item : PackedVector3Array) return Variant;
   function To_PackedVector3Array (Item : Variant) return PackedVector3Array;
   function To_Variant (Item : PackedColorArray) return Variant;
   function To_PackedColorArray (Item : Variant) return PackedColorArray;
   function To_Variant (Item : PackedVector4Array) return Variant;
   function To_PackedVector4Array (Item : Variant) return PackedVector4Array;

   --  The To_ conversions above under one name, for generics: X : Vector2 := From_Variant (V).
   function From_Variant (Item : Variant) return GString renames To_GString;
   function From_Variant (Item : Variant) return Vector2 renames To_Vector2;
   function From_Variant (Item : Variant) return Vector2i renames To_Vector2i;
   function From_Variant (Item : Variant) return Rect2 renames To_Rect2;
   function From_Variant (Item : Variant) return Rect2i renames To_Rect2i;
   function From_Variant (Item : Variant) return Vector3 renames To_Vector3;
   function From_Variant (Item : Variant) return Vector3i renames To_Vector3i;
   function From_Variant (Item : Variant) return Transform2D renames To_Transform2D;
   function From_Variant (Item : Variant) return Vector4 renames To_Vector4;
   function From_Variant (Item : Variant) return Vector4i renames To_Vector4i;
   function From_Variant (Item : Variant) return Plane renames To_Plane;
   function From_Variant (Item : Variant) return Quaternion renames To_Quaternion;
   function From_Variant (Item : Variant) return AABB renames To_AABB;
   function From_Variant (Item : Variant) return Basis renames To_Basis;
   function From_Variant (Item : Variant) return Transform3D renames To_Transform3D;
   function From_Variant (Item : Variant) return Projection renames To_Projection;
   function From_Variant (Item : Variant) return Color renames To_Color;
   function From_Variant (Item : Variant) return StringName renames To_StringName;
   function From_Variant (Item : Variant) return NodePath renames To_NodePath;
   function From_Variant (Item : Variant) return RID renames To_RID;
   function From_Variant (Item : Variant) return Callable renames To_Callable;
   function From_Variant (Item : Variant) return Signal renames To_Signal;
   function From_Variant (Item : Variant) return Dictionary renames To_Dictionary;
   function From_Variant (Item : Variant) return GArray renames To_GArray;
   function From_Variant (Item : Variant) return PackedByteArray renames To_PackedByteArray;
   function From_Variant (Item : Variant) return PackedInt32Array renames To_PackedInt32Array;
   function From_Variant (Item : Variant) return PackedInt64Array renames To_PackedInt64Array;
   function From_Variant (Item : Variant) return PackedFloat32Array renames To_PackedFloat32Array;
   function From_Variant (Item : Variant) return PackedFloat64Array renames To_PackedFloat64Array;
   function From_Variant (Item : Variant) return PackedStringArray renames To_PackedStringArray;
   function From_Variant (Item : Variant) return PackedVector2Array renames To_PackedVector2Array;
   function From_Variant (Item : Variant) return PackedVector3Array renames To_PackedVector3Array;
   function From_Variant (Item : Variant) return PackedColorArray renames To_PackedColorArray;
   function From_Variant (Item : Variant) return PackedVector4Array renames To_PackedVector4Array;
   function From_Variant (Item : Variant) return Boolean renames To_Boolean;
   function From_Variant (Item : Variant) return Long_Long_Integer renames To_Integer;
   function From_Variant (Item : Variant) return Long_Float renames To_Float;
   function From_Variant (Item : Variant) return Wrapper'Class renames To_Object;
   function From_Variant (Item : Variant) return Standard.String;

   --  A Variant as itself, so the typed generics take Variant for a value of any type.
   function From_Variant (Item : Variant) return Variant is (Item);
   function To_Variant (Item : Variant) return Variant is (Item);

   --  The Variant_Type of each type above, for generics: Kind_Of (Pointer'(null)), where Pointer is an
   --  access type to it. The typed generics of an Extension default theirs to these.
   pragma Warnings (Off, "formal parameter ""Item"" is not referenced");
   function Kind_Of (Item : access GString) return Variant_Type is (TYPE_STRING);
   function Kind_Of (Item : access Vector2) return Variant_Type is (TYPE_VECTOR2);
   function Kind_Of (Item : access Vector2i) return Variant_Type is (TYPE_VECTOR2I);
   function Kind_Of (Item : access Rect2) return Variant_Type is (TYPE_RECT2);
   function Kind_Of (Item : access Rect2i) return Variant_Type is (TYPE_RECT2I);
   function Kind_Of (Item : access Vector3) return Variant_Type is (TYPE_VECTOR3);
   function Kind_Of (Item : access Vector3i) return Variant_Type is (TYPE_VECTOR3I);
   function Kind_Of (Item : access Transform2D) return Variant_Type is (TYPE_TRANSFORM2D);
   function Kind_Of (Item : access Vector4) return Variant_Type is (TYPE_VECTOR4);
   function Kind_Of (Item : access Vector4i) return Variant_Type is (TYPE_VECTOR4I);
   function Kind_Of (Item : access Plane) return Variant_Type is (TYPE_PLANE);
   function Kind_Of (Item : access Quaternion) return Variant_Type is (TYPE_QUATERNION);
   function Kind_Of (Item : access AABB) return Variant_Type is (TYPE_AABB);
   function Kind_Of (Item : access Basis) return Variant_Type is (TYPE_BASIS);
   function Kind_Of (Item : access Transform3D) return Variant_Type is (TYPE_TRANSFORM3D);
   function Kind_Of (Item : access Projection) return Variant_Type is (TYPE_PROJECTION);
   function Kind_Of (Item : access Color) return Variant_Type is (TYPE_COLOR);
   function Kind_Of (Item : access StringName) return Variant_Type is (TYPE_STRING_NAME);
   function Kind_Of (Item : access NodePath) return Variant_Type is (TYPE_NODE_PATH);
   function Kind_Of (Item : access RID) return Variant_Type is (TYPE_RID);
   function Kind_Of (Item : access Callable) return Variant_Type is (TYPE_CALLABLE);
   function Kind_Of (Item : access Signal) return Variant_Type is (TYPE_SIGNAL);
   function Kind_Of (Item : access Dictionary) return Variant_Type is (TYPE_DICTIONARY);
   function Kind_Of (Item : access GArray) return Variant_Type is (TYPE_ARRAY);
   function Kind_Of (Item : access PackedByteArray) return Variant_Type is (TYPE_PACKED_BYTE_ARRAY);
   function Kind_Of (Item : access PackedInt32Array) return Variant_Type is (TYPE_PACKED_INT32_ARRAY);
   function Kind_Of (Item : access PackedInt64Array) return Variant_Type is (TYPE_PACKED_INT64_ARRAY);
   function Kind_Of (Item : access PackedFloat32Array) return Variant_Type is (TYPE_PACKED_FLOAT32_ARRAY);
   function Kind_Of (Item : access PackedFloat64Array) return Variant_Type is (TYPE_PACKED_FLOAT64_ARRAY);
   function Kind_Of (Item : access PackedStringArray) return Variant_Type is (TYPE_PACKED_STRING_ARRAY);
   function Kind_Of (Item : access PackedVector2Array) return Variant_Type is (TYPE_PACKED_VECTOR2_ARRAY);
   function Kind_Of (Item : access PackedVector3Array) return Variant_Type is (TYPE_PACKED_VECTOR3_ARRAY);
   function Kind_Of (Item : access PackedColorArray) return Variant_Type is (TYPE_PACKED_COLOR_ARRAY);
   function Kind_Of (Item : access PackedVector4Array) return Variant_Type is (TYPE_PACKED_VECTOR4_ARRAY);
   function Kind_Of (Item : access Boolean) return Variant_Type is (TYPE_BOOL);
   function Kind_Of (Item : access Long_Long_Integer) return Variant_Type is (TYPE_INT);
   function Kind_Of (Item : access Long_Float) return Variant_Type is (TYPE_FLOAT);
   function Kind_Of (Item : access Standard.String) return Variant_Type is (TYPE_STRING);
   function Kind_Of (Item : access Wrapper'Class) return Variant_Type is (TYPE_OBJECT);
   function Kind_Of (Item : access Variant) return Variant_Type is (TYPE_NIL);
   pragma Warnings (On, "formal parameter ""Item"" is not referenced");

   VECTOR2_ZERO : constant Vector2 := Godot.Vector2'(0.0, 0.0);
   VECTOR2_ONE : constant Vector2 := Godot.Vector2'(1.0, 1.0);
   VECTOR2_LEFT : constant Vector2 := Godot.Vector2'(-1.0, 0.0);
   VECTOR2_RIGHT : constant Vector2 := Godot.Vector2'(1.0, 0.0);
   VECTOR2_UP : constant Vector2 := Godot.Vector2'(0.0, -1.0);
   VECTOR2_DOWN : constant Vector2 := Godot.Vector2'(0.0, 1.0);
   VECTOR2I_ZERO : constant Vector2i := Godot.Vector2i'(0, 0);
   VECTOR2I_ONE : constant Vector2i := Godot.Vector2i'(1, 1);
   VECTOR2I_MIN : constant Vector2i := Godot.Vector2i'(-2147483648, -2147483648);
   VECTOR2I_MAX : constant Vector2i := Godot.Vector2i'(2147483647, 2147483647);
   VECTOR2I_LEFT : constant Vector2i := Godot.Vector2i'(-1, 0);
   VECTOR2I_RIGHT : constant Vector2i := Godot.Vector2i'(1, 0);
   VECTOR2I_UP : constant Vector2i := Godot.Vector2i'(0, -1);
   VECTOR2I_DOWN : constant Vector2i := Godot.Vector2i'(0, 1);
   VECTOR3_ZERO : constant Vector3 := Godot.Vector3'(0.0, 0.0, 0.0);
   VECTOR3_ONE : constant Vector3 := Godot.Vector3'(1.0, 1.0, 1.0);
   VECTOR3_LEFT : constant Vector3 := Godot.Vector3'(-1.0, 0.0, 0.0);
   VECTOR3_RIGHT : constant Vector3 := Godot.Vector3'(1.0, 0.0, 0.0);
   VECTOR3_UP : constant Vector3 := Godot.Vector3'(0.0, 1.0, 0.0);
   VECTOR3_DOWN : constant Vector3 := Godot.Vector3'(0.0, -1.0, 0.0);
   VECTOR3_FORWARD : constant Vector3 := Godot.Vector3'(0.0, 0.0, -1.0);
   VECTOR3_BACK : constant Vector3 := Godot.Vector3'(0.0, 0.0, 1.0);
   VECTOR3_MODEL_LEFT : constant Vector3 := Godot.Vector3'(1.0, 0.0, 0.0);
   VECTOR3_MODEL_RIGHT : constant Vector3 := Godot.Vector3'(-1.0, 0.0, 0.0);
   VECTOR3_MODEL_TOP : constant Vector3 := Godot.Vector3'(0.0, 1.0, 0.0);
   VECTOR3_MODEL_BOTTOM : constant Vector3 := Godot.Vector3'(0.0, -1.0, 0.0);
   VECTOR3_MODEL_FRONT : constant Vector3 := Godot.Vector3'(0.0, 0.0, 1.0);
   VECTOR3_MODEL_REAR : constant Vector3 := Godot.Vector3'(0.0, 0.0, -1.0);
   VECTOR3I_ZERO : constant Vector3i := Godot.Vector3i'(0, 0, 0);
   VECTOR3I_ONE : constant Vector3i := Godot.Vector3i'(1, 1, 1);
   VECTOR3I_MIN : constant Vector3i := Godot.Vector3i'(-2147483648, -2147483648, -2147483648);
   VECTOR3I_MAX : constant Vector3i := Godot.Vector3i'(2147483647, 2147483647, 2147483647);
   VECTOR3I_LEFT : constant Vector3i := Godot.Vector3i'(-1, 0, 0);
   VECTOR3I_RIGHT : constant Vector3i := Godot.Vector3i'(1, 0, 0);
   VECTOR3I_UP : constant Vector3i := Godot.Vector3i'(0, 1, 0);
   VECTOR3I_DOWN : constant Vector3i := Godot.Vector3i'(0, -1, 0);
   VECTOR3I_FORWARD : constant Vector3i := Godot.Vector3i'(0, 0, -1);
   VECTOR3I_BACK : constant Vector3i := Godot.Vector3i'(0, 0, 1);
   TRANSFORM2D_IDENTITY : constant Transform2D := Godot.Transform2D'((1.0, 0.0), (0.0, 1.0), (0.0, 0.0));
   TRANSFORM2D_FLIP_X : constant Transform2D := Godot.Transform2D'((-1.0, 0.0), (0.0, 1.0), (0.0, 0.0));
   TRANSFORM2D_FLIP_Y : constant Transform2D := Godot.Transform2D'((1.0, 0.0), (0.0, -1.0), (0.0, 0.0));
   VECTOR4_ZERO : constant Vector4 := Godot.Vector4'(0.0, 0.0, 0.0, 0.0);
   VECTOR4_ONE : constant Vector4 := Godot.Vector4'(1.0, 1.0, 1.0, 1.0);
   VECTOR4I_ZERO : constant Vector4i := Godot.Vector4i'(0, 0, 0, 0);
   VECTOR4I_ONE : constant Vector4i := Godot.Vector4i'(1, 1, 1, 1);
   VECTOR4I_MIN : constant Vector4i := Godot.Vector4i'(-2147483648, -2147483648, -2147483648, -2147483648);
   VECTOR4I_MAX : constant Vector4i := Godot.Vector4i'(2147483647, 2147483647, 2147483647, 2147483647);
   PLANE_PLANE_YZ : constant Plane := Godot.Plane'((1.0, 0.0, 0.0), 0.0);
   PLANE_PLANE_XZ : constant Plane := Godot.Plane'((0.0, 1.0, 0.0), 0.0);
   PLANE_PLANE_XY : constant Plane := Godot.Plane'((0.0, 0.0, 1.0), 0.0);
   QUATERNION_IDENTITY : constant Quaternion := Godot.Quaternion'(0.0, 0.0, 0.0, 1.0);
   BASIS_IDENTITY : constant Basis := Godot.Basis'((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0));
   BASIS_FLIP_X : constant Basis := Godot.Basis'((-1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0));
   BASIS_FLIP_Y : constant Basis := Godot.Basis'((1.0, 0.0, 0.0), (0.0, -1.0, 0.0), (0.0, 0.0, 1.0));
   BASIS_FLIP_Z : constant Basis := Godot.Basis'((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, -1.0));
   TRANSFORM3D_IDENTITY : constant Transform3D :=
     Godot.Transform3D'(((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)), (0.0, 0.0, 0.0));
   TRANSFORM3D_FLIP_X : constant Transform3D :=
     Godot.Transform3D'(((-1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)), (0.0, 0.0, 0.0));
   TRANSFORM3D_FLIP_Y : constant Transform3D :=
     Godot.Transform3D'(((1.0, 0.0, 0.0), (0.0, -1.0, 0.0), (0.0, 0.0, 1.0)), (0.0, 0.0, 0.0));
   TRANSFORM3D_FLIP_Z : constant Transform3D :=
     Godot.Transform3D'(((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, -1.0)), (0.0, 0.0, 0.0));
   PROJECTION_IDENTITY : constant Projection :=
     Godot.Projection'((1.0, 0.0, 0.0, 0.0), (0.0, 1.0, 0.0, 0.0), (0.0, 0.0, 1.0, 0.0), (0.0, 0.0, 0.0, 1.0));
   PROJECTION_ZERO : constant Projection :=
     Godot.Projection'((0.0, 0.0, 0.0, 0.0), (0.0, 0.0, 0.0, 0.0), (0.0, 0.0, 0.0, 0.0), (0.0, 0.0, 0.0, 0.0));
   COLOR_ALICE_BLUE : constant Color := Godot.Color'(0.9411765, 0.972549, 1.0, 1.0);
   COLOR_ANTIQUE_WHITE : constant Color := Godot.Color'(0.98039216, 0.92156863, 0.84313726, 1.0);
   COLOR_AQUA : constant Color := Godot.Color'(0.0, 1.0, 1.0, 1.0);
   COLOR_AQUAMARINE : constant Color := Godot.Color'(0.49803922, 1.0, 0.83137256, 1.0);
   COLOR_AZURE : constant Color := Godot.Color'(0.9411765, 1.0, 1.0, 1.0);
   COLOR_BEIGE : constant Color := Godot.Color'(0.9607843, 0.9607843, 0.8627451, 1.0);
   COLOR_BISQUE : constant Color := Godot.Color'(1.0, 0.89411765, 0.76862746, 1.0);
   COLOR_BLACK : constant Color := Godot.Color'(0.0, 0.0, 0.0, 1.0);
   COLOR_BLANCHED_ALMOND : constant Color := Godot.Color'(1.0, 0.92156863, 0.8039216, 1.0);
   COLOR_BLUE : constant Color := Godot.Color'(0.0, 0.0, 1.0, 1.0);
   COLOR_BLUE_VIOLET : constant Color := Godot.Color'(0.5411765, 0.16862746, 0.8862745, 1.0);
   COLOR_BROWN : constant Color := Godot.Color'(0.64705884, 0.16470589, 0.16470589, 1.0);
   COLOR_BURLYWOOD : constant Color := Godot.Color'(0.87058824, 0.72156864, 0.5294118, 1.0);
   COLOR_CADET_BLUE : constant Color := Godot.Color'(0.37254903, 0.61960787, 0.627451, 1.0);
   COLOR_CHARTREUSE : constant Color := Godot.Color'(0.49803922, 1.0, 0.0, 1.0);
   COLOR_CHOCOLATE : constant Color := Godot.Color'(0.8235294, 0.4117647, 0.11764706, 1.0);
   COLOR_CORAL : constant Color := Godot.Color'(1.0, 0.49803922, 0.3137255, 1.0);
   COLOR_CORNFLOWER_BLUE : constant Color := Godot.Color'(0.39215687, 0.58431375, 0.92941177, 1.0);
   COLOR_CORNSILK : constant Color := Godot.Color'(1.0, 0.972549, 0.8627451, 1.0);
   COLOR_CRIMSON : constant Color := Godot.Color'(0.8627451, 0.078431375, 0.23529412, 1.0);
   COLOR_CYAN : constant Color := Godot.Color'(0.0, 1.0, 1.0, 1.0);
   COLOR_DARK_BLUE : constant Color := Godot.Color'(0.0, 0.0, 0.54509807, 1.0);
   COLOR_DARK_CYAN : constant Color := Godot.Color'(0.0, 0.54509807, 0.54509807, 1.0);
   COLOR_DARK_GOLDENROD : constant Color := Godot.Color'(0.72156864, 0.5254902, 0.043137256, 1.0);
   COLOR_DARK_GRAY : constant Color := Godot.Color'(0.6627451, 0.6627451, 0.6627451, 1.0);
   COLOR_DARK_GREEN : constant Color := Godot.Color'(0.0, 0.39215687, 0.0, 1.0);
   COLOR_DARK_KHAKI : constant Color := Godot.Color'(0.7411765, 0.7176471, 0.41960785, 1.0);
   COLOR_DARK_MAGENTA : constant Color := Godot.Color'(0.54509807, 0.0, 0.54509807, 1.0);
   COLOR_DARK_OLIVE_GREEN : constant Color := Godot.Color'(0.33333334, 0.41960785, 0.18431373, 1.0);
   COLOR_DARK_ORANGE : constant Color := Godot.Color'(1.0, 0.54901963, 0.0, 1.0);
   COLOR_DARK_ORCHID : constant Color := Godot.Color'(0.6, 0.19607843, 0.8, 1.0);
   COLOR_DARK_RED : constant Color := Godot.Color'(0.54509807, 0.0, 0.0, 1.0);
   COLOR_DARK_SALMON : constant Color := Godot.Color'(0.9137255, 0.5882353, 0.47843137, 1.0);
   COLOR_DARK_SEA_GREEN : constant Color := Godot.Color'(0.56078434, 0.7372549, 0.56078434, 1.0);
   COLOR_DARK_SLATE_BLUE : constant Color := Godot.Color'(0.28235295, 0.23921569, 0.54509807, 1.0);
   COLOR_DARK_SLATE_GRAY : constant Color := Godot.Color'(0.18431373, 0.30980393, 0.30980393, 1.0);
   COLOR_DARK_TURQUOISE : constant Color := Godot.Color'(0.0, 0.80784315, 0.81960785, 1.0);
   COLOR_DARK_VIOLET : constant Color := Godot.Color'(0.5803922, 0.0, 0.827451, 1.0);
   COLOR_DEEP_PINK : constant Color := Godot.Color'(1.0, 0.078431375, 0.5764706, 1.0);
   COLOR_DEEP_SKY_BLUE : constant Color := Godot.Color'(0.0, 0.7490196, 1.0, 1.0);
   COLOR_DIM_GRAY : constant Color := Godot.Color'(0.4117647, 0.4117647, 0.4117647, 1.0);
   COLOR_DODGER_BLUE : constant Color := Godot.Color'(0.11764706, 0.5647059, 1.0, 1.0);
   COLOR_FIREBRICK : constant Color := Godot.Color'(0.69803923, 0.13333334, 0.13333334, 1.0);
   COLOR_FLORAL_WHITE : constant Color := Godot.Color'(1.0, 0.98039216, 0.9411765, 1.0);
   COLOR_FOREST_GREEN : constant Color := Godot.Color'(0.13333334, 0.54509807, 0.13333334, 1.0);
   COLOR_FUCHSIA : constant Color := Godot.Color'(1.0, 0.0, 1.0, 1.0);
   COLOR_GAINSBORO : constant Color := Godot.Color'(0.8627451, 0.8627451, 0.8627451, 1.0);
   COLOR_GHOST_WHITE : constant Color := Godot.Color'(0.972549, 0.972549, 1.0, 1.0);
   COLOR_GOLD : constant Color := Godot.Color'(1.0, 0.84313726, 0.0, 1.0);
   COLOR_GOLDENROD : constant Color := Godot.Color'(0.85490197, 0.64705884, 0.1254902, 1.0);
   COLOR_GRAY : constant Color := Godot.Color'(0.74509805, 0.74509805, 0.74509805, 1.0);
   COLOR_GREEN : constant Color := Godot.Color'(0.0, 1.0, 0.0, 1.0);
   COLOR_GREEN_YELLOW : constant Color := Godot.Color'(0.6784314, 1.0, 0.18431373, 1.0);
   COLOR_HONEYDEW : constant Color := Godot.Color'(0.9411765, 1.0, 0.9411765, 1.0);
   COLOR_HOT_PINK : constant Color := Godot.Color'(1.0, 0.4117647, 0.7058824, 1.0);
   COLOR_INDIAN_RED : constant Color := Godot.Color'(0.8039216, 0.36078432, 0.36078432, 1.0);
   COLOR_INDIGO : constant Color := Godot.Color'(0.29411766, 0.0, 0.50980395, 1.0);
   COLOR_IVORY : constant Color := Godot.Color'(1.0, 1.0, 0.9411765, 1.0);
   COLOR_KHAKI : constant Color := Godot.Color'(0.9411765, 0.9019608, 0.54901963, 1.0);
   COLOR_LAVENDER : constant Color := Godot.Color'(0.9019608, 0.9019608, 0.98039216, 1.0);
   COLOR_LAVENDER_BLUSH : constant Color := Godot.Color'(1.0, 0.9411765, 0.9607843, 1.0);
   COLOR_LAWN_GREEN : constant Color := Godot.Color'(0.4862745, 0.9882353, 0.0, 1.0);
   COLOR_LEMON_CHIFFON : constant Color := Godot.Color'(1.0, 0.98039216, 0.8039216, 1.0);
   COLOR_LIGHT_BLUE : constant Color := Godot.Color'(0.6784314, 0.84705883, 0.9019608, 1.0);
   COLOR_LIGHT_CORAL : constant Color := Godot.Color'(0.9411765, 0.5019608, 0.5019608, 1.0);
   COLOR_LIGHT_CYAN : constant Color := Godot.Color'(0.8784314, 1.0, 1.0, 1.0);
   COLOR_LIGHT_GOLDENROD : constant Color := Godot.Color'(0.98039216, 0.98039216, 0.8235294, 1.0);
   COLOR_LIGHT_GRAY : constant Color := Godot.Color'(0.827451, 0.827451, 0.827451, 1.0);
   COLOR_LIGHT_GREEN : constant Color := Godot.Color'(0.5647059, 0.93333334, 0.5647059, 1.0);
   COLOR_LIGHT_PINK : constant Color := Godot.Color'(1.0, 0.7137255, 0.75686276, 1.0);
   COLOR_LIGHT_SALMON : constant Color := Godot.Color'(1.0, 0.627451, 0.47843137, 1.0);
   COLOR_LIGHT_SEA_GREEN : constant Color := Godot.Color'(0.1254902, 0.69803923, 0.6666667, 1.0);
   COLOR_LIGHT_SKY_BLUE : constant Color := Godot.Color'(0.5294118, 0.80784315, 0.98039216, 1.0);
   COLOR_LIGHT_SLATE_GRAY : constant Color := Godot.Color'(0.46666667, 0.53333336, 0.6, 1.0);
   COLOR_LIGHT_STEEL_BLUE : constant Color := Godot.Color'(0.6901961, 0.76862746, 0.87058824, 1.0);
   COLOR_LIGHT_YELLOW : constant Color := Godot.Color'(1.0, 1.0, 0.8784314, 1.0);
   COLOR_LIME : constant Color := Godot.Color'(0.0, 1.0, 0.0, 1.0);
   COLOR_LIME_GREEN : constant Color := Godot.Color'(0.19607843, 0.8039216, 0.19607843, 1.0);
   COLOR_LINEN : constant Color := Godot.Color'(0.98039216, 0.9411765, 0.9019608, 1.0);
   COLOR_MAGENTA : constant Color := Godot.Color'(1.0, 0.0, 1.0, 1.0);
   COLOR_MAROON : constant Color := Godot.Color'(0.6901961, 0.1882353, 0.3764706, 1.0);
   COLOR_MEDIUM_AQUAMARINE : constant Color := Godot.Color'(0.4, 0.8039216, 0.6666667, 1.0);
   COLOR_MEDIUM_BLUE : constant Color := Godot.Color'(0.0, 0.0, 0.8039216, 1.0);
   COLOR_MEDIUM_ORCHID : constant Color := Godot.Color'(0.7294118, 0.33333334, 0.827451, 1.0);
   COLOR_MEDIUM_PURPLE : constant Color := Godot.Color'(0.5764706, 0.4392157, 0.85882354, 1.0);
   COLOR_MEDIUM_SEA_GREEN : constant Color := Godot.Color'(0.23529412, 0.7019608, 0.44313726, 1.0);
   COLOR_MEDIUM_SLATE_BLUE : constant Color := Godot.Color'(0.48235294, 0.40784314, 0.93333334, 1.0);
   COLOR_MEDIUM_SPRING_GREEN : constant Color := Godot.Color'(0.0, 0.98039216, 0.6039216, 1.0);
   COLOR_MEDIUM_TURQUOISE : constant Color := Godot.Color'(0.28235295, 0.81960785, 0.8, 1.0);
   COLOR_MEDIUM_VIOLET_RED : constant Color := Godot.Color'(0.78039217, 0.08235294, 0.52156866, 1.0);
   COLOR_MIDNIGHT_BLUE : constant Color := Godot.Color'(0.09803922, 0.09803922, 0.4392157, 1.0);
   COLOR_MINT_CREAM : constant Color := Godot.Color'(0.9607843, 1.0, 0.98039216, 1.0);
   COLOR_MISTY_ROSE : constant Color := Godot.Color'(1.0, 0.89411765, 0.88235295, 1.0);
   COLOR_MOCCASIN : constant Color := Godot.Color'(1.0, 0.89411765, 0.70980394, 1.0);
   COLOR_NAVAJO_WHITE : constant Color := Godot.Color'(1.0, 0.87058824, 0.6784314, 1.0);
   COLOR_NAVY_BLUE : constant Color := Godot.Color'(0.0, 0.0, 0.5019608, 1.0);
   COLOR_OLD_LACE : constant Color := Godot.Color'(0.99215686, 0.9607843, 0.9019608, 1.0);
   COLOR_OLIVE : constant Color := Godot.Color'(0.5019608, 0.5019608, 0.0, 1.0);
   COLOR_OLIVE_DRAB : constant Color := Godot.Color'(0.41960785, 0.5568628, 0.13725491, 1.0);
   COLOR_ORANGE : constant Color := Godot.Color'(1.0, 0.64705884, 0.0, 1.0);
   COLOR_ORANGE_RED : constant Color := Godot.Color'(1.0, 0.27058825, 0.0, 1.0);
   COLOR_ORCHID : constant Color := Godot.Color'(0.85490197, 0.4392157, 0.8392157, 1.0);
   COLOR_PALE_GOLDENROD : constant Color := Godot.Color'(0.93333334, 0.9098039, 0.6666667, 1.0);
   COLOR_PALE_GREEN : constant Color := Godot.Color'(0.59607846, 0.9843137, 0.59607846, 1.0);
   COLOR_PALE_TURQUOISE : constant Color := Godot.Color'(0.6862745, 0.93333334, 0.93333334, 1.0);
   COLOR_PALE_VIOLET_RED : constant Color := Godot.Color'(0.85882354, 0.4392157, 0.5764706, 1.0);
   COLOR_PAPAYA_WHIP : constant Color := Godot.Color'(1.0, 0.9372549, 0.8352941, 1.0);
   COLOR_PEACH_PUFF : constant Color := Godot.Color'(1.0, 0.85490197, 0.7254902, 1.0);
   COLOR_PERU : constant Color := Godot.Color'(0.8039216, 0.52156866, 0.24705882, 1.0);
   COLOR_PINK : constant Color := Godot.Color'(1.0, 0.7529412, 0.79607844, 1.0);
   COLOR_PLUM : constant Color := Godot.Color'(0.8666667, 0.627451, 0.8666667, 1.0);
   COLOR_POWDER_BLUE : constant Color := Godot.Color'(0.6901961, 0.8784314, 0.9019608, 1.0);
   COLOR_PURPLE : constant Color := Godot.Color'(0.627451, 0.1254902, 0.9411765, 1.0);
   COLOR_REBECCA_PURPLE : constant Color := Godot.Color'(0.4, 0.2, 0.6, 1.0);
   COLOR_RED : constant Color := Godot.Color'(1.0, 0.0, 0.0, 1.0);
   COLOR_ROSY_BROWN : constant Color := Godot.Color'(0.7372549, 0.56078434, 0.56078434, 1.0);
   COLOR_ROYAL_BLUE : constant Color := Godot.Color'(0.25490198, 0.4117647, 0.88235295, 1.0);
   COLOR_SADDLE_BROWN : constant Color := Godot.Color'(0.54509807, 0.27058825, 0.07450981, 1.0);
   COLOR_SALMON : constant Color := Godot.Color'(0.98039216, 0.5019608, 0.44705883, 1.0);
   COLOR_SANDY_BROWN : constant Color := Godot.Color'(0.95686275, 0.6431373, 0.3764706, 1.0);
   COLOR_SEA_GREEN : constant Color := Godot.Color'(0.18039216, 0.54509807, 0.34117648, 1.0);
   COLOR_SEASHELL : constant Color := Godot.Color'(1.0, 0.9607843, 0.93333334, 1.0);
   COLOR_SIENNA : constant Color := Godot.Color'(0.627451, 0.32156864, 0.1764706, 1.0);
   COLOR_SILVER : constant Color := Godot.Color'(0.7529412, 0.7529412, 0.7529412, 1.0);
   COLOR_SKY_BLUE : constant Color := Godot.Color'(0.5294118, 0.80784315, 0.92156863, 1.0);
   COLOR_SLATE_BLUE : constant Color := Godot.Color'(0.41568628, 0.3529412, 0.8039216, 1.0);
   COLOR_SLATE_GRAY : constant Color := Godot.Color'(0.4392157, 0.5019608, 0.5647059, 1.0);
   COLOR_SNOW : constant Color := Godot.Color'(1.0, 0.98039216, 0.98039216, 1.0);
   COLOR_SPRING_GREEN : constant Color := Godot.Color'(0.0, 1.0, 0.49803922, 1.0);
   COLOR_STEEL_BLUE : constant Color := Godot.Color'(0.27450982, 0.50980395, 0.7058824, 1.0);
   COLOR_TAN : constant Color := Godot.Color'(0.8235294, 0.7058824, 0.54901963, 1.0);
   COLOR_TEAL : constant Color := Godot.Color'(0.0, 0.5019608, 0.5019608, 1.0);
   COLOR_THISTLE : constant Color := Godot.Color'(0.84705883, 0.7490196, 0.84705883, 1.0);
   COLOR_TOMATO : constant Color := Godot.Color'(1.0, 0.3882353, 0.2784314, 1.0);
   COLOR_TRANSPARENT : constant Color := Godot.Color'(1.0, 1.0, 1.0, 0.0);
   COLOR_TURQUOISE : constant Color := Godot.Color'(0.2509804, 0.8784314, 0.8156863, 1.0);
   COLOR_VIOLET : constant Color := Godot.Color'(0.93333334, 0.50980395, 0.93333334, 1.0);
   COLOR_WEB_GRAY : constant Color := Godot.Color'(0.5019608, 0.5019608, 0.5019608, 1.0);
   COLOR_WEB_GREEN : constant Color := Godot.Color'(0.0, 0.5019608, 0.0, 1.0);
   COLOR_WEB_MAROON : constant Color := Godot.Color'(0.5019608, 0.0, 0.0, 1.0);
   COLOR_WEB_PURPLE : constant Color := Godot.Color'(0.5019608, 0.0, 0.5019608, 1.0);
   COLOR_WHEAT : constant Color := Godot.Color'(0.9607843, 0.87058824, 0.7019608, 1.0);
   COLOR_WHITE : constant Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
   COLOR_WHITE_SMOKE : constant Color := Godot.Color'(0.9607843, 0.9607843, 0.9607843, 1.0);
   COLOR_YELLOW : constant Color := Godot.Color'(1.0, 1.0, 0.0, 1.0);
   COLOR_YELLOW_GREEN : constant Color := Godot.Color'(0.6039216, 0.8039216, 0.19607843, 1.0);

   -------------
   -- GString --
   -------------

   function To_GString (From : Godot.StringName) return Godot.GString;

   function To_GString (From : Godot.NodePath) return Godot.GString;

   function Casecmp_To (Self : Godot.GString; To : Godot.GString) return Long_Long_Integer;

   function Nocasecmp_To (Self : Godot.GString; To : Godot.GString) return Long_Long_Integer;

   function Naturalcasecmp_To (Self : Godot.GString; To : Godot.GString) return Long_Long_Integer;

   function Naturalnocasecmp_To (Self : Godot.GString; To : Godot.GString) return Long_Long_Integer;

   function Filecasecmp_To (Self : Godot.GString; To : Godot.GString) return Long_Long_Integer;

   function Filenocasecmp_To (Self : Godot.GString; To : Godot.GString) return Long_Long_Integer;

   function Length (Self : Godot.GString) return Long_Long_Integer;

   function Substr
     (Self : Godot.GString;
      From : Long_Long_Integer;
      Len  : Long_Long_Integer := -1) return Godot.GString;

   function Get_Slice
     (Self      : Godot.GString;
      Delimiter : Godot.GString;
      Slice     : Long_Long_Integer) return Godot.GString;

   function Get_Slicec
     (Self      : Godot.GString;
      Delimiter : Long_Long_Integer;
      Slice     : Long_Long_Integer) return Godot.GString;

   function Get_Slice_Count (Self : Godot.GString; Delimiter : Godot.GString) return Long_Long_Integer;

   function Find
     (Self : Godot.GString;
      What : Godot.GString;
      From : Long_Long_Integer := 0) return Long_Long_Integer;

   function Findn
     (Self : Godot.GString;
      What : Godot.GString;
      From : Long_Long_Integer := 0) return Long_Long_Integer;

   function Count
     (Self : Godot.GString;
      What : Godot.GString;
      From : Long_Long_Integer := 0;
      To   : Long_Long_Integer := 0) return Long_Long_Integer;

   function Countn
     (Self : Godot.GString;
      What : Godot.GString;
      From : Long_Long_Integer := 0;
      To   : Long_Long_Integer := 0) return Long_Long_Integer;

   function Rfind
     (Self : Godot.GString;
      What : Godot.GString;
      From : Long_Long_Integer := -1) return Long_Long_Integer;

   function Rfindn
     (Self : Godot.GString;
      What : Godot.GString;
      From : Long_Long_Integer := -1) return Long_Long_Integer;

   function Match (Self : Godot.GString; Expr : Godot.GString) return Boolean;

   function Matchn (Self : Godot.GString; Expr : Godot.GString) return Boolean;

   function Begins_With (Self : Godot.GString; Text : Godot.GString) return Boolean;

   function Ends_With (Self : Godot.GString; Text : Godot.GString) return Boolean;

   function Is_Subsequence_Of (Self : Godot.GString; Text : Godot.GString) return Boolean;

   function Is_Subsequence_Ofn (Self : Godot.GString; Text : Godot.GString) return Boolean;

   function Bigrams (Self : Godot.GString) return Godot.PackedStringArray;

   function Similarity (Self : Godot.GString; Text : Godot.GString) return Long_Float;

   function Format
     (Self        : Godot.GString;
      Values      : Godot.Variant;
      Placeholder : Godot.GString := +"{_}") return Godot.GString;

   function Replace
     (Self    : Godot.GString;
      What    : Godot.GString;
      Forwhat : Godot.GString) return Godot.GString;

   function Replacen
     (Self    : Godot.GString;
      What    : Godot.GString;
      Forwhat : Godot.GString) return Godot.GString;

   function Replace_Char
     (Self       : Godot.GString;
      Key        : Long_Long_Integer;
      With_Value : Long_Long_Integer) return Godot.GString;

   function Replace_Chars
     (Self       : Godot.GString;
      Keys       : Godot.GString;
      With_Value : Long_Long_Integer) return Godot.GString;

   function Remove_Char (Self : Godot.GString; What : Long_Long_Integer) return Godot.GString;

   function Remove_Chars (Self : Godot.GString; Chars : Godot.GString) return Godot.GString;

   function Repeat (Self : Godot.GString; Count : Long_Long_Integer) return Godot.GString;

   function Reverse_Value (Self : Godot.GString) return Godot.GString;

   function Insert
     (Self     : Godot.GString;
      Position : Long_Long_Integer;
      What     : Godot.GString) return Godot.GString;

   function Erase
     (Self     : Godot.GString;
      Position : Long_Long_Integer;
      Chars    : Long_Long_Integer := 1) return Godot.GString;

   function Capitalize (Self : Godot.GString) return Godot.GString;

   function To_Camel_Case (Self : Godot.GString) return Godot.GString;

   function To_Pascal_Case (Self : Godot.GString) return Godot.GString;

   function To_Snake_Case (Self : Godot.GString) return Godot.GString;

   function To_Kebab_Case (Self : Godot.GString) return Godot.GString;

   function Split
     (Self        : Godot.GString;
      Delimiter   : Godot.GString := +"";
      Allow_Empty : Boolean := True;
      Maxsplit    : Long_Long_Integer := 0) return Godot.PackedStringArray;

   function Rsplit
     (Self        : Godot.GString;
      Delimiter   : Godot.GString := +"";
      Allow_Empty : Boolean := True;
      Maxsplit    : Long_Long_Integer := 0) return Godot.PackedStringArray;

   function Split_Floats
     (Self        : Godot.GString;
      Delimiter   : Godot.GString;
      Allow_Empty : Boolean := True) return Godot.PackedFloat64Array;

   function Join (Self : Godot.GString; Parts : Godot.PackedStringArray) return Godot.GString;

   function To_Upper (Self : Godot.GString) return Godot.GString;

   function To_Lower (Self : Godot.GString) return Godot.GString;

   function Left (Self : Godot.GString; Length : Long_Long_Integer) return Godot.GString;

   function Right (Self : Godot.GString; Length : Long_Long_Integer) return Godot.GString;

   function Strip_Edges
     (Self  : Godot.GString;
      Left  : Boolean := True;
      Right : Boolean := True) return Godot.GString;

   function Strip_Escapes (Self : Godot.GString) return Godot.GString;

   function Lstrip (Self : Godot.GString; Chars : Godot.GString) return Godot.GString;

   function Rstrip (Self : Godot.GString; Chars : Godot.GString) return Godot.GString;

   function Get_Extension (Self : Godot.GString) return Godot.GString;

   function Get_Basename (Self : Godot.GString) return Godot.GString;

   function Path_Join (Self : Godot.GString; Path : Godot.GString) return Godot.GString;

   function Unicode_At (Self : Godot.GString; At_Value : Long_Long_Integer) return Long_Long_Integer;

   function Indent (Self : Godot.GString; Prefix : Godot.GString) return Godot.GString;

   function Dedent (Self : Godot.GString) return Godot.GString;

   function Hash (Self : Godot.GString) return Long_Long_Integer;

   function Md_5_Text (Self : Godot.GString) return Godot.GString;

   function Sha_1_Text (Self : Godot.GString) return Godot.GString;

   function Sha_256_Text (Self : Godot.GString) return Godot.GString;

   function Md_5_Buffer (Self : Godot.GString) return Godot.PackedByteArray;

   function Sha_1_Buffer (Self : Godot.GString) return Godot.PackedByteArray;

   function Sha_256_Buffer (Self : Godot.GString) return Godot.PackedByteArray;

   function Is_Empty (Self : Godot.GString) return Boolean;

   function Contains (Self : Godot.GString; What : Godot.GString) return Boolean;

   function Containsn (Self : Godot.GString; What : Godot.GString) return Boolean;

   function Is_Absolute_Path (Self : Godot.GString) return Boolean;

   function Is_Relative_Path (Self : Godot.GString) return Boolean;

   function Simplify_Path (Self : Godot.GString) return Godot.GString;

   function Get_Base_Dir (Self : Godot.GString) return Godot.GString;

   function Get_File (Self : Godot.GString) return Godot.GString;

   function Xml_Escape (Self : Godot.GString; Escape_Quotes : Boolean := False) return Godot.GString;

   function Xml_Unescape (Self : Godot.GString) return Godot.GString;

   function Uri_Encode (Self : Godot.GString) return Godot.GString;

   function Uri_Decode (Self : Godot.GString) return Godot.GString;

   function Uri_File_Decode (Self : Godot.GString) return Godot.GString;

   function C_Escape (Self : Godot.GString) return Godot.GString;

   function C_Unescape (Self : Godot.GString) return Godot.GString;

   function Json_Escape (Self : Godot.GString) return Godot.GString;

   function Validate_Node_Name (Self : Godot.GString) return Godot.GString;

   function Validate_Filename (Self : Godot.GString) return Godot.GString;

   function Is_Valid_Ascii_Identifier (Self : Godot.GString) return Boolean;

   function Is_Valid_Unicode_Identifier (Self : Godot.GString) return Boolean;

   function Is_Valid_Identifier (Self : Godot.GString) return Boolean;

   function Is_Valid_Int (Self : Godot.GString) return Boolean;

   function Is_Valid_Float (Self : Godot.GString) return Boolean;

   function Is_Valid_Hex_Number (Self : Godot.GString; With_Prefix : Boolean := False) return Boolean;

   function Is_Valid_Html_Color (Self : Godot.GString) return Boolean;

   function Is_Valid_Ip_Address (Self : Godot.GString) return Boolean;

   function Is_Valid_Filename (Self : Godot.GString) return Boolean;

   function To_Int (Self : Godot.GString) return Long_Long_Integer;

   function To_Float (Self : Godot.GString) return Long_Float;

   function Hex_To_Int (Self : Godot.GString) return Long_Long_Integer;

   function Bin_To_Int (Self : Godot.GString) return Long_Long_Integer;

   function Lpad
     (Self       : Godot.GString;
      Min_Length : Long_Long_Integer;
      Character  : Godot.GString := +" ") return Godot.GString;

   function Rpad
     (Self       : Godot.GString;
      Min_Length : Long_Long_Integer;
      Character  : Godot.GString := +" ") return Godot.GString;

   function Pad_Decimals (Self : Godot.GString; Digits_Value : Long_Long_Integer) return Godot.GString;

   function Pad_Zeros (Self : Godot.GString; Digits_Value : Long_Long_Integer) return Godot.GString;

   function Trim_Prefix (Self : Godot.GString; Prefix : Godot.GString) return Godot.GString;

   function Trim_Suffix (Self : Godot.GString; Suffix : Godot.GString) return Godot.GString;

   function To_Ascii_Buffer (Self : Godot.GString) return Godot.PackedByteArray;

   function To_Utf_8_Buffer (Self : Godot.GString) return Godot.PackedByteArray;

   function To_Utf_16_Buffer (Self : Godot.GString) return Godot.PackedByteArray;

   function To_Utf_32_Buffer (Self : Godot.GString) return Godot.PackedByteArray;

   function To_Wchar_Buffer (Self : Godot.GString) return Godot.PackedByteArray;

   function To_Multibyte_Char_Buffer
     (Self     : Godot.GString;
      Encoding : Godot.GString := +"") return Godot.PackedByteArray;

   function Hex_Decode (Self : Godot.GString) return Godot.PackedByteArray;

   function Num_Scientific (Number : Long_Float) return Godot.GString;

   function Num (Number : Long_Float; Decimals : Long_Long_Integer := -1) return Godot.GString;

   function Num_Int_64
     (Number         : Long_Long_Integer;
      Base           : Long_Long_Integer := 10;
      Capitalize_Hex : Boolean := False) return Godot.GString;

   function Num_Uint_64
     (Number         : Long_Long_Integer;
      Base           : Long_Long_Integer := 10;
      Capitalize_Hex : Boolean := False) return Godot.GString;

   function Chr (Code : Long_Long_Integer) return Godot.GString;

   function Humanize_Size (Size : Long_Long_Integer) return Godot.GString;

   function "=" (Left : Godot.GString; Right : Godot.GString) return Boolean;

   function "<" (Left : Godot.GString; Right : Godot.GString) return Boolean;

   function "<=" (Left : Godot.GString; Right : Godot.GString) return Boolean;

   function ">" (Left : Godot.GString; Right : Godot.GString) return Boolean;

   function ">=" (Left : Godot.GString; Right : Godot.GString) return Boolean;

   function "+" (Left : Godot.GString; Right : Godot.GString) return Godot.GString;

   function "+" (Left : Godot.GString; Right : Godot.StringName) return Godot.GString;

   -------------
   -- Vector2 --
   -------------

   function To_Vector2 (From : Godot.Vector2i) return Godot.Vector2;

   function Angle (Self : Godot.Vector2) return Long_Float;

   function Angle_To (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float;

   function Angle_To_Point (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float;

   function Direction_To (Self : Godot.Vector2; To : Godot.Vector2) return Godot.Vector2;

   function Distance_To (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float;

   function Distance_Squared_To (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float;

   function Length (Self : Godot.Vector2) return Long_Float;

   function Length_Squared (Self : Godot.Vector2) return Long_Float;

   function Limit_Length (Self : Godot.Vector2; Length : Long_Float := 1.0) return Godot.Vector2;

   function Normalized (Self : Godot.Vector2) return Godot.Vector2;

   function Is_Normalized (Self : Godot.Vector2) return Boolean;

   function Is_Equal_Approx (Self : Godot.Vector2; To : Godot.Vector2) return Boolean;

   function Is_Zero_Approx (Self : Godot.Vector2) return Boolean;

   function Is_Finite (Self : Godot.Vector2) return Boolean;

   function Inverse (Self : Godot.Vector2) return Godot.Vector2;

   function Posmod (Self : Godot.Vector2; Mod_Value : Long_Float) return Godot.Vector2;

   function Posmodv (Self : Godot.Vector2; Modv : Godot.Vector2) return Godot.Vector2;

   function Project (Self : Godot.Vector2; B : Godot.Vector2) return Godot.Vector2;

   function Lerp
     (Self   : Godot.Vector2;
      To     : Godot.Vector2;
      Weight : Long_Float) return Godot.Vector2;

   function Slerp
     (Self   : Godot.Vector2;
      To     : Godot.Vector2;
      Weight : Long_Float) return Godot.Vector2;

   function Cubic_Interpolate
     (Self   : Godot.Vector2;
      B      : Godot.Vector2;
      Pre_A  : Godot.Vector2;
      Post_B : Godot.Vector2;
      Weight : Long_Float) return Godot.Vector2;

   function Cubic_Interpolate_In_Time
     (Self     : Godot.Vector2;
      B        : Godot.Vector2;
      Pre_A    : Godot.Vector2;
      Post_B   : Godot.Vector2;
      Weight   : Long_Float;
      B_T      : Long_Float;
      Pre_A_T  : Long_Float;
      Post_B_T : Long_Float) return Godot.Vector2;

   function Bezier_Interpolate
     (Self      : Godot.Vector2;
      Control_1 : Godot.Vector2;
      Control_2 : Godot.Vector2;
      End_Value : Godot.Vector2;
      T         : Long_Float) return Godot.Vector2;

   function Bezier_Derivative
     (Self      : Godot.Vector2;
      Control_1 : Godot.Vector2;
      Control_2 : Godot.Vector2;
      End_Value : Godot.Vector2;
      T         : Long_Float) return Godot.Vector2;

   function Max_Axis_Index (Self : Godot.Vector2) return Long_Long_Integer;

   function Min_Axis_Index (Self : Godot.Vector2) return Long_Long_Integer;

   function Move_Toward
     (Self        : Godot.Vector2;
      To          : Godot.Vector2;
      Delta_Value : Long_Float) return Godot.Vector2;

   function Rotated (Self : Godot.Vector2; Angle : Long_Float) return Godot.Vector2;

   function Orthogonal (Self : Godot.Vector2) return Godot.Vector2;

   function Floor (Self : Godot.Vector2) return Godot.Vector2;

   function Ceil (Self : Godot.Vector2) return Godot.Vector2;

   function Round (Self : Godot.Vector2) return Godot.Vector2;

   function Aspect (Self : Godot.Vector2) return Long_Float;

   function Dot (Self : Godot.Vector2; With_Value : Godot.Vector2) return Long_Float;

   function Slide (Self : Godot.Vector2; N : Godot.Vector2) return Godot.Vector2;

   function Bounce (Self : Godot.Vector2; N : Godot.Vector2) return Godot.Vector2;

   function Reflect (Self : Godot.Vector2; Line : Godot.Vector2) return Godot.Vector2;

   function Cross (Self : Godot.Vector2; With_Value : Godot.Vector2) return Long_Float;

   function Abs_Value (Self : Godot.Vector2) return Godot.Vector2;

   function Sign (Self : Godot.Vector2) return Godot.Vector2;

   function Clamp
     (Self : Godot.Vector2;
      Min  : Godot.Vector2;
      Max  : Godot.Vector2) return Godot.Vector2;

   function Clampf
     (Self : Godot.Vector2;
      Min  : Long_Float;
      Max  : Long_Float) return Godot.Vector2;

   function Snapped (Self : Godot.Vector2; Step : Godot.Vector2) return Godot.Vector2;

   function Snappedf (Self : Godot.Vector2; Step : Long_Float) return Godot.Vector2;

   function Min (Self : Godot.Vector2; With_Value : Godot.Vector2) return Godot.Vector2;

   function Minf (Self : Godot.Vector2; With_Value : Long_Float) return Godot.Vector2;

   function Max (Self : Godot.Vector2; With_Value : Godot.Vector2) return Godot.Vector2;

   function Maxf (Self : Godot.Vector2; With_Value : Long_Float) return Godot.Vector2;

   function From_Angle (Angle : Long_Float) return Godot.Vector2;

   function "-" (Left : Godot.Vector2) return Godot.Vector2;

   function "+" (Left : Godot.Vector2) return Godot.Vector2;

   function "*" (Left : Godot.Vector2; Right : Long_Long_Integer) return Godot.Vector2;

   function "/" (Left : Godot.Vector2; Right : Long_Long_Integer) return Godot.Vector2;

   function "*" (Left : Godot.Vector2; Right : Long_Float) return Godot.Vector2;

   function "/" (Left : Godot.Vector2; Right : Long_Float) return Godot.Vector2;

   function "<" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean;

   function "<=" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean;

   function ">" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean;

   function ">=" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean;

   function "+" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2;

   function "-" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2;

   function "*" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2;

   function "/" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2;

   function "*" (Left : Godot.Vector2; Right : Godot.Transform2D) return Godot.Vector2;

   --------------
   -- Vector2i --
   --------------

   function To_Vector2i (From : Godot.Vector2) return Godot.Vector2i;

   function Aspect (Self : Godot.Vector2i) return Long_Float;

   function Max_Axis_Index (Self : Godot.Vector2i) return Long_Long_Integer;

   function Min_Axis_Index (Self : Godot.Vector2i) return Long_Long_Integer;

   function Distance_To (Self : Godot.Vector2i; To : Godot.Vector2i) return Long_Float;

   function Distance_Squared_To (Self : Godot.Vector2i; To : Godot.Vector2i) return Long_Long_Integer;

   function Length (Self : Godot.Vector2i) return Long_Float;

   function Length_Squared (Self : Godot.Vector2i) return Long_Long_Integer;

   function Sign (Self : Godot.Vector2i) return Godot.Vector2i;

   function Abs_Value (Self : Godot.Vector2i) return Godot.Vector2i;

   function Clamp
     (Self : Godot.Vector2i;
      Min  : Godot.Vector2i;
      Max  : Godot.Vector2i) return Godot.Vector2i;

   function Clampi
     (Self : Godot.Vector2i;
      Min  : Long_Long_Integer;
      Max  : Long_Long_Integer) return Godot.Vector2i;

   function Snapped (Self : Godot.Vector2i; Step : Godot.Vector2i) return Godot.Vector2i;

   function Snappedi (Self : Godot.Vector2i; Step : Long_Long_Integer) return Godot.Vector2i;

   function Min (Self : Godot.Vector2i; With_Value : Godot.Vector2i) return Godot.Vector2i;

   function Mini (Self : Godot.Vector2i; With_Value : Long_Long_Integer) return Godot.Vector2i;

   function Max (Self : Godot.Vector2i; With_Value : Godot.Vector2i) return Godot.Vector2i;

   function Maxi (Self : Godot.Vector2i; With_Value : Long_Long_Integer) return Godot.Vector2i;

   function "-" (Left : Godot.Vector2i) return Godot.Vector2i;

   function "+" (Left : Godot.Vector2i) return Godot.Vector2i;

   function "*" (Left : Godot.Vector2i; Right : Long_Long_Integer) return Godot.Vector2i;

   function "/" (Left : Godot.Vector2i; Right : Long_Long_Integer) return Godot.Vector2i;

   function "rem" (Left : Godot.Vector2i; Right : Long_Long_Integer) return Godot.Vector2i;

   function "*" (Left : Godot.Vector2i; Right : Long_Float) return Godot.Vector2;

   function "/" (Left : Godot.Vector2i; Right : Long_Float) return Godot.Vector2;

   function "<" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean;

   function "<=" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean;

   function ">" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean;

   function ">=" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean;

   function "+" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i;

   function "-" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i;

   function "*" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i;

   function "/" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i;

   function "rem" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i;

   -----------
   -- Rect2 --
   -----------

   function To_Rect2 (From : Godot.Rect2i) return Godot.Rect2;

   function To_Rect2
     (X      : Long_Float;
      Y      : Long_Float;
      Width  : Long_Float;
      Height : Long_Float) return Godot.Rect2;

   function Get_Center (Self : Godot.Rect2) return Godot.Vector2;

   function Get_Area (Self : Godot.Rect2) return Long_Float;

   function Has_Area (Self : Godot.Rect2) return Boolean;

   function Has_Point (Self : Godot.Rect2; Point : Godot.Vector2) return Boolean;

   function Is_Equal_Approx (Self : Godot.Rect2; Rect : Godot.Rect2) return Boolean;

   function Is_Finite (Self : Godot.Rect2) return Boolean;

   function Intersects
     (Self            : Godot.Rect2;
      B               : Godot.Rect2;
      Include_Borders : Boolean := False) return Boolean;

   function Encloses (Self : Godot.Rect2; B : Godot.Rect2) return Boolean;

   function Intersection (Self : Godot.Rect2; B : Godot.Rect2) return Godot.Rect2;

   function Merge (Self : Godot.Rect2; B : Godot.Rect2) return Godot.Rect2;

   function Expand (Self : Godot.Rect2; To : Godot.Vector2) return Godot.Rect2;

   function Get_Support (Self : Godot.Rect2; Direction : Godot.Vector2) return Godot.Vector2;

   function Grow (Self : Godot.Rect2; Amount : Long_Float) return Godot.Rect2;

   function Grow_Side
     (Self   : Godot.Rect2;
      Side   : Long_Long_Integer;
      Amount : Long_Float) return Godot.Rect2;

   function Grow_Individual
     (Self   : Godot.Rect2;
      Left   : Long_Float;
      Top    : Long_Float;
      Right  : Long_Float;
      Bottom : Long_Float) return Godot.Rect2;

   function Abs_Value (Self : Godot.Rect2) return Godot.Rect2;

   function "*" (Left : Godot.Rect2; Right : Godot.Transform2D) return Godot.Rect2;

   ------------
   -- Rect2i --
   ------------

   function To_Rect2i (From : Godot.Rect2) return Godot.Rect2i;

   function To_Rect2i
     (X      : Long_Long_Integer;
      Y      : Long_Long_Integer;
      Width  : Long_Long_Integer;
      Height : Long_Long_Integer) return Godot.Rect2i;

   function Get_Center (Self : Godot.Rect2i) return Godot.Vector2i;

   function Get_Area (Self : Godot.Rect2i) return Long_Long_Integer;

   function Has_Area (Self : Godot.Rect2i) return Boolean;

   function Has_Point (Self : Godot.Rect2i; Point : Godot.Vector2i) return Boolean;

   function Intersects (Self : Godot.Rect2i; B : Godot.Rect2i) return Boolean;

   function Encloses (Self : Godot.Rect2i; B : Godot.Rect2i) return Boolean;

   function Intersection (Self : Godot.Rect2i; B : Godot.Rect2i) return Godot.Rect2i;

   function Merge (Self : Godot.Rect2i; B : Godot.Rect2i) return Godot.Rect2i;

   function Expand (Self : Godot.Rect2i; To : Godot.Vector2i) return Godot.Rect2i;

   function Grow (Self : Godot.Rect2i; Amount : Long_Long_Integer) return Godot.Rect2i;

   function Grow_Side
     (Self   : Godot.Rect2i;
      Side   : Long_Long_Integer;
      Amount : Long_Long_Integer) return Godot.Rect2i;

   function Grow_Individual
     (Self   : Godot.Rect2i;
      Left   : Long_Long_Integer;
      Top    : Long_Long_Integer;
      Right  : Long_Long_Integer;
      Bottom : Long_Long_Integer) return Godot.Rect2i;

   function Abs_Value (Self : Godot.Rect2i) return Godot.Rect2i;

   -------------
   -- Vector3 --
   -------------

   function To_Vector3 (From : Godot.Vector3i) return Godot.Vector3;

   function Min_Axis_Index (Self : Godot.Vector3) return Long_Long_Integer;

   function Max_Axis_Index (Self : Godot.Vector3) return Long_Long_Integer;

   function Angle_To (Self : Godot.Vector3; To : Godot.Vector3) return Long_Float;

   function Signed_Angle_To
     (Self : Godot.Vector3;
      To   : Godot.Vector3;
      Axis : Godot.Vector3) return Long_Float;

   function Direction_To (Self : Godot.Vector3; To : Godot.Vector3) return Godot.Vector3;

   function Distance_To (Self : Godot.Vector3; To : Godot.Vector3) return Long_Float;

   function Distance_Squared_To (Self : Godot.Vector3; To : Godot.Vector3) return Long_Float;

   function Length (Self : Godot.Vector3) return Long_Float;

   function Length_Squared (Self : Godot.Vector3) return Long_Float;

   function Limit_Length (Self : Godot.Vector3; Length : Long_Float := 1.0) return Godot.Vector3;

   function Normalized (Self : Godot.Vector3) return Godot.Vector3;

   function Is_Normalized (Self : Godot.Vector3) return Boolean;

   function Is_Equal_Approx (Self : Godot.Vector3; To : Godot.Vector3) return Boolean;

   function Is_Zero_Approx (Self : Godot.Vector3) return Boolean;

   function Is_Finite (Self : Godot.Vector3) return Boolean;

   function Inverse (Self : Godot.Vector3) return Godot.Vector3;

   function Clamp
     (Self : Godot.Vector3;
      Min  : Godot.Vector3;
      Max  : Godot.Vector3) return Godot.Vector3;

   function Clampf
     (Self : Godot.Vector3;
      Min  : Long_Float;
      Max  : Long_Float) return Godot.Vector3;

   function Snapped (Self : Godot.Vector3; Step : Godot.Vector3) return Godot.Vector3;

   function Snappedf (Self : Godot.Vector3; Step : Long_Float) return Godot.Vector3;

   function Rotated
     (Self  : Godot.Vector3;
      Axis  : Godot.Vector3;
      Angle : Long_Float) return Godot.Vector3;

   function Lerp
     (Self   : Godot.Vector3;
      To     : Godot.Vector3;
      Weight : Long_Float) return Godot.Vector3;

   function Slerp
     (Self   : Godot.Vector3;
      To     : Godot.Vector3;
      Weight : Long_Float) return Godot.Vector3;

   function Cubic_Interpolate
     (Self   : Godot.Vector3;
      B      : Godot.Vector3;
      Pre_A  : Godot.Vector3;
      Post_B : Godot.Vector3;
      Weight : Long_Float) return Godot.Vector3;

   function Cubic_Interpolate_In_Time
     (Self     : Godot.Vector3;
      B        : Godot.Vector3;
      Pre_A    : Godot.Vector3;
      Post_B   : Godot.Vector3;
      Weight   : Long_Float;
      B_T      : Long_Float;
      Pre_A_T  : Long_Float;
      Post_B_T : Long_Float) return Godot.Vector3;

   function Bezier_Interpolate
     (Self      : Godot.Vector3;
      Control_1 : Godot.Vector3;
      Control_2 : Godot.Vector3;
      End_Value : Godot.Vector3;
      T         : Long_Float) return Godot.Vector3;

   function Bezier_Derivative
     (Self      : Godot.Vector3;
      Control_1 : Godot.Vector3;
      Control_2 : Godot.Vector3;
      End_Value : Godot.Vector3;
      T         : Long_Float) return Godot.Vector3;

   function Move_Toward
     (Self        : Godot.Vector3;
      To          : Godot.Vector3;
      Delta_Value : Long_Float) return Godot.Vector3;

   function Dot (Self : Godot.Vector3; With_Value : Godot.Vector3) return Long_Float;

   function Cross (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Vector3;

   function Outer (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Basis;

   function Abs_Value (Self : Godot.Vector3) return Godot.Vector3;

   function Floor (Self : Godot.Vector3) return Godot.Vector3;

   function Ceil (Self : Godot.Vector3) return Godot.Vector3;

   function Round (Self : Godot.Vector3) return Godot.Vector3;

   function Posmod (Self : Godot.Vector3; Mod_Value : Long_Float) return Godot.Vector3;

   function Posmodv (Self : Godot.Vector3; Modv : Godot.Vector3) return Godot.Vector3;

   function Project (Self : Godot.Vector3; B : Godot.Vector3) return Godot.Vector3;

   function Slide (Self : Godot.Vector3; N : Godot.Vector3) return Godot.Vector3;

   function Bounce (Self : Godot.Vector3; N : Godot.Vector3) return Godot.Vector3;

   function Reflect (Self : Godot.Vector3; N : Godot.Vector3) return Godot.Vector3;

   function Sign (Self : Godot.Vector3) return Godot.Vector3;

   function Octahedron_Encode (Self : Godot.Vector3) return Godot.Vector2;

   function Min (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Vector3;

   function Minf (Self : Godot.Vector3; With_Value : Long_Float) return Godot.Vector3;

   function Max (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Vector3;

   function Maxf (Self : Godot.Vector3; With_Value : Long_Float) return Godot.Vector3;

   function Octahedron_Decode (Uv : Godot.Vector2) return Godot.Vector3;

   function "-" (Left : Godot.Vector3) return Godot.Vector3;

   function "+" (Left : Godot.Vector3) return Godot.Vector3;

   function "*" (Left : Godot.Vector3; Right : Long_Long_Integer) return Godot.Vector3;

   function "/" (Left : Godot.Vector3; Right : Long_Long_Integer) return Godot.Vector3;

   function "*" (Left : Godot.Vector3; Right : Long_Float) return Godot.Vector3;

   function "/" (Left : Godot.Vector3; Right : Long_Float) return Godot.Vector3;

   function "<" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean;

   function "<=" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean;

   function ">" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean;

   function ">=" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean;

   function "+" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3;

   function "-" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3;

   function "*" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3;

   function "/" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3;

   function "*" (Left : Godot.Vector3; Right : Godot.Quaternion) return Godot.Vector3;

   function "*" (Left : Godot.Vector3; Right : Godot.Basis) return Godot.Vector3;

   function "*" (Left : Godot.Vector3; Right : Godot.Transform3D) return Godot.Vector3;

   --------------
   -- Vector3i --
   --------------

   function To_Vector3i (From : Godot.Vector3) return Godot.Vector3i;

   function Min_Axis_Index (Self : Godot.Vector3i) return Long_Long_Integer;

   function Max_Axis_Index (Self : Godot.Vector3i) return Long_Long_Integer;

   function Distance_To (Self : Godot.Vector3i; To : Godot.Vector3i) return Long_Float;

   function Distance_Squared_To (Self : Godot.Vector3i; To : Godot.Vector3i) return Long_Long_Integer;

   function Length (Self : Godot.Vector3i) return Long_Float;

   function Length_Squared (Self : Godot.Vector3i) return Long_Long_Integer;

   function Sign (Self : Godot.Vector3i) return Godot.Vector3i;

   function Abs_Value (Self : Godot.Vector3i) return Godot.Vector3i;

   function Clamp
     (Self : Godot.Vector3i;
      Min  : Godot.Vector3i;
      Max  : Godot.Vector3i) return Godot.Vector3i;

   function Clampi
     (Self : Godot.Vector3i;
      Min  : Long_Long_Integer;
      Max  : Long_Long_Integer) return Godot.Vector3i;

   function Snapped (Self : Godot.Vector3i; Step : Godot.Vector3i) return Godot.Vector3i;

   function Snappedi (Self : Godot.Vector3i; Step : Long_Long_Integer) return Godot.Vector3i;

   function Min (Self : Godot.Vector3i; With_Value : Godot.Vector3i) return Godot.Vector3i;

   function Mini (Self : Godot.Vector3i; With_Value : Long_Long_Integer) return Godot.Vector3i;

   function Max (Self : Godot.Vector3i; With_Value : Godot.Vector3i) return Godot.Vector3i;

   function Maxi (Self : Godot.Vector3i; With_Value : Long_Long_Integer) return Godot.Vector3i;

   function "-" (Left : Godot.Vector3i) return Godot.Vector3i;

   function "+" (Left : Godot.Vector3i) return Godot.Vector3i;

   function "*" (Left : Godot.Vector3i; Right : Long_Long_Integer) return Godot.Vector3i;

   function "/" (Left : Godot.Vector3i; Right : Long_Long_Integer) return Godot.Vector3i;

   function "rem" (Left : Godot.Vector3i; Right : Long_Long_Integer) return Godot.Vector3i;

   function "*" (Left : Godot.Vector3i; Right : Long_Float) return Godot.Vector3;

   function "/" (Left : Godot.Vector3i; Right : Long_Float) return Godot.Vector3;

   function "<" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean;

   function "<=" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean;

   function ">" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean;

   function ">=" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean;

   function "+" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i;

   function "-" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i;

   function "*" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i;

   function "/" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i;

   function "rem" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i;

   -----------------
   -- Transform2D --
   -----------------

   function To_Transform2D (Rotation : Long_Float; Position : Godot.Vector2) return Godot.Transform2D;

   function To_Transform2D
     (Rotation : Long_Float;
      Scale    : Godot.Vector2;
      Skew     : Long_Float;
      Position : Godot.Vector2) return Godot.Transform2D;

   function Inverse (Self : Godot.Transform2D) return Godot.Transform2D;

   function Affine_Inverse (Self : Godot.Transform2D) return Godot.Transform2D;

   function Get_Rotation (Self : Godot.Transform2D) return Long_Float;

   function Get_Origin (Self : Godot.Transform2D) return Godot.Vector2;

   function Get_Scale (Self : Godot.Transform2D) return Godot.Vector2;

   function Get_Skew (Self : Godot.Transform2D) return Long_Float;

   function Orthonormalized (Self : Godot.Transform2D) return Godot.Transform2D;

   function Rotated (Self : Godot.Transform2D; Angle : Long_Float) return Godot.Transform2D;

   function Rotated_Local (Self : Godot.Transform2D; Angle : Long_Float) return Godot.Transform2D;

   function Scaled (Self : Godot.Transform2D; Scale : Godot.Vector2) return Godot.Transform2D;

   function Scaled_Local (Self : Godot.Transform2D; Scale : Godot.Vector2) return Godot.Transform2D;

   function Translated (Self : Godot.Transform2D; Offset : Godot.Vector2) return Godot.Transform2D;

   function Translated_Local (Self : Godot.Transform2D; Offset : Godot.Vector2) return Godot.Transform2D;

   function Determinant (Self : Godot.Transform2D) return Long_Float;

   function Basis_Xform (Self : Godot.Transform2D; V : Godot.Vector2) return Godot.Vector2;

   function Basis_Xform_Inv (Self : Godot.Transform2D; V : Godot.Vector2) return Godot.Vector2;

   function Interpolate_With
     (Self   : Godot.Transform2D;
      Xform  : Godot.Transform2D;
      Weight : Long_Float) return Godot.Transform2D;

   function Is_Conformal (Self : Godot.Transform2D) return Boolean;

   function Is_Equal_Approx (Self : Godot.Transform2D; Xform : Godot.Transform2D) return Boolean;

   function Is_Finite (Self : Godot.Transform2D) return Boolean;

   function Looking_At
     (Self   : Godot.Transform2D;
      Target : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) return Godot.Transform2D;

   function "*" (Left : Godot.Transform2D; Right : Long_Long_Integer) return Godot.Transform2D;

   function "/" (Left : Godot.Transform2D; Right : Long_Long_Integer) return Godot.Transform2D;

   function "*" (Left : Godot.Transform2D; Right : Long_Float) return Godot.Transform2D;

   function "/" (Left : Godot.Transform2D; Right : Long_Float) return Godot.Transform2D;

   function "*" (Left : Godot.Transform2D; Right : Godot.Vector2) return Godot.Vector2;

   function "*" (Left : Godot.Transform2D; Right : Godot.Rect2) return Godot.Rect2;

   function "*" (Left : Godot.Transform2D; Right : Godot.Transform2D) return Godot.Transform2D;

   function "*" (Left : Godot.Transform2D; Right : Godot.PackedVector2Array) return Godot.PackedVector2Array;

   -------------
   -- Vector4 --
   -------------

   function To_Vector4 (From : Godot.Vector4i) return Godot.Vector4;

   function Min_Axis_Index (Self : Godot.Vector4) return Long_Long_Integer;

   function Max_Axis_Index (Self : Godot.Vector4) return Long_Long_Integer;

   function Length (Self : Godot.Vector4) return Long_Float;

   function Length_Squared (Self : Godot.Vector4) return Long_Float;

   function Abs_Value (Self : Godot.Vector4) return Godot.Vector4;

   function Sign (Self : Godot.Vector4) return Godot.Vector4;

   function Floor (Self : Godot.Vector4) return Godot.Vector4;

   function Ceil (Self : Godot.Vector4) return Godot.Vector4;

   function Round (Self : Godot.Vector4) return Godot.Vector4;

   function Lerp
     (Self   : Godot.Vector4;
      To     : Godot.Vector4;
      Weight : Long_Float) return Godot.Vector4;

   function Cubic_Interpolate
     (Self   : Godot.Vector4;
      B      : Godot.Vector4;
      Pre_A  : Godot.Vector4;
      Post_B : Godot.Vector4;
      Weight : Long_Float) return Godot.Vector4;

   function Cubic_Interpolate_In_Time
     (Self     : Godot.Vector4;
      B        : Godot.Vector4;
      Pre_A    : Godot.Vector4;
      Post_B   : Godot.Vector4;
      Weight   : Long_Float;
      B_T      : Long_Float;
      Pre_A_T  : Long_Float;
      Post_B_T : Long_Float) return Godot.Vector4;

   function Posmod (Self : Godot.Vector4; Mod_Value : Long_Float) return Godot.Vector4;

   function Posmodv (Self : Godot.Vector4; Modv : Godot.Vector4) return Godot.Vector4;

   function Snapped (Self : Godot.Vector4; Step : Godot.Vector4) return Godot.Vector4;

   function Snappedf (Self : Godot.Vector4; Step : Long_Float) return Godot.Vector4;

   function Clamp
     (Self : Godot.Vector4;
      Min  : Godot.Vector4;
      Max  : Godot.Vector4) return Godot.Vector4;

   function Clampf
     (Self : Godot.Vector4;
      Min  : Long_Float;
      Max  : Long_Float) return Godot.Vector4;

   function Normalized (Self : Godot.Vector4) return Godot.Vector4;

   function Is_Normalized (Self : Godot.Vector4) return Boolean;

   function Direction_To (Self : Godot.Vector4; To : Godot.Vector4) return Godot.Vector4;

   function Distance_To (Self : Godot.Vector4; To : Godot.Vector4) return Long_Float;

   function Distance_Squared_To (Self : Godot.Vector4; To : Godot.Vector4) return Long_Float;

   function Dot (Self : Godot.Vector4; With_Value : Godot.Vector4) return Long_Float;

   function Inverse (Self : Godot.Vector4) return Godot.Vector4;

   function Is_Equal_Approx (Self : Godot.Vector4; To : Godot.Vector4) return Boolean;

   function Is_Zero_Approx (Self : Godot.Vector4) return Boolean;

   function Is_Finite (Self : Godot.Vector4) return Boolean;

   function Min (Self : Godot.Vector4; With_Value : Godot.Vector4) return Godot.Vector4;

   function Minf (Self : Godot.Vector4; With_Value : Long_Float) return Godot.Vector4;

   function Max (Self : Godot.Vector4; With_Value : Godot.Vector4) return Godot.Vector4;

   function Maxf (Self : Godot.Vector4; With_Value : Long_Float) return Godot.Vector4;

   function "-" (Left : Godot.Vector4) return Godot.Vector4;

   function "+" (Left : Godot.Vector4) return Godot.Vector4;

   function "*" (Left : Godot.Vector4; Right : Long_Long_Integer) return Godot.Vector4;

   function "/" (Left : Godot.Vector4; Right : Long_Long_Integer) return Godot.Vector4;

   function "*" (Left : Godot.Vector4; Right : Long_Float) return Godot.Vector4;

   function "/" (Left : Godot.Vector4; Right : Long_Float) return Godot.Vector4;

   function "<" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean;

   function "<=" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean;

   function ">" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean;

   function ">=" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean;

   function "+" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4;

   function "-" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4;

   function "*" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4;

   function "/" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4;

   function "*" (Left : Godot.Vector4; Right : Godot.Projection) return Godot.Vector4;

   --------------
   -- Vector4i --
   --------------

   function To_Vector4i (From : Godot.Vector4) return Godot.Vector4i;

   function Min_Axis_Index (Self : Godot.Vector4i) return Long_Long_Integer;

   function Max_Axis_Index (Self : Godot.Vector4i) return Long_Long_Integer;

   function Length (Self : Godot.Vector4i) return Long_Float;

   function Length_Squared (Self : Godot.Vector4i) return Long_Long_Integer;

   function Sign (Self : Godot.Vector4i) return Godot.Vector4i;

   function Abs_Value (Self : Godot.Vector4i) return Godot.Vector4i;

   function Clamp
     (Self : Godot.Vector4i;
      Min  : Godot.Vector4i;
      Max  : Godot.Vector4i) return Godot.Vector4i;

   function Clampi
     (Self : Godot.Vector4i;
      Min  : Long_Long_Integer;
      Max  : Long_Long_Integer) return Godot.Vector4i;

   function Snapped (Self : Godot.Vector4i; Step : Godot.Vector4i) return Godot.Vector4i;

   function Snappedi (Self : Godot.Vector4i; Step : Long_Long_Integer) return Godot.Vector4i;

   function Min (Self : Godot.Vector4i; With_Value : Godot.Vector4i) return Godot.Vector4i;

   function Mini (Self : Godot.Vector4i; With_Value : Long_Long_Integer) return Godot.Vector4i;

   function Max (Self : Godot.Vector4i; With_Value : Godot.Vector4i) return Godot.Vector4i;

   function Maxi (Self : Godot.Vector4i; With_Value : Long_Long_Integer) return Godot.Vector4i;

   function Distance_To (Self : Godot.Vector4i; To : Godot.Vector4i) return Long_Float;

   function Distance_Squared_To (Self : Godot.Vector4i; To : Godot.Vector4i) return Long_Long_Integer;

   function "-" (Left : Godot.Vector4i) return Godot.Vector4i;

   function "+" (Left : Godot.Vector4i) return Godot.Vector4i;

   function "*" (Left : Godot.Vector4i; Right : Long_Long_Integer) return Godot.Vector4i;

   function "/" (Left : Godot.Vector4i; Right : Long_Long_Integer) return Godot.Vector4i;

   function "rem" (Left : Godot.Vector4i; Right : Long_Long_Integer) return Godot.Vector4i;

   function "*" (Left : Godot.Vector4i; Right : Long_Float) return Godot.Vector4;

   function "/" (Left : Godot.Vector4i; Right : Long_Float) return Godot.Vector4;

   function "<" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean;

   function "<=" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean;

   function ">" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean;

   function ">=" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean;

   function "+" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i;

   function "-" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i;

   function "*" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i;

   function "/" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i;

   function "rem" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i;

   -----------
   -- Plane --
   -----------

   function To_Plane (Normal : Godot.Vector3) return Godot.Plane;

   function To_Plane (Normal : Godot.Vector3; Point : Godot.Vector3) return Godot.Plane;

   function To_Plane
     (Point_1 : Godot.Vector3;
      Point_2 : Godot.Vector3;
      Point_3 : Godot.Vector3) return Godot.Plane;

   function To_Plane
     (A : Long_Float;
      B : Long_Float;
      C : Long_Float;
      D : Long_Float) return Godot.Plane;

   function Normalized (Self : Godot.Plane) return Godot.Plane;

   function Get_Center (Self : Godot.Plane) return Godot.Vector3;

   function Is_Equal_Approx (Self : Godot.Plane; To_Plane : Godot.Plane) return Boolean;

   function Is_Finite (Self : Godot.Plane) return Boolean;

   function Is_Point_Over (Self : Godot.Plane; Point : Godot.Vector3) return Boolean;

   function Distance_To (Self : Godot.Plane; Point : Godot.Vector3) return Long_Float;

   function Has_Point
     (Self      : Godot.Plane;
      Point     : Godot.Vector3;
      Tolerance : Long_Float := 1.0E-5) return Boolean;

   function Project (Self : Godot.Plane; Point : Godot.Vector3) return Godot.Vector3;

   function Intersect_3
     (Self : Godot.Plane;
      B    : Godot.Plane;
      C    : Godot.Plane) return Godot.Variant;

   function Intersects_Ray
     (Self : Godot.Plane;
      From : Godot.Vector3;
      Dir  : Godot.Vector3) return Godot.Variant;

   function Intersects_Segment
     (Self : Godot.Plane;
      From : Godot.Vector3;
      To   : Godot.Vector3) return Godot.Variant;

   function "-" (Left : Godot.Plane) return Godot.Plane;

   function "+" (Left : Godot.Plane) return Godot.Plane;

   function "*" (Left : Godot.Plane; Right : Godot.Transform3D) return Godot.Plane;

   ----------------
   -- Quaternion --
   ----------------

   function To_Quaternion (From : Godot.Basis) return Godot.Quaternion;

   function To_Quaternion (Axis : Godot.Vector3; Angle : Long_Float) return Godot.Quaternion;

   function To_Quaternion (Arc_From : Godot.Vector3; Arc_To : Godot.Vector3) return Godot.Quaternion;

   function Length (Self : Godot.Quaternion) return Long_Float;

   function Length_Squared (Self : Godot.Quaternion) return Long_Float;

   function Normalized (Self : Godot.Quaternion) return Godot.Quaternion;

   function Is_Normalized (Self : Godot.Quaternion) return Boolean;

   function Is_Equal_Approx (Self : Godot.Quaternion; To : Godot.Quaternion) return Boolean;

   function Is_Finite (Self : Godot.Quaternion) return Boolean;

   function Inverse (Self : Godot.Quaternion) return Godot.Quaternion;

   function Log (Self : Godot.Quaternion) return Godot.Quaternion;

   function Exp (Self : Godot.Quaternion) return Godot.Quaternion;

   function Angle_To (Self : Godot.Quaternion; To : Godot.Quaternion) return Long_Float;

   function Dot (Self : Godot.Quaternion; With_Value : Godot.Quaternion) return Long_Float;

   function Slerp
     (Self   : Godot.Quaternion;
      To     : Godot.Quaternion;
      Weight : Long_Float) return Godot.Quaternion;

   function Slerpni
     (Self   : Godot.Quaternion;
      To     : Godot.Quaternion;
      Weight : Long_Float) return Godot.Quaternion;

   function Spherical_Cubic_Interpolate
     (Self   : Godot.Quaternion;
      B      : Godot.Quaternion;
      Pre_A  : Godot.Quaternion;
      Post_B : Godot.Quaternion;
      Weight : Long_Float) return Godot.Quaternion;

   function Spherical_Cubic_Interpolate_In_Time
     (Self     : Godot.Quaternion;
      B        : Godot.Quaternion;
      Pre_A    : Godot.Quaternion;
      Post_B   : Godot.Quaternion;
      Weight   : Long_Float;
      B_T      : Long_Float;
      Pre_A_T  : Long_Float;
      Post_B_T : Long_Float) return Godot.Quaternion;

   function Get_Euler (Self : Godot.Quaternion; Order : Long_Long_Integer := 2) return Godot.Vector3;

   function From_Euler (Euler : Godot.Vector3) return Godot.Quaternion;

   function Get_Axis (Self : Godot.Quaternion) return Godot.Vector3;

   function Get_Angle (Self : Godot.Quaternion) return Long_Float;

   function "-" (Left : Godot.Quaternion) return Godot.Quaternion;

   function "+" (Left : Godot.Quaternion) return Godot.Quaternion;

   function "*" (Left : Godot.Quaternion; Right : Long_Long_Integer) return Godot.Quaternion;

   function "/" (Left : Godot.Quaternion; Right : Long_Long_Integer) return Godot.Quaternion;

   function "*" (Left : Godot.Quaternion; Right : Long_Float) return Godot.Quaternion;

   function "/" (Left : Godot.Quaternion; Right : Long_Float) return Godot.Quaternion;

   function "*" (Left : Godot.Quaternion; Right : Godot.Vector3) return Godot.Vector3;

   function "+" (Left : Godot.Quaternion; Right : Godot.Quaternion) return Godot.Quaternion;

   function "-" (Left : Godot.Quaternion; Right : Godot.Quaternion) return Godot.Quaternion;

   function "*" (Left : Godot.Quaternion; Right : Godot.Quaternion) return Godot.Quaternion;

   ----------
   -- AABB --
   ----------

   function Abs_Value (Self : Godot.AABB) return Godot.AABB;

   function Get_Center (Self : Godot.AABB) return Godot.Vector3;

   function Get_Volume (Self : Godot.AABB) return Long_Float;

   function Has_Volume (Self : Godot.AABB) return Boolean;

   function Has_Surface (Self : Godot.AABB) return Boolean;

   function Has_Point (Self : Godot.AABB; Point : Godot.Vector3) return Boolean;

   function Is_Equal_Approx (Self : Godot.AABB; Aabb_Value : Godot.AABB) return Boolean;

   function Is_Finite (Self : Godot.AABB) return Boolean;

   function Intersects (Self : Godot.AABB; With_Value : Godot.AABB) return Boolean;

   function Encloses (Self : Godot.AABB; With_Value : Godot.AABB) return Boolean;

   function Intersects_Plane (Self : Godot.AABB; Plane_Value : Godot.Plane) return Boolean;

   function Intersection (Self : Godot.AABB; With_Value : Godot.AABB) return Godot.AABB;

   function Merge (Self : Godot.AABB; With_Value : Godot.AABB) return Godot.AABB;

   function Expand (Self : Godot.AABB; To_Point : Godot.Vector3) return Godot.AABB;

   function Grow (Self : Godot.AABB; By : Long_Float) return Godot.AABB;

   function Get_Support (Self : Godot.AABB; Direction : Godot.Vector3) return Godot.Vector3;

   function Get_Longest_Axis (Self : Godot.AABB) return Godot.Vector3;

   function Get_Longest_Axis_Index (Self : Godot.AABB) return Long_Long_Integer;

   function Get_Longest_Axis_Size (Self : Godot.AABB) return Long_Float;

   function Get_Shortest_Axis (Self : Godot.AABB) return Godot.Vector3;

   function Get_Shortest_Axis_Index (Self : Godot.AABB) return Long_Long_Integer;

   function Get_Shortest_Axis_Size (Self : Godot.AABB) return Long_Float;

   function Get_Endpoint (Self : Godot.AABB; Idx : Long_Long_Integer) return Godot.Vector3;

   function Intersects_Segment
     (Self : Godot.AABB;
      From : Godot.Vector3;
      To   : Godot.Vector3) return Godot.Variant;

   function Intersects_Ray
     (Self : Godot.AABB;
      From : Godot.Vector3;
      Dir  : Godot.Vector3) return Godot.Variant;

   function "*" (Left : Godot.AABB; Right : Godot.Transform3D) return Godot.AABB;

   -----------
   -- Basis --
   -----------

   function To_Basis (From : Godot.Quaternion) return Godot.Basis;

   function To_Basis (Axis : Godot.Vector3; Angle : Long_Float) return Godot.Basis;

   function Inverse (Self : Godot.Basis) return Godot.Basis;

   function Transposed (Self : Godot.Basis) return Godot.Basis;

   function Orthonormalized (Self : Godot.Basis) return Godot.Basis;

   function Determinant (Self : Godot.Basis) return Long_Float;

   function Rotated
     (Self  : Godot.Basis;
      Axis  : Godot.Vector3;
      Angle : Long_Float) return Godot.Basis;

   function Scaled (Self : Godot.Basis; Scale : Godot.Vector3) return Godot.Basis;

   function Scaled_Local (Self : Godot.Basis; Scale : Godot.Vector3) return Godot.Basis;

   function Get_Scale (Self : Godot.Basis) return Godot.Vector3;

   function Get_Euler (Self : Godot.Basis; Order : Long_Long_Integer := 2) return Godot.Vector3;

   function Tdotx (Self : Godot.Basis; With_Value : Godot.Vector3) return Long_Float;

   function Tdoty (Self : Godot.Basis; With_Value : Godot.Vector3) return Long_Float;

   function Tdotz (Self : Godot.Basis; With_Value : Godot.Vector3) return Long_Float;

   function Slerp
     (Self   : Godot.Basis;
      To     : Godot.Basis;
      Weight : Long_Float) return Godot.Basis;

   function Is_Conformal (Self : Godot.Basis) return Boolean;

   function Is_Equal_Approx (Self : Godot.Basis; B : Godot.Basis) return Boolean;

   function Is_Finite (Self : Godot.Basis) return Boolean;

   function Is_Orthonormal (Self : Godot.Basis) return Boolean;

   function Get_Rotation_Quaternion (Self : Godot.Basis) return Godot.Quaternion;

   function Looking_At
     (Target          : Godot.Vector3;
      Up              : Godot.Vector3 := Godot.Vector3'(0.0, 1.0, 0.0);
      Use_Model_Front : Boolean := False) return Godot.Basis;

   function From_Scale (Scale : Godot.Vector3) return Godot.Basis;

   function From_Euler (Euler : Godot.Vector3; Order : Long_Long_Integer := 2) return Godot.Basis;

   function "*" (Left : Godot.Basis; Right : Long_Long_Integer) return Godot.Basis;

   function "/" (Left : Godot.Basis; Right : Long_Long_Integer) return Godot.Basis;

   function "*" (Left : Godot.Basis; Right : Long_Float) return Godot.Basis;

   function "/" (Left : Godot.Basis; Right : Long_Float) return Godot.Basis;

   function "*" (Left : Godot.Basis; Right : Godot.Vector3) return Godot.Vector3;

   function "*" (Left : Godot.Basis; Right : Godot.Basis) return Godot.Basis;

   -----------------
   -- Transform3D --
   -----------------

   function To_Transform3D
     (X_Axis : Godot.Vector3;
      Y_Axis : Godot.Vector3;
      Z_Axis : Godot.Vector3;
      Origin : Godot.Vector3) return Godot.Transform3D;

   function To_Transform3D (From : Godot.Projection) return Godot.Transform3D;

   function Inverse (Self : Godot.Transform3D) return Godot.Transform3D;

   function Affine_Inverse (Self : Godot.Transform3D) return Godot.Transform3D;

   function Orthonormalized (Self : Godot.Transform3D) return Godot.Transform3D;

   function Rotated
     (Self  : Godot.Transform3D;
      Axis  : Godot.Vector3;
      Angle : Long_Float) return Godot.Transform3D;

   function Rotated_Local
     (Self  : Godot.Transform3D;
      Axis  : Godot.Vector3;
      Angle : Long_Float) return Godot.Transform3D;

   function Scaled (Self : Godot.Transform3D; Scale : Godot.Vector3) return Godot.Transform3D;

   function Scaled_Local (Self : Godot.Transform3D; Scale : Godot.Vector3) return Godot.Transform3D;

   function Translated (Self : Godot.Transform3D; Offset : Godot.Vector3) return Godot.Transform3D;

   function Translated_Local (Self : Godot.Transform3D; Offset : Godot.Vector3) return Godot.Transform3D;

   function Looking_At
     (Self            : Godot.Transform3D;
      Target          : Godot.Vector3;
      Up              : Godot.Vector3 := Godot.Vector3'(0.0, 1.0, 0.0);
      Use_Model_Front : Boolean := False) return Godot.Transform3D;

   function Interpolate_With
     (Self   : Godot.Transform3D;
      Xform  : Godot.Transform3D;
      Weight : Long_Float) return Godot.Transform3D;

   function Is_Equal_Approx (Self : Godot.Transform3D; Xform : Godot.Transform3D) return Boolean;

   function Is_Finite (Self : Godot.Transform3D) return Boolean;

   function "*" (Left : Godot.Transform3D; Right : Long_Long_Integer) return Godot.Transform3D;

   function "/" (Left : Godot.Transform3D; Right : Long_Long_Integer) return Godot.Transform3D;

   function "*" (Left : Godot.Transform3D; Right : Long_Float) return Godot.Transform3D;

   function "/" (Left : Godot.Transform3D; Right : Long_Float) return Godot.Transform3D;

   function "*" (Left : Godot.Transform3D; Right : Godot.Vector3) return Godot.Vector3;

   function "*" (Left : Godot.Transform3D; Right : Godot.Plane) return Godot.Plane;

   function "*" (Left : Godot.Transform3D; Right : Godot.AABB) return Godot.AABB;

   function "*" (Left : Godot.Transform3D; Right : Godot.Transform3D) return Godot.Transform3D;

   function "*" (Left : Godot.Transform3D; Right : Godot.PackedVector3Array) return Godot.PackedVector3Array;

   ----------------
   -- Projection --
   ----------------

   function To_Projection (From : Godot.Transform3D) return Godot.Projection;

   function Create_Depth_Correction (Flip_Y : Boolean) return Godot.Projection;

   function Create_Light_Atlas_Rect (Rect : Godot.Rect2) return Godot.Projection;

   function Create_Perspective
     (Fovy     : Long_Float;
      Aspect   : Long_Float;
      Z_Near   : Long_Float;
      Z_Far    : Long_Float;
      Flip_Fov : Boolean := False) return Godot.Projection;

   function Create_Perspective_Hmd
     (Fovy             : Long_Float;
      Aspect           : Long_Float;
      Z_Near           : Long_Float;
      Z_Far            : Long_Float;
      Flip_Fov         : Boolean;
      Eye              : Long_Long_Integer;
      Intraocular_Dist : Long_Float;
      Convergence_Dist : Long_Float) return Godot.Projection;

   function Create_For_Hmd
     (Eye              : Long_Long_Integer;
      Aspect           : Long_Float;
      Intraocular_Dist : Long_Float;
      Display_Width    : Long_Float;
      Display_To_Lens  : Long_Float;
      Oversample       : Long_Float;
      Z_Near           : Long_Float;
      Z_Far            : Long_Float) return Godot.Projection;

   function Create_Orthogonal
     (Left   : Long_Float;
      Right  : Long_Float;
      Bottom : Long_Float;
      Top    : Long_Float;
      Z_Near : Long_Float;
      Z_Far  : Long_Float) return Godot.Projection;

   function Create_Orthogonal_Aspect
     (Size     : Long_Float;
      Aspect   : Long_Float;
      Z_Near   : Long_Float;
      Z_Far    : Long_Float;
      Flip_Fov : Boolean := False) return Godot.Projection;

   function Create_Frustum
     (Left   : Long_Float;
      Right  : Long_Float;
      Bottom : Long_Float;
      Top    : Long_Float;
      Z_Near : Long_Float;
      Z_Far  : Long_Float) return Godot.Projection;

   function Create_Frustum_Aspect
     (Size     : Long_Float;
      Aspect   : Long_Float;
      Offset   : Godot.Vector2;
      Z_Near   : Long_Float;
      Z_Far    : Long_Float;
      Flip_Fov : Boolean := False) return Godot.Projection;

   function Create_Fit_Aabb (Aabb_Value : Godot.AABB) return Godot.Projection;

   function Determinant (Self : Godot.Projection) return Long_Float;

   function Perspective_Znear_Adjusted (Self : Godot.Projection; New_Znear : Long_Float) return Godot.Projection;

   function Get_Projection_Plane (Self : Godot.Projection; Plane_Value : Long_Long_Integer) return Godot.Plane;

   function Flipped_Y (Self : Godot.Projection) return Godot.Projection;

   function Jitter_Offseted (Self : Godot.Projection; Offset : Godot.Vector2) return Godot.Projection;

   function Get_Fovy (Fovx : Long_Float; Aspect : Long_Float) return Long_Float;

   function Get_Z_Far (Self : Godot.Projection) return Long_Float;

   function Get_Z_Near (Self : Godot.Projection) return Long_Float;

   function Get_Aspect (Self : Godot.Projection) return Long_Float;

   function Get_Fov (Self : Godot.Projection) return Long_Float;

   function Is_Orthogonal (Self : Godot.Projection) return Boolean;

   function Get_Viewport_Half_Extents (Self : Godot.Projection) return Godot.Vector2;

   function Get_Far_Plane_Half_Extents (Self : Godot.Projection) return Godot.Vector2;

   function Inverse (Self : Godot.Projection) return Godot.Projection;

   function Get_Pixels_Per_Meter
     (Self            : Godot.Projection;
      For_Pixel_Width : Long_Long_Integer) return Long_Long_Integer;

   function Get_Lod_Multiplier (Self : Godot.Projection) return Long_Float;

   function "*" (Left : Godot.Projection; Right : Godot.Vector4) return Godot.Vector4;

   function "*" (Left : Godot.Projection; Right : Godot.Projection) return Godot.Projection;

   -----------
   -- Color --
   -----------

   function To_Color (From : Godot.Color; Alpha : Long_Float) return Godot.Color;

   function To_Color
     (R : Long_Float;
      G : Long_Float;
      B : Long_Float) return Godot.Color;

   function To_Color (Code : Godot.GString) return Godot.Color;

   function To_Color (Code : Godot.GString; Alpha : Long_Float) return Godot.Color;

   function To_Argb_32 (Self : Godot.Color) return Long_Long_Integer;

   function To_Abgr_32 (Self : Godot.Color) return Long_Long_Integer;

   function To_Rgba_32 (Self : Godot.Color) return Long_Long_Integer;

   function To_Argb_64 (Self : Godot.Color) return Long_Long_Integer;

   function To_Abgr_64 (Self : Godot.Color) return Long_Long_Integer;

   function To_Rgba_64 (Self : Godot.Color) return Long_Long_Integer;

   function To_Html (Self : Godot.Color; With_Alpha : Boolean := True) return Godot.GString;

   function Clamp
     (Self : Godot.Color;
      Min  : Godot.Color := Godot.Color'(0.0, 0.0, 0.0, 0.0);
      Max  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0)) return Godot.Color;

   function Inverted (Self : Godot.Color) return Godot.Color;

   function Lerp
     (Self   : Godot.Color;
      To     : Godot.Color;
      Weight : Long_Float) return Godot.Color;

   function Lightened (Self : Godot.Color; Amount : Long_Float) return Godot.Color;

   function Darkened (Self : Godot.Color; Amount : Long_Float) return Godot.Color;

   function Blend (Self : Godot.Color; Over : Godot.Color) return Godot.Color;

   function Get_Luminance (Self : Godot.Color) return Long_Float;

   function Srgb_To_Linear (Self : Godot.Color) return Godot.Color;

   function Linear_To_Srgb (Self : Godot.Color) return Godot.Color;

   function Is_Equal_Approx (Self : Godot.Color; To : Godot.Color) return Boolean;

   function Hex (Hex_Value : Long_Long_Integer) return Godot.Color;

   function Hex_64 (Hex : Long_Long_Integer) return Godot.Color;

   function Html (Rgba : Godot.GString) return Godot.Color;

   function Html_Is_Valid (Color : Godot.GString) return Boolean;

   function From_String (Str : Godot.GString; Default : Godot.Color) return Godot.Color;

   function From_Hsv
     (H     : Long_Float;
      S     : Long_Float;
      V     : Long_Float;
      Alpha : Long_Float := 1.0) return Godot.Color;

   function From_Ok_Hsl
     (H     : Long_Float;
      S     : Long_Float;
      L     : Long_Float;
      Alpha : Long_Float := 1.0) return Godot.Color;

   function From_Rgbe_9995 (Rgbe : Long_Long_Integer) return Godot.Color;

   function From_Rgba_8
     (R_8 : Long_Long_Integer;
      G_8 : Long_Long_Integer;
      B_8 : Long_Long_Integer;
      A_8 : Long_Long_Integer := 255) return Godot.Color;

   function "-" (Left : Godot.Color) return Godot.Color;

   function "+" (Left : Godot.Color) return Godot.Color;

   function "*" (Left : Godot.Color; Right : Long_Long_Integer) return Godot.Color;

   function "/" (Left : Godot.Color; Right : Long_Long_Integer) return Godot.Color;

   function "*" (Left : Godot.Color; Right : Long_Float) return Godot.Color;

   function "/" (Left : Godot.Color; Right : Long_Float) return Godot.Color;

   function "+" (Left : Godot.Color; Right : Godot.Color) return Godot.Color;

   function "-" (Left : Godot.Color; Right : Godot.Color) return Godot.Color;

   function "*" (Left : Godot.Color; Right : Godot.Color) return Godot.Color;

   function "/" (Left : Godot.Color; Right : Godot.Color) return Godot.Color;

   ----------------
   -- StringName --
   ----------------

   function To_StringName (From : Godot.GString) return Godot.StringName;

   function Casecmp_To (Self : Godot.StringName; To : Godot.GString) return Long_Long_Integer;

   function Nocasecmp_To (Self : Godot.StringName; To : Godot.GString) return Long_Long_Integer;

   function Naturalcasecmp_To (Self : Godot.StringName; To : Godot.GString) return Long_Long_Integer;

   function Naturalnocasecmp_To (Self : Godot.StringName; To : Godot.GString) return Long_Long_Integer;

   function Filecasecmp_To (Self : Godot.StringName; To : Godot.GString) return Long_Long_Integer;

   function Filenocasecmp_To (Self : Godot.StringName; To : Godot.GString) return Long_Long_Integer;

   function Length (Self : Godot.StringName) return Long_Long_Integer;

   function Substr
     (Self : Godot.StringName;
      From : Long_Long_Integer;
      Len  : Long_Long_Integer := -1) return Godot.GString;

   function Get_Slice
     (Self      : Godot.StringName;
      Delimiter : Godot.GString;
      Slice     : Long_Long_Integer) return Godot.GString;

   function Get_Slicec
     (Self      : Godot.StringName;
      Delimiter : Long_Long_Integer;
      Slice     : Long_Long_Integer) return Godot.GString;

   function Get_Slice_Count (Self : Godot.StringName; Delimiter : Godot.GString) return Long_Long_Integer;

   function Find
     (Self : Godot.StringName;
      What : Godot.GString;
      From : Long_Long_Integer := 0) return Long_Long_Integer;

   function Findn
     (Self : Godot.StringName;
      What : Godot.GString;
      From : Long_Long_Integer := 0) return Long_Long_Integer;

   function Count
     (Self : Godot.StringName;
      What : Godot.GString;
      From : Long_Long_Integer := 0;
      To   : Long_Long_Integer := 0) return Long_Long_Integer;

   function Countn
     (Self : Godot.StringName;
      What : Godot.GString;
      From : Long_Long_Integer := 0;
      To   : Long_Long_Integer := 0) return Long_Long_Integer;

   function Rfind
     (Self : Godot.StringName;
      What : Godot.GString;
      From : Long_Long_Integer := -1) return Long_Long_Integer;

   function Rfindn
     (Self : Godot.StringName;
      What : Godot.GString;
      From : Long_Long_Integer := -1) return Long_Long_Integer;

   function Match (Self : Godot.StringName; Expr : Godot.GString) return Boolean;

   function Matchn (Self : Godot.StringName; Expr : Godot.GString) return Boolean;

   function Begins_With (Self : Godot.StringName; Text : Godot.GString) return Boolean;

   function Ends_With (Self : Godot.StringName; Text : Godot.GString) return Boolean;

   function Is_Subsequence_Of (Self : Godot.StringName; Text : Godot.GString) return Boolean;

   function Is_Subsequence_Ofn (Self : Godot.StringName; Text : Godot.GString) return Boolean;

   function Bigrams (Self : Godot.StringName) return Godot.PackedStringArray;

   function Similarity (Self : Godot.StringName; Text : Godot.GString) return Long_Float;

   function Format
     (Self        : Godot.StringName;
      Values      : Godot.Variant;
      Placeholder : Godot.GString := +"{_}") return Godot.GString;

   function Replace
     (Self    : Godot.StringName;
      What    : Godot.GString;
      Forwhat : Godot.GString) return Godot.GString;

   function Replacen
     (Self    : Godot.StringName;
      What    : Godot.GString;
      Forwhat : Godot.GString) return Godot.GString;

   function Replace_Char
     (Self       : Godot.StringName;
      Key        : Long_Long_Integer;
      With_Value : Long_Long_Integer) return Godot.GString;

   function Replace_Chars
     (Self       : Godot.StringName;
      Keys       : Godot.GString;
      With_Value : Long_Long_Integer) return Godot.GString;

   function Remove_Char (Self : Godot.StringName; What : Long_Long_Integer) return Godot.GString;

   function Remove_Chars (Self : Godot.StringName; Chars : Godot.GString) return Godot.GString;

   function Repeat (Self : Godot.StringName; Count : Long_Long_Integer) return Godot.GString;

   function Reverse_Value (Self : Godot.StringName) return Godot.GString;

   function Insert
     (Self     : Godot.StringName;
      Position : Long_Long_Integer;
      What     : Godot.GString) return Godot.GString;

   function Erase
     (Self     : Godot.StringName;
      Position : Long_Long_Integer;
      Chars    : Long_Long_Integer := 1) return Godot.GString;

   function Capitalize (Self : Godot.StringName) return Godot.GString;

   function To_Camel_Case (Self : Godot.StringName) return Godot.GString;

   function To_Pascal_Case (Self : Godot.StringName) return Godot.GString;

   function To_Snake_Case (Self : Godot.StringName) return Godot.GString;

   function To_Kebab_Case (Self : Godot.StringName) return Godot.GString;

   function Split
     (Self        : Godot.StringName;
      Delimiter   : Godot.GString := +"";
      Allow_Empty : Boolean := True;
      Maxsplit    : Long_Long_Integer := 0) return Godot.PackedStringArray;

   function Rsplit
     (Self        : Godot.StringName;
      Delimiter   : Godot.GString := +"";
      Allow_Empty : Boolean := True;
      Maxsplit    : Long_Long_Integer := 0) return Godot.PackedStringArray;

   function Split_Floats
     (Self        : Godot.StringName;
      Delimiter   : Godot.GString;
      Allow_Empty : Boolean := True) return Godot.PackedFloat64Array;

   function Join (Self : Godot.StringName; Parts : Godot.PackedStringArray) return Godot.GString;

   function To_Upper (Self : Godot.StringName) return Godot.GString;

   function To_Lower (Self : Godot.StringName) return Godot.GString;

   function Left (Self : Godot.StringName; Length : Long_Long_Integer) return Godot.GString;

   function Right (Self : Godot.StringName; Length : Long_Long_Integer) return Godot.GString;

   function Strip_Edges
     (Self  : Godot.StringName;
      Left  : Boolean := True;
      Right : Boolean := True) return Godot.GString;

   function Strip_Escapes (Self : Godot.StringName) return Godot.GString;

   function Lstrip (Self : Godot.StringName; Chars : Godot.GString) return Godot.GString;

   function Rstrip (Self : Godot.StringName; Chars : Godot.GString) return Godot.GString;

   function Get_Extension (Self : Godot.StringName) return Godot.GString;

   function Get_Basename (Self : Godot.StringName) return Godot.GString;

   function Path_Join (Self : Godot.StringName; Path : Godot.GString) return Godot.GString;

   function Unicode_At (Self : Godot.StringName; At_Value : Long_Long_Integer) return Long_Long_Integer;

   function Indent (Self : Godot.StringName; Prefix : Godot.GString) return Godot.GString;

   function Dedent (Self : Godot.StringName) return Godot.GString;

   function Md_5_Text (Self : Godot.StringName) return Godot.GString;

   function Sha_1_Text (Self : Godot.StringName) return Godot.GString;

   function Sha_256_Text (Self : Godot.StringName) return Godot.GString;

   function Md_5_Buffer (Self : Godot.StringName) return Godot.PackedByteArray;

   function Sha_1_Buffer (Self : Godot.StringName) return Godot.PackedByteArray;

   function Sha_256_Buffer (Self : Godot.StringName) return Godot.PackedByteArray;

   function Is_Empty (Self : Godot.StringName) return Boolean;

   function Contains (Self : Godot.StringName; What : Godot.GString) return Boolean;

   function Containsn (Self : Godot.StringName; What : Godot.GString) return Boolean;

   function Is_Absolute_Path (Self : Godot.StringName) return Boolean;

   function Is_Relative_Path (Self : Godot.StringName) return Boolean;

   function Simplify_Path (Self : Godot.StringName) return Godot.GString;

   function Get_Base_Dir (Self : Godot.StringName) return Godot.GString;

   function Get_File (Self : Godot.StringName) return Godot.GString;

   function Xml_Escape (Self : Godot.StringName; Escape_Quotes : Boolean := False) return Godot.GString;

   function Xml_Unescape (Self : Godot.StringName) return Godot.GString;

   function Uri_Encode (Self : Godot.StringName) return Godot.GString;

   function Uri_Decode (Self : Godot.StringName) return Godot.GString;

   function Uri_File_Decode (Self : Godot.StringName) return Godot.GString;

   function C_Escape (Self : Godot.StringName) return Godot.GString;

   function C_Unescape (Self : Godot.StringName) return Godot.GString;

   function Json_Escape (Self : Godot.StringName) return Godot.GString;

   function Validate_Node_Name (Self : Godot.StringName) return Godot.GString;

   function Validate_Filename (Self : Godot.StringName) return Godot.GString;

   function Is_Valid_Ascii_Identifier (Self : Godot.StringName) return Boolean;

   function Is_Valid_Unicode_Identifier (Self : Godot.StringName) return Boolean;

   function Is_Valid_Identifier (Self : Godot.StringName) return Boolean;

   function Is_Valid_Int (Self : Godot.StringName) return Boolean;

   function Is_Valid_Float (Self : Godot.StringName) return Boolean;

   function Is_Valid_Hex_Number (Self : Godot.StringName; With_Prefix : Boolean := False) return Boolean;

   function Is_Valid_Html_Color (Self : Godot.StringName) return Boolean;

   function Is_Valid_Ip_Address (Self : Godot.StringName) return Boolean;

   function Is_Valid_Filename (Self : Godot.StringName) return Boolean;

   function To_Int (Self : Godot.StringName) return Long_Long_Integer;

   function To_Float (Self : Godot.StringName) return Long_Float;

   function Hex_To_Int (Self : Godot.StringName) return Long_Long_Integer;

   function Bin_To_Int (Self : Godot.StringName) return Long_Long_Integer;

   function Lpad
     (Self       : Godot.StringName;
      Min_Length : Long_Long_Integer;
      Character  : Godot.GString := +" ") return Godot.GString;

   function Rpad
     (Self       : Godot.StringName;
      Min_Length : Long_Long_Integer;
      Character  : Godot.GString := +" ") return Godot.GString;

   function Pad_Decimals (Self : Godot.StringName; Digits_Value : Long_Long_Integer) return Godot.GString;

   function Pad_Zeros (Self : Godot.StringName; Digits_Value : Long_Long_Integer) return Godot.GString;

   function Trim_Prefix (Self : Godot.StringName; Prefix : Godot.GString) return Godot.GString;

   function Trim_Suffix (Self : Godot.StringName; Suffix : Godot.GString) return Godot.GString;

   function To_Ascii_Buffer (Self : Godot.StringName) return Godot.PackedByteArray;

   function To_Utf_8_Buffer (Self : Godot.StringName) return Godot.PackedByteArray;

   function To_Utf_16_Buffer (Self : Godot.StringName) return Godot.PackedByteArray;

   function To_Utf_32_Buffer (Self : Godot.StringName) return Godot.PackedByteArray;

   function To_Wchar_Buffer (Self : Godot.StringName) return Godot.PackedByteArray;

   function To_Multibyte_Char_Buffer
     (Self     : Godot.StringName;
      Encoding : Godot.GString := +"") return Godot.PackedByteArray;

   function Hex_Decode (Self : Godot.StringName) return Godot.PackedByteArray;

   function Hash (Self : Godot.StringName) return Long_Long_Integer;

   function "+" (Left : Godot.StringName; Right : Godot.GString) return Godot.GString;

   function "=" (Left : Godot.StringName; Right : Godot.StringName) return Boolean;

   function "<" (Left : Godot.StringName; Right : Godot.StringName) return Boolean;

   function "<=" (Left : Godot.StringName; Right : Godot.StringName) return Boolean;

   function ">" (Left : Godot.StringName; Right : Godot.StringName) return Boolean;

   function ">=" (Left : Godot.StringName; Right : Godot.StringName) return Boolean;

   function "+" (Left : Godot.StringName; Right : Godot.StringName) return Godot.GString;

   --------------
   -- NodePath --
   --------------

   function To_NodePath (From : Godot.GString) return Godot.NodePath;

   function Is_Absolute (Self : Godot.NodePath) return Boolean;

   function Get_Name_Count (Self : Godot.NodePath) return Long_Long_Integer;

   function Get_Name (Self : Godot.NodePath; Idx : Long_Long_Integer) return Godot.StringName;

   function Get_Subname_Count (Self : Godot.NodePath) return Long_Long_Integer;

   function Hash (Self : Godot.NodePath) return Long_Long_Integer;

   function Get_Subname (Self : Godot.NodePath; Idx : Long_Long_Integer) return Godot.StringName;

   function Get_Concatenated_Names (Self : Godot.NodePath) return Godot.StringName;

   function Get_Concatenated_Subnames (Self : Godot.NodePath) return Godot.StringName;

   function Slice
     (Self        : Godot.NodePath;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.NodePath;

   function Get_As_Property_Path (Self : Godot.NodePath) return Godot.NodePath;

   function Is_Empty (Self : Godot.NodePath) return Boolean;

   function "=" (Left : Godot.NodePath; Right : Godot.NodePath) return Boolean;

   ---------
   -- RID --
   ---------

   function Is_Valid (Self : Godot.RID) return Boolean;

   function Get_Id (Self : Godot.RID) return Long_Long_Integer;

   function "<" (Left : Godot.RID; Right : Godot.RID) return Boolean;

   function "<=" (Left : Godot.RID; Right : Godot.RID) return Boolean;

   function ">" (Left : Godot.RID; Right : Godot.RID) return Boolean;

   function ">=" (Left : Godot.RID; Right : Godot.RID) return Boolean;

   --------------
   -- Callable --
   --------------

   function To_Callable (Object : Godot.Wrapper'Class; Method : Godot.StringName) return Godot.Callable;

   function Create (Variant_Value : Godot.Variant; Method : Godot.StringName) return Godot.Callable;

   function Callv (Self : Godot.Callable; Arguments : Godot.GArray) return Godot.Variant;

   function Is_Null (Self : Godot.Callable) return Boolean;

   function Is_Custom (Self : Godot.Callable) return Boolean;

   function Is_Standard (Self : Godot.Callable) return Boolean;

   function Is_Valid (Self : Godot.Callable) return Boolean;

   function Get_Object (Self : Godot.Callable) return Godot.Wrapper'Class;

   function Get_Object_Id (Self : Godot.Callable) return Long_Long_Integer;

   function Get_Method (Self : Godot.Callable) return Godot.StringName;

   function Get_Argument_Count (Self : Godot.Callable) return Long_Long_Integer;

   function Get_Bound_Arguments_Count (Self : Godot.Callable) return Long_Long_Integer;

   function Get_Bound_Arguments (Self : Godot.Callable) return Godot.GArray;

   function Get_Unbound_Arguments_Count (Self : Godot.Callable) return Long_Long_Integer;

   function Hash (Self : Godot.Callable) return Long_Long_Integer;

   function Bindv (Self : in out Godot.Callable; Arguments : Godot.GArray) return Godot.Callable;

   function Unbind (Self : Godot.Callable; Argcount : Long_Long_Integer) return Godot.Callable;

   function Call (Self : Godot.Callable; Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant;

   procedure Call_Deferred (Self : Godot.Callable; Arguments : Godot.Variant_Array := Godot.NO_VARIANTS);

   procedure Rpc (Self : Godot.Callable; Arguments : Godot.Variant_Array := Godot.NO_VARIANTS);

   procedure Rpc_Id
     (Self      : Godot.Callable;
      Peer_Id   : Long_Long_Integer;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS);

   function Bind (Self : Godot.Callable; Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Callable;

   function "=" (Left : Godot.Callable; Right : Godot.Callable) return Boolean;

   ------------
   -- Signal --
   ------------

   function To_Signal (Object : Godot.Wrapper'Class; Signal : Godot.StringName) return Godot.Signal;

   function Is_Null (Self : Godot.Signal) return Boolean;

   function Get_Object (Self : Godot.Signal) return Godot.Wrapper'Class;

   function Get_Object_Id (Self : Godot.Signal) return Long_Long_Integer;

   function Get_Name (Self : Godot.Signal) return Godot.StringName;

   function Connect
     (Self           : in out Godot.Signal;
      Callable_Value : Godot.Callable;
      Flags          : Long_Long_Integer := 0) return Long_Long_Integer;

   procedure Disconnect (Self : in out Godot.Signal; Callable_Value : Godot.Callable);

   function Is_Connected (Self : Godot.Signal; Callable_Value : Godot.Callable) return Boolean;

   function Get_Connections (Self : Godot.Signal) return Godot.GArray;

   function Has_Connections (Self : Godot.Signal) return Boolean;

   procedure Emit (Self : Godot.Signal; Arguments : Godot.Variant_Array := Godot.NO_VARIANTS);

   function "=" (Left : Godot.Signal; Right : Godot.Signal) return Boolean;

   ----------------
   -- Dictionary --
   ----------------

   function To_Dictionary
     (Base             : Godot.Dictionary;
      Key_Type         : Long_Long_Integer;
      Key_Class_Name   : Godot.StringName;
      Key_Script       : Godot.Variant;
      Value_Type       : Long_Long_Integer;
      Value_Class_Name : Godot.StringName;
      Value_Script     : Godot.Variant) return Godot.Dictionary;

   function Size (Self : Godot.Dictionary) return Long_Long_Integer;

   function Is_Empty (Self : Godot.Dictionary) return Boolean;

   procedure Clear (Self : in out Godot.Dictionary);

   procedure Assign (Self : in out Godot.Dictionary; Dictionary_Value : Godot.Dictionary);

   procedure Sort (Self : in out Godot.Dictionary);

   procedure Merge
     (Self             : in out Godot.Dictionary;
      Dictionary_Value : Godot.Dictionary;
      Overwrite        : Boolean := False);

   function Merged
     (Self             : Godot.Dictionary;
      Dictionary_Value : Godot.Dictionary;
      Overwrite        : Boolean := False) return Godot.Dictionary;

   function Has (Self : Godot.Dictionary; Key : Godot.Variant) return Boolean;

   function Has_All (Self : Godot.Dictionary; Keys : Godot.GArray) return Boolean;

   function Find_Key (Self : Godot.Dictionary; Value : Godot.Variant) return Godot.Variant;

   function Erase (Self : in out Godot.Dictionary; Key : Godot.Variant) return Boolean;

   function Hash (Self : Godot.Dictionary) return Long_Long_Integer;

   function Keys (Self : Godot.Dictionary) return Godot.GArray;

   function Values (Self : Godot.Dictionary) return Godot.GArray;

   function Duplicate (Self : Godot.Dictionary; Deep : Boolean := False) return Godot.Dictionary;

   function Duplicate_Deep
     (Self                   : Godot.Dictionary;
      Deep_Subresources_Mode : Long_Long_Integer := 1) return Godot.Dictionary;

   function Get
     (Self    : Godot.Dictionary;
      Key     : Godot.Variant;
      Default : Godot.Variant := Godot.NIL) return Godot.Variant;

   function Get_Or_Add
     (Self    : in out Godot.Dictionary;
      Key     : Godot.Variant;
      Default : Godot.Variant := Godot.NIL) return Godot.Variant;

   function Set
     (Self  : in out Godot.Dictionary;
      Key   : Godot.Variant;
      Value : Godot.Variant) return Boolean;

   function Is_Typed (Self : Godot.Dictionary) return Boolean;

   function Is_Typed_Key (Self : Godot.Dictionary) return Boolean;

   function Is_Typed_Value (Self : Godot.Dictionary) return Boolean;

   function Is_Same_Typed (Self : Godot.Dictionary; Dictionary_Value : Godot.Dictionary) return Boolean;

   function Is_Same_Typed_Key (Self : Godot.Dictionary; Dictionary_Value : Godot.Dictionary) return Boolean;

   function Is_Same_Typed_Value (Self : Godot.Dictionary; Dictionary_Value : Godot.Dictionary) return Boolean;

   function Get_Typed_Key_Builtin (Self : Godot.Dictionary) return Long_Long_Integer;

   function Get_Typed_Value_Builtin (Self : Godot.Dictionary) return Long_Long_Integer;

   function Get_Typed_Key_Class_Name (Self : Godot.Dictionary) return Godot.StringName;

   function Get_Typed_Value_Class_Name (Self : Godot.Dictionary) return Godot.StringName;

   function Get_Typed_Key_Script (Self : Godot.Dictionary) return Godot.Variant;

   function Get_Typed_Value_Script (Self : Godot.Dictionary) return Godot.Variant;

   procedure Make_Read_Only (Self : in out Godot.Dictionary);

   function Is_Read_Only (Self : Godot.Dictionary) return Boolean;

   function Recursive_Equal
     (Self             : Godot.Dictionary;
      Dictionary_Value : Godot.Dictionary;
      Recursion_Count  : Long_Long_Integer) return Boolean;

   function "=" (Left : Godot.Dictionary; Right : Godot.Dictionary) return Boolean;

   ------------
   -- GArray --
   ------------

   function To_GArray
     (Base       : Godot.GArray;
      Type_Value : Long_Long_Integer;
      Class_Name : Godot.StringName;
      Script     : Godot.Variant) return Godot.GArray;

   function To_GArray (From : Godot.PackedByteArray) return Godot.GArray;

   function To_GArray (From : Godot.PackedInt32Array) return Godot.GArray;

   function To_GArray (From : Godot.PackedInt64Array) return Godot.GArray;

   function To_GArray (From : Godot.PackedFloat32Array) return Godot.GArray;

   function To_GArray (From : Godot.PackedFloat64Array) return Godot.GArray;

   function To_GArray (From : Godot.PackedStringArray) return Godot.GArray;

   function To_GArray (From : Godot.PackedVector2Array) return Godot.GArray;

   function To_GArray (From : Godot.PackedVector3Array) return Godot.GArray;

   function To_GArray (From : Godot.PackedColorArray) return Godot.GArray;

   function To_GArray (From : Godot.PackedVector4Array) return Godot.GArray;

   function Size (Self : Godot.GArray) return Long_Long_Integer;

   function Is_Empty (Self : Godot.GArray) return Boolean;

   procedure Clear (Self : in out Godot.GArray);

   function Hash (Self : Godot.GArray) return Long_Long_Integer;

   procedure Assign (Self : in out Godot.GArray; Array_Value : Godot.GArray);

   function Get (Self : Godot.GArray; Index : Long_Long_Integer) return Godot.Variant;

   procedure Set
     (Self  : in out Godot.GArray;
      Index : Long_Long_Integer;
      Value : Godot.Variant);

   procedure Push_Back (Self : in out Godot.GArray; Value : Godot.Variant);

   procedure Push_Front (Self : in out Godot.GArray; Value : Godot.Variant);

   procedure Append (Self : in out Godot.GArray; Value : Godot.Variant);

   procedure Append_Array (Self : in out Godot.GArray; Array_Value : Godot.GArray);

   function Resize (Self : in out Godot.GArray; Size : Long_Long_Integer) return Long_Long_Integer;

   function Insert
     (Self     : in out Godot.GArray;
      Position : Long_Long_Integer;
      Value    : Godot.Variant) return Long_Long_Integer;

   procedure Remove_At (Self : in out Godot.GArray; Position : Long_Long_Integer);

   procedure Fill (Self : in out Godot.GArray; Value : Godot.Variant);

   procedure Erase (Self : in out Godot.GArray; Value : Godot.Variant);

   function Front (Self : Godot.GArray) return Godot.Variant;

   function Back (Self : Godot.GArray) return Godot.Variant;

   function Pick_Random (Self : Godot.GArray) return Godot.Variant;

   function Find
     (Self : Godot.GArray;
      What : Godot.Variant;
      From : Long_Long_Integer := 0) return Long_Long_Integer;

   function Find_Custom
     (Self           : Godot.GArray;
      Callable_Value : Godot.Callable;
      From           : Long_Long_Integer := 0) return Long_Long_Integer;

   function Rfind
     (Self : Godot.GArray;
      What : Godot.Variant;
      From : Long_Long_Integer := -1) return Long_Long_Integer;

   function Rfind_Custom
     (Self           : Godot.GArray;
      Callable_Value : Godot.Callable;
      From           : Long_Long_Integer := -1) return Long_Long_Integer;

   function Count (Self : Godot.GArray; Value : Godot.Variant) return Long_Long_Integer;

   function Has (Self : Godot.GArray; Value : Godot.Variant) return Boolean;

   function Pop_Back (Self : in out Godot.GArray) return Godot.Variant;

   function Pop_Front (Self : in out Godot.GArray) return Godot.Variant;

   function Pop_At (Self : in out Godot.GArray; Position : Long_Long_Integer) return Godot.Variant;

   procedure Sort (Self : in out Godot.GArray);

   procedure Sort_Custom (Self : in out Godot.GArray; Func : Godot.Callable);

   procedure Shuffle (Self : in out Godot.GArray);

   function Bsearch
     (Self   : Godot.GArray;
      Value  : Godot.Variant;
      Before : Boolean := True) return Long_Long_Integer;

   function Bsearch_Custom
     (Self   : Godot.GArray;
      Value  : Godot.Variant;
      Func   : Godot.Callable;
      Before : Boolean := True) return Long_Long_Integer;

   procedure Reverse_Value (Self : in out Godot.GArray);

   function Duplicate (Self : Godot.GArray; Deep : Boolean := False) return Godot.GArray;

   function Duplicate_Deep (Self : Godot.GArray; Deep_Subresources_Mode : Long_Long_Integer := 1) return Godot.GArray;

   function Slice
     (Self        : Godot.GArray;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647;
      Step        : Long_Long_Integer := 1;
      Deep        : Boolean := False) return Godot.GArray;

   function Filter (Self : Godot.GArray; Callable_Value : Godot.Callable) return Godot.GArray;

   function Map (Self : Godot.GArray; Callable_Value : Godot.Callable) return Godot.GArray;

   function Reduce
     (Self           : Godot.GArray;
      Callable_Value : Godot.Callable;
      Accum          : Godot.Variant := Godot.NIL) return Godot.Variant;

   function Any (Self : Godot.GArray; Callable_Value : Godot.Callable) return Boolean;

   function All_Value (Self : Godot.GArray; Callable_Value : Godot.Callable) return Boolean;

   function Max (Self : Godot.GArray) return Godot.Variant;

   function Min (Self : Godot.GArray) return Godot.Variant;

   function Is_Typed (Self : Godot.GArray) return Boolean;

   function Is_Same_Typed (Self : Godot.GArray; Array_Value : Godot.GArray) return Boolean;

   function Get_Typed_Builtin (Self : Godot.GArray) return Long_Long_Integer;

   function Get_Typed_Class_Name (Self : Godot.GArray) return Godot.StringName;

   function Get_Typed_Script (Self : Godot.GArray) return Godot.Variant;

   procedure Make_Read_Only (Self : in out Godot.GArray);

   function Is_Read_Only (Self : Godot.GArray) return Boolean;

   function "=" (Left : Godot.GArray; Right : Godot.GArray) return Boolean;

   function "<" (Left : Godot.GArray; Right : Godot.GArray) return Boolean;

   function "<=" (Left : Godot.GArray; Right : Godot.GArray) return Boolean;

   function ">" (Left : Godot.GArray; Right : Godot.GArray) return Boolean;

   function ">=" (Left : Godot.GArray; Right : Godot.GArray) return Boolean;

   function "+" (Left : Godot.GArray; Right : Godot.GArray) return Godot.GArray;

   ---------------------
   -- PackedByteArray --
   ---------------------

   function To_PackedByteArray (From : Godot.GArray) return Godot.PackedByteArray;

   function Get (Self : Godot.PackedByteArray; Index : Long_Long_Integer) return Long_Long_Integer;

   procedure Set
     (Self  : in out Godot.PackedByteArray;
      Index : Long_Long_Integer;
      Value : Long_Long_Integer);

   function Size (Self : Godot.PackedByteArray) return Long_Long_Integer;

   function Is_Empty (Self : Godot.PackedByteArray) return Boolean;

   function Push_Back (Self : in out Godot.PackedByteArray; Value : Long_Long_Integer) return Boolean;

   --  Push_Back, raising Godot_Error if it fails.
   procedure Push_Back (Self : in out Godot.PackedByteArray; Value : Long_Long_Integer);

   function Append (Self : in out Godot.PackedByteArray; Value : Long_Long_Integer) return Boolean;

   --  Append, raising Godot_Error if it fails.
   procedure Append (Self : in out Godot.PackedByteArray; Value : Long_Long_Integer);

   procedure Append_Array (Self : in out Godot.PackedByteArray; Array_Value : Godot.PackedByteArray);

   procedure Remove_At (Self : in out Godot.PackedByteArray; Index : Long_Long_Integer);

   function Insert
     (Self     : in out Godot.PackedByteArray;
      At_Index : Long_Long_Integer;
      Value    : Long_Long_Integer) return Long_Long_Integer;

   procedure Fill (Self : in out Godot.PackedByteArray; Value : Long_Long_Integer);

   function Resize (Self : in out Godot.PackedByteArray; New_Size : Long_Long_Integer) return Long_Long_Integer;

   --  Resize, raising Godot_Error if it fails.
   procedure Resize (Self : in out Godot.PackedByteArray; New_Size : Long_Long_Integer);

   procedure Clear (Self : in out Godot.PackedByteArray);

   function Has (Self : Godot.PackedByteArray; Value : Long_Long_Integer) return Boolean;

   procedure Reverse_Value (Self : in out Godot.PackedByteArray);

   function Slice
     (Self        : Godot.PackedByteArray;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedByteArray;

   procedure Sort (Self : in out Godot.PackedByteArray);

   function Bsearch
     (Self   : Godot.PackedByteArray;
      Value  : Long_Long_Integer;
      Before : Boolean := True) return Long_Long_Integer;

   function Duplicate (Self : Godot.PackedByteArray) return Godot.PackedByteArray;

   function Find
     (Self  : Godot.PackedByteArray;
      Value : Long_Long_Integer;
      From  : Long_Long_Integer := 0) return Long_Long_Integer;

   function Rfind
     (Self  : Godot.PackedByteArray;
      Value : Long_Long_Integer;
      From  : Long_Long_Integer := -1) return Long_Long_Integer;

   function Count (Self : Godot.PackedByteArray; Value : Long_Long_Integer) return Long_Long_Integer;

   function Erase (Self : in out Godot.PackedByteArray; Value : Long_Long_Integer) return Boolean;

   function Get_String_From_Ascii (Self : Godot.PackedByteArray) return Godot.GString;

   function Get_String_From_Utf_8 (Self : Godot.PackedByteArray) return Godot.GString;

   function Get_String_From_Utf_16 (Self : Godot.PackedByteArray) return Godot.GString;

   function Get_String_From_Utf_32 (Self : Godot.PackedByteArray) return Godot.GString;

   function Get_String_From_Wchar (Self : Godot.PackedByteArray) return Godot.GString;

   function Get_String_From_Multibyte_Char
     (Self     : Godot.PackedByteArray;
      Encoding : Godot.GString := +"") return Godot.GString;

   function Hex_Encode (Self : Godot.PackedByteArray) return Godot.GString;

   function Compress
     (Self             : Godot.PackedByteArray;
      Compression_Mode : Long_Long_Integer := 0) return Godot.PackedByteArray;

   function Decompress
     (Self             : Godot.PackedByteArray;
      Buffer_Size      : Long_Long_Integer;
      Compression_Mode : Long_Long_Integer := 0) return Godot.PackedByteArray;

   function Decompress_Dynamic
     (Self             : Godot.PackedByteArray;
      Max_Output_Size  : Long_Long_Integer;
      Compression_Mode : Long_Long_Integer := 0) return Godot.PackedByteArray;

   function Decode_U_8 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer;

   function Decode_S_8 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer;

   function Decode_U_16 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer;

   function Decode_S_16 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer;

   function Decode_U_32 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer;

   function Decode_S_32 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer;

   function Decode_U_64 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer;

   function Decode_S_64 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer;

   function Decode_Half (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Float;

   function Decode_Float (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Float;

   function Decode_Double (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Float;

   function Has_Encoded_Var
     (Self          : Godot.PackedByteArray;
      Byte_Offset   : Long_Long_Integer;
      Allow_Objects : Boolean := False) return Boolean;

   function Decode_Var
     (Self          : Godot.PackedByteArray;
      Byte_Offset   : Long_Long_Integer;
      Allow_Objects : Boolean := False) return Godot.Variant;

   function Decode_Var_Size
     (Self          : Godot.PackedByteArray;
      Byte_Offset   : Long_Long_Integer;
      Allow_Objects : Boolean := False) return Long_Long_Integer;

   function To_Int_32_Array (Self : Godot.PackedByteArray) return Godot.PackedInt32Array;

   function To_Int_64_Array (Self : Godot.PackedByteArray) return Godot.PackedInt64Array;

   function To_Float_32_Array (Self : Godot.PackedByteArray) return Godot.PackedFloat32Array;

   function To_Float_64_Array (Self : Godot.PackedByteArray) return Godot.PackedFloat64Array;

   function To_Vector_2_Array (Self : Godot.PackedByteArray) return Godot.PackedVector2Array;

   function To_Vector_3_Array (Self : Godot.PackedByteArray) return Godot.PackedVector3Array;

   function To_Vector_4_Array (Self : Godot.PackedByteArray) return Godot.PackedVector4Array;

   function To_Color_Array (Self : Godot.PackedByteArray) return Godot.PackedColorArray;

   procedure Bswap_16
     (Self   : in out Godot.PackedByteArray;
      Offset : Long_Long_Integer := 0;
      Count  : Long_Long_Integer := -1);

   procedure Bswap_32
     (Self   : in out Godot.PackedByteArray;
      Offset : Long_Long_Integer := 0;
      Count  : Long_Long_Integer := -1);

   procedure Bswap_64
     (Self   : in out Godot.PackedByteArray;
      Offset : Long_Long_Integer := 0;
      Count  : Long_Long_Integer := -1);

   procedure Encode_U_8
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer);

   procedure Encode_S_8
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer);

   procedure Encode_U_16
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer);

   procedure Encode_S_16
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer);

   procedure Encode_U_32
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer);

   procedure Encode_S_32
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer);

   procedure Encode_U_64
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer);

   procedure Encode_S_64
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer);

   procedure Encode_Half
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Float);

   procedure Encode_Float
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Float);

   procedure Encode_Double
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Float);

   function Encode_Var
     (Self          : in out Godot.PackedByteArray;
      Byte_Offset   : Long_Long_Integer;
      Value         : Godot.Variant;
      Allow_Objects : Boolean := False) return Long_Long_Integer;

   function "=" (Left : Godot.PackedByteArray; Right : Godot.PackedByteArray) return Boolean;

   function "+" (Left : Godot.PackedByteArray; Right : Godot.PackedByteArray) return Godot.PackedByteArray;

   ----------------------
   -- PackedInt32Array --
   ----------------------

   function To_PackedInt32Array (From : Godot.GArray) return Godot.PackedInt32Array;

   function Get (Self : Godot.PackedInt32Array; Index : Long_Long_Integer) return Long_Long_Integer;

   procedure Set
     (Self  : in out Godot.PackedInt32Array;
      Index : Long_Long_Integer;
      Value : Long_Long_Integer);

   function Size (Self : Godot.PackedInt32Array) return Long_Long_Integer;

   function Is_Empty (Self : Godot.PackedInt32Array) return Boolean;

   function Push_Back (Self : in out Godot.PackedInt32Array; Value : Long_Long_Integer) return Boolean;

   --  Push_Back, raising Godot_Error if it fails.
   procedure Push_Back (Self : in out Godot.PackedInt32Array; Value : Long_Long_Integer);

   function Append (Self : in out Godot.PackedInt32Array; Value : Long_Long_Integer) return Boolean;

   --  Append, raising Godot_Error if it fails.
   procedure Append (Self : in out Godot.PackedInt32Array; Value : Long_Long_Integer);

   procedure Append_Array (Self : in out Godot.PackedInt32Array; Array_Value : Godot.PackedInt32Array);

   procedure Remove_At (Self : in out Godot.PackedInt32Array; Index : Long_Long_Integer);

   function Insert
     (Self     : in out Godot.PackedInt32Array;
      At_Index : Long_Long_Integer;
      Value    : Long_Long_Integer) return Long_Long_Integer;

   procedure Fill (Self : in out Godot.PackedInt32Array; Value : Long_Long_Integer);

   function Resize (Self : in out Godot.PackedInt32Array; New_Size : Long_Long_Integer) return Long_Long_Integer;

   --  Resize, raising Godot_Error if it fails.
   procedure Resize (Self : in out Godot.PackedInt32Array; New_Size : Long_Long_Integer);

   procedure Clear (Self : in out Godot.PackedInt32Array);

   function Has (Self : Godot.PackedInt32Array; Value : Long_Long_Integer) return Boolean;

   procedure Reverse_Value (Self : in out Godot.PackedInt32Array);

   function Slice
     (Self        : Godot.PackedInt32Array;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedInt32Array;

   function To_Byte_Array (Self : Godot.PackedInt32Array) return Godot.PackedByteArray;

   procedure Sort (Self : in out Godot.PackedInt32Array);

   function Bsearch
     (Self   : Godot.PackedInt32Array;
      Value  : Long_Long_Integer;
      Before : Boolean := True) return Long_Long_Integer;

   function Duplicate (Self : Godot.PackedInt32Array) return Godot.PackedInt32Array;

   function Find
     (Self  : Godot.PackedInt32Array;
      Value : Long_Long_Integer;
      From  : Long_Long_Integer := 0) return Long_Long_Integer;

   function Rfind
     (Self  : Godot.PackedInt32Array;
      Value : Long_Long_Integer;
      From  : Long_Long_Integer := -1) return Long_Long_Integer;

   function Count (Self : Godot.PackedInt32Array; Value : Long_Long_Integer) return Long_Long_Integer;

   function Erase (Self : in out Godot.PackedInt32Array; Value : Long_Long_Integer) return Boolean;

   function "=" (Left : Godot.PackedInt32Array; Right : Godot.PackedInt32Array) return Boolean;

   function "+" (Left : Godot.PackedInt32Array; Right : Godot.PackedInt32Array) return Godot.PackedInt32Array;

   ----------------------
   -- PackedInt64Array --
   ----------------------

   function To_PackedInt64Array (From : Godot.GArray) return Godot.PackedInt64Array;

   function Get (Self : Godot.PackedInt64Array; Index : Long_Long_Integer) return Long_Long_Integer;

   procedure Set
     (Self  : in out Godot.PackedInt64Array;
      Index : Long_Long_Integer;
      Value : Long_Long_Integer);

   function Size (Self : Godot.PackedInt64Array) return Long_Long_Integer;

   function Is_Empty (Self : Godot.PackedInt64Array) return Boolean;

   function Push_Back (Self : in out Godot.PackedInt64Array; Value : Long_Long_Integer) return Boolean;

   --  Push_Back, raising Godot_Error if it fails.
   procedure Push_Back (Self : in out Godot.PackedInt64Array; Value : Long_Long_Integer);

   function Append (Self : in out Godot.PackedInt64Array; Value : Long_Long_Integer) return Boolean;

   --  Append, raising Godot_Error if it fails.
   procedure Append (Self : in out Godot.PackedInt64Array; Value : Long_Long_Integer);

   procedure Append_Array (Self : in out Godot.PackedInt64Array; Array_Value : Godot.PackedInt64Array);

   procedure Remove_At (Self : in out Godot.PackedInt64Array; Index : Long_Long_Integer);

   function Insert
     (Self     : in out Godot.PackedInt64Array;
      At_Index : Long_Long_Integer;
      Value    : Long_Long_Integer) return Long_Long_Integer;

   procedure Fill (Self : in out Godot.PackedInt64Array; Value : Long_Long_Integer);

   function Resize (Self : in out Godot.PackedInt64Array; New_Size : Long_Long_Integer) return Long_Long_Integer;

   --  Resize, raising Godot_Error if it fails.
   procedure Resize (Self : in out Godot.PackedInt64Array; New_Size : Long_Long_Integer);

   procedure Clear (Self : in out Godot.PackedInt64Array);

   function Has (Self : Godot.PackedInt64Array; Value : Long_Long_Integer) return Boolean;

   procedure Reverse_Value (Self : in out Godot.PackedInt64Array);

   function Slice
     (Self        : Godot.PackedInt64Array;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedInt64Array;

   function To_Byte_Array (Self : Godot.PackedInt64Array) return Godot.PackedByteArray;

   procedure Sort (Self : in out Godot.PackedInt64Array);

   function Bsearch
     (Self   : Godot.PackedInt64Array;
      Value  : Long_Long_Integer;
      Before : Boolean := True) return Long_Long_Integer;

   function Duplicate (Self : Godot.PackedInt64Array) return Godot.PackedInt64Array;

   function Find
     (Self  : Godot.PackedInt64Array;
      Value : Long_Long_Integer;
      From  : Long_Long_Integer := 0) return Long_Long_Integer;

   function Rfind
     (Self  : Godot.PackedInt64Array;
      Value : Long_Long_Integer;
      From  : Long_Long_Integer := -1) return Long_Long_Integer;

   function Count (Self : Godot.PackedInt64Array; Value : Long_Long_Integer) return Long_Long_Integer;

   function Erase (Self : in out Godot.PackedInt64Array; Value : Long_Long_Integer) return Boolean;

   function "=" (Left : Godot.PackedInt64Array; Right : Godot.PackedInt64Array) return Boolean;

   function "+" (Left : Godot.PackedInt64Array; Right : Godot.PackedInt64Array) return Godot.PackedInt64Array;

   ------------------------
   -- PackedFloat32Array --
   ------------------------

   function To_PackedFloat32Array (From : Godot.GArray) return Godot.PackedFloat32Array;

   function Get (Self : Godot.PackedFloat32Array; Index : Long_Long_Integer) return Long_Float;

   procedure Set
     (Self  : in out Godot.PackedFloat32Array;
      Index : Long_Long_Integer;
      Value : Long_Float);

   function Size (Self : Godot.PackedFloat32Array) return Long_Long_Integer;

   function Is_Empty (Self : Godot.PackedFloat32Array) return Boolean;

   function Push_Back (Self : in out Godot.PackedFloat32Array; Value : Long_Float) return Boolean;

   --  Push_Back, raising Godot_Error if it fails.
   procedure Push_Back (Self : in out Godot.PackedFloat32Array; Value : Long_Float);

   function Append (Self : in out Godot.PackedFloat32Array; Value : Long_Float) return Boolean;

   --  Append, raising Godot_Error if it fails.
   procedure Append (Self : in out Godot.PackedFloat32Array; Value : Long_Float);

   procedure Append_Array (Self : in out Godot.PackedFloat32Array; Array_Value : Godot.PackedFloat32Array);

   procedure Remove_At (Self : in out Godot.PackedFloat32Array; Index : Long_Long_Integer);

   function Insert
     (Self     : in out Godot.PackedFloat32Array;
      At_Index : Long_Long_Integer;
      Value    : Long_Float) return Long_Long_Integer;

   procedure Fill (Self : in out Godot.PackedFloat32Array; Value : Long_Float);

   function Resize (Self : in out Godot.PackedFloat32Array; New_Size : Long_Long_Integer) return Long_Long_Integer;

   --  Resize, raising Godot_Error if it fails.
   procedure Resize (Self : in out Godot.PackedFloat32Array; New_Size : Long_Long_Integer);

   procedure Clear (Self : in out Godot.PackedFloat32Array);

   function Has (Self : Godot.PackedFloat32Array; Value : Long_Float) return Boolean;

   procedure Reverse_Value (Self : in out Godot.PackedFloat32Array);

   function Slice
     (Self        : Godot.PackedFloat32Array;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedFloat32Array;

   function To_Byte_Array (Self : Godot.PackedFloat32Array) return Godot.PackedByteArray;

   procedure Sort (Self : in out Godot.PackedFloat32Array);

   function Bsearch
     (Self   : Godot.PackedFloat32Array;
      Value  : Long_Float;
      Before : Boolean := True) return Long_Long_Integer;

   function Duplicate (Self : Godot.PackedFloat32Array) return Godot.PackedFloat32Array;

   function Find
     (Self  : Godot.PackedFloat32Array;
      Value : Long_Float;
      From  : Long_Long_Integer := 0) return Long_Long_Integer;

   function Rfind
     (Self  : Godot.PackedFloat32Array;
      Value : Long_Float;
      From  : Long_Long_Integer := -1) return Long_Long_Integer;

   function Count (Self : Godot.PackedFloat32Array; Value : Long_Float) return Long_Long_Integer;

   function Erase (Self : in out Godot.PackedFloat32Array; Value : Long_Float) return Boolean;

   function "=" (Left : Godot.PackedFloat32Array; Right : Godot.PackedFloat32Array) return Boolean;

   function "+" (Left : Godot.PackedFloat32Array; Right : Godot.PackedFloat32Array) return Godot.PackedFloat32Array;

   ------------------------
   -- PackedFloat64Array --
   ------------------------

   function To_PackedFloat64Array (From : Godot.GArray) return Godot.PackedFloat64Array;

   function Get (Self : Godot.PackedFloat64Array; Index : Long_Long_Integer) return Long_Float;

   procedure Set
     (Self  : in out Godot.PackedFloat64Array;
      Index : Long_Long_Integer;
      Value : Long_Float);

   function Size (Self : Godot.PackedFloat64Array) return Long_Long_Integer;

   function Is_Empty (Self : Godot.PackedFloat64Array) return Boolean;

   function Push_Back (Self : in out Godot.PackedFloat64Array; Value : Long_Float) return Boolean;

   --  Push_Back, raising Godot_Error if it fails.
   procedure Push_Back (Self : in out Godot.PackedFloat64Array; Value : Long_Float);

   function Append (Self : in out Godot.PackedFloat64Array; Value : Long_Float) return Boolean;

   --  Append, raising Godot_Error if it fails.
   procedure Append (Self : in out Godot.PackedFloat64Array; Value : Long_Float);

   procedure Append_Array (Self : in out Godot.PackedFloat64Array; Array_Value : Godot.PackedFloat64Array);

   procedure Remove_At (Self : in out Godot.PackedFloat64Array; Index : Long_Long_Integer);

   function Insert
     (Self     : in out Godot.PackedFloat64Array;
      At_Index : Long_Long_Integer;
      Value    : Long_Float) return Long_Long_Integer;

   procedure Fill (Self : in out Godot.PackedFloat64Array; Value : Long_Float);

   function Resize (Self : in out Godot.PackedFloat64Array; New_Size : Long_Long_Integer) return Long_Long_Integer;

   --  Resize, raising Godot_Error if it fails.
   procedure Resize (Self : in out Godot.PackedFloat64Array; New_Size : Long_Long_Integer);

   procedure Clear (Self : in out Godot.PackedFloat64Array);

   function Has (Self : Godot.PackedFloat64Array; Value : Long_Float) return Boolean;

   procedure Reverse_Value (Self : in out Godot.PackedFloat64Array);

   function Slice
     (Self        : Godot.PackedFloat64Array;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedFloat64Array;

   function To_Byte_Array (Self : Godot.PackedFloat64Array) return Godot.PackedByteArray;

   procedure Sort (Self : in out Godot.PackedFloat64Array);

   function Bsearch
     (Self   : Godot.PackedFloat64Array;
      Value  : Long_Float;
      Before : Boolean := True) return Long_Long_Integer;

   function Duplicate (Self : Godot.PackedFloat64Array) return Godot.PackedFloat64Array;

   function Find
     (Self  : Godot.PackedFloat64Array;
      Value : Long_Float;
      From  : Long_Long_Integer := 0) return Long_Long_Integer;

   function Rfind
     (Self  : Godot.PackedFloat64Array;
      Value : Long_Float;
      From  : Long_Long_Integer := -1) return Long_Long_Integer;

   function Count (Self : Godot.PackedFloat64Array; Value : Long_Float) return Long_Long_Integer;

   function Erase (Self : in out Godot.PackedFloat64Array; Value : Long_Float) return Boolean;

   function "=" (Left : Godot.PackedFloat64Array; Right : Godot.PackedFloat64Array) return Boolean;

   function "+" (Left : Godot.PackedFloat64Array; Right : Godot.PackedFloat64Array) return Godot.PackedFloat64Array;

   -----------------------
   -- PackedStringArray --
   -----------------------

   function To_PackedStringArray (From : Godot.GArray) return Godot.PackedStringArray;

   function Get (Self : Godot.PackedStringArray; Index : Long_Long_Integer) return Godot.GString;

   procedure Set
     (Self  : in out Godot.PackedStringArray;
      Index : Long_Long_Integer;
      Value : Godot.GString);

   function Size (Self : Godot.PackedStringArray) return Long_Long_Integer;

   function Is_Empty (Self : Godot.PackedStringArray) return Boolean;

   function Push_Back (Self : in out Godot.PackedStringArray; Value : Godot.GString) return Boolean;

   --  Push_Back, raising Godot_Error if it fails.
   procedure Push_Back (Self : in out Godot.PackedStringArray; Value : Godot.GString);

   function Append (Self : in out Godot.PackedStringArray; Value : Godot.GString) return Boolean;

   --  Append, raising Godot_Error if it fails.
   procedure Append (Self : in out Godot.PackedStringArray; Value : Godot.GString);

   procedure Append_Array (Self : in out Godot.PackedStringArray; Array_Value : Godot.PackedStringArray);

   procedure Remove_At (Self : in out Godot.PackedStringArray; Index : Long_Long_Integer);

   function Insert
     (Self     : in out Godot.PackedStringArray;
      At_Index : Long_Long_Integer;
      Value    : Godot.GString) return Long_Long_Integer;

   procedure Fill (Self : in out Godot.PackedStringArray; Value : Godot.GString);

   function Resize (Self : in out Godot.PackedStringArray; New_Size : Long_Long_Integer) return Long_Long_Integer;

   --  Resize, raising Godot_Error if it fails.
   procedure Resize (Self : in out Godot.PackedStringArray; New_Size : Long_Long_Integer);

   procedure Clear (Self : in out Godot.PackedStringArray);

   function Has (Self : Godot.PackedStringArray; Value : Godot.GString) return Boolean;

   procedure Reverse_Value (Self : in out Godot.PackedStringArray);

   function Slice
     (Self        : Godot.PackedStringArray;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedStringArray;

   function To_Byte_Array (Self : Godot.PackedStringArray) return Godot.PackedByteArray;

   procedure Sort (Self : in out Godot.PackedStringArray);

   function Bsearch
     (Self   : Godot.PackedStringArray;
      Value  : Godot.GString;
      Before : Boolean := True) return Long_Long_Integer;

   function Duplicate (Self : Godot.PackedStringArray) return Godot.PackedStringArray;

   function Find
     (Self  : Godot.PackedStringArray;
      Value : Godot.GString;
      From  : Long_Long_Integer := 0) return Long_Long_Integer;

   function Rfind
     (Self  : Godot.PackedStringArray;
      Value : Godot.GString;
      From  : Long_Long_Integer := -1) return Long_Long_Integer;

   function Count (Self : Godot.PackedStringArray; Value : Godot.GString) return Long_Long_Integer;

   function Erase (Self : in out Godot.PackedStringArray; Value : Godot.GString) return Boolean;

   function "=" (Left : Godot.PackedStringArray; Right : Godot.PackedStringArray) return Boolean;

   function "+" (Left : Godot.PackedStringArray; Right : Godot.PackedStringArray) return Godot.PackedStringArray;

   ------------------------
   -- PackedVector2Array --
   ------------------------

   function To_PackedVector2Array (From : Godot.GArray) return Godot.PackedVector2Array;

   function Get (Self : Godot.PackedVector2Array; Index : Long_Long_Integer) return Godot.Vector2;

   procedure Set
     (Self  : in out Godot.PackedVector2Array;
      Index : Long_Long_Integer;
      Value : Godot.Vector2);

   function Size (Self : Godot.PackedVector2Array) return Long_Long_Integer;

   function Is_Empty (Self : Godot.PackedVector2Array) return Boolean;

   function Push_Back (Self : in out Godot.PackedVector2Array; Value : Godot.Vector2) return Boolean;

   --  Push_Back, raising Godot_Error if it fails.
   procedure Push_Back (Self : in out Godot.PackedVector2Array; Value : Godot.Vector2);

   function Append (Self : in out Godot.PackedVector2Array; Value : Godot.Vector2) return Boolean;

   --  Append, raising Godot_Error if it fails.
   procedure Append (Self : in out Godot.PackedVector2Array; Value : Godot.Vector2);

   procedure Append_Array (Self : in out Godot.PackedVector2Array; Array_Value : Godot.PackedVector2Array);

   procedure Remove_At (Self : in out Godot.PackedVector2Array; Index : Long_Long_Integer);

   function Insert
     (Self     : in out Godot.PackedVector2Array;
      At_Index : Long_Long_Integer;
      Value    : Godot.Vector2) return Long_Long_Integer;

   procedure Fill (Self : in out Godot.PackedVector2Array; Value : Godot.Vector2);

   function Resize (Self : in out Godot.PackedVector2Array; New_Size : Long_Long_Integer) return Long_Long_Integer;

   --  Resize, raising Godot_Error if it fails.
   procedure Resize (Self : in out Godot.PackedVector2Array; New_Size : Long_Long_Integer);

   procedure Clear (Self : in out Godot.PackedVector2Array);

   function Has (Self : Godot.PackedVector2Array; Value : Godot.Vector2) return Boolean;

   procedure Reverse_Value (Self : in out Godot.PackedVector2Array);

   function Slice
     (Self        : Godot.PackedVector2Array;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedVector2Array;

   function To_Byte_Array (Self : Godot.PackedVector2Array) return Godot.PackedByteArray;

   procedure Sort (Self : in out Godot.PackedVector2Array);

   function Bsearch
     (Self   : Godot.PackedVector2Array;
      Value  : Godot.Vector2;
      Before : Boolean := True) return Long_Long_Integer;

   function Duplicate (Self : Godot.PackedVector2Array) return Godot.PackedVector2Array;

   function Find
     (Self  : Godot.PackedVector2Array;
      Value : Godot.Vector2;
      From  : Long_Long_Integer := 0) return Long_Long_Integer;

   function Rfind
     (Self  : Godot.PackedVector2Array;
      Value : Godot.Vector2;
      From  : Long_Long_Integer := -1) return Long_Long_Integer;

   function Count (Self : Godot.PackedVector2Array; Value : Godot.Vector2) return Long_Long_Integer;

   function Erase (Self : in out Godot.PackedVector2Array; Value : Godot.Vector2) return Boolean;

   function "*" (Left : Godot.PackedVector2Array; Right : Godot.Transform2D) return Godot.PackedVector2Array;

   function "=" (Left : Godot.PackedVector2Array; Right : Godot.PackedVector2Array) return Boolean;

   function "+" (Left : Godot.PackedVector2Array; Right : Godot.PackedVector2Array) return Godot.PackedVector2Array;

   ------------------------
   -- PackedVector3Array --
   ------------------------

   function To_PackedVector3Array (From : Godot.GArray) return Godot.PackedVector3Array;

   function Get (Self : Godot.PackedVector3Array; Index : Long_Long_Integer) return Godot.Vector3;

   procedure Set
     (Self  : in out Godot.PackedVector3Array;
      Index : Long_Long_Integer;
      Value : Godot.Vector3);

   function Size (Self : Godot.PackedVector3Array) return Long_Long_Integer;

   function Is_Empty (Self : Godot.PackedVector3Array) return Boolean;

   function Push_Back (Self : in out Godot.PackedVector3Array; Value : Godot.Vector3) return Boolean;

   --  Push_Back, raising Godot_Error if it fails.
   procedure Push_Back (Self : in out Godot.PackedVector3Array; Value : Godot.Vector3);

   function Append (Self : in out Godot.PackedVector3Array; Value : Godot.Vector3) return Boolean;

   --  Append, raising Godot_Error if it fails.
   procedure Append (Self : in out Godot.PackedVector3Array; Value : Godot.Vector3);

   procedure Append_Array (Self : in out Godot.PackedVector3Array; Array_Value : Godot.PackedVector3Array);

   procedure Remove_At (Self : in out Godot.PackedVector3Array; Index : Long_Long_Integer);

   function Insert
     (Self     : in out Godot.PackedVector3Array;
      At_Index : Long_Long_Integer;
      Value    : Godot.Vector3) return Long_Long_Integer;

   procedure Fill (Self : in out Godot.PackedVector3Array; Value : Godot.Vector3);

   function Resize (Self : in out Godot.PackedVector3Array; New_Size : Long_Long_Integer) return Long_Long_Integer;

   --  Resize, raising Godot_Error if it fails.
   procedure Resize (Self : in out Godot.PackedVector3Array; New_Size : Long_Long_Integer);

   procedure Clear (Self : in out Godot.PackedVector3Array);

   function Has (Self : Godot.PackedVector3Array; Value : Godot.Vector3) return Boolean;

   procedure Reverse_Value (Self : in out Godot.PackedVector3Array);

   function Slice
     (Self        : Godot.PackedVector3Array;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedVector3Array;

   function To_Byte_Array (Self : Godot.PackedVector3Array) return Godot.PackedByteArray;

   procedure Sort (Self : in out Godot.PackedVector3Array);

   function Bsearch
     (Self   : Godot.PackedVector3Array;
      Value  : Godot.Vector3;
      Before : Boolean := True) return Long_Long_Integer;

   function Duplicate (Self : Godot.PackedVector3Array) return Godot.PackedVector3Array;

   function Find
     (Self  : Godot.PackedVector3Array;
      Value : Godot.Vector3;
      From  : Long_Long_Integer := 0) return Long_Long_Integer;

   function Rfind
     (Self  : Godot.PackedVector3Array;
      Value : Godot.Vector3;
      From  : Long_Long_Integer := -1) return Long_Long_Integer;

   function Count (Self : Godot.PackedVector3Array; Value : Godot.Vector3) return Long_Long_Integer;

   function Erase (Self : in out Godot.PackedVector3Array; Value : Godot.Vector3) return Boolean;

   function "*" (Left : Godot.PackedVector3Array; Right : Godot.Transform3D) return Godot.PackedVector3Array;

   function "=" (Left : Godot.PackedVector3Array; Right : Godot.PackedVector3Array) return Boolean;

   function "+" (Left : Godot.PackedVector3Array; Right : Godot.PackedVector3Array) return Godot.PackedVector3Array;

   ----------------------
   -- PackedColorArray --
   ----------------------

   function To_PackedColorArray (From : Godot.GArray) return Godot.PackedColorArray;

   function Get (Self : Godot.PackedColorArray; Index : Long_Long_Integer) return Godot.Color;

   procedure Set
     (Self  : in out Godot.PackedColorArray;
      Index : Long_Long_Integer;
      Value : Godot.Color);

   function Size (Self : Godot.PackedColorArray) return Long_Long_Integer;

   function Is_Empty (Self : Godot.PackedColorArray) return Boolean;

   function Push_Back (Self : in out Godot.PackedColorArray; Value : Godot.Color) return Boolean;

   --  Push_Back, raising Godot_Error if it fails.
   procedure Push_Back (Self : in out Godot.PackedColorArray; Value : Godot.Color);

   function Append (Self : in out Godot.PackedColorArray; Value : Godot.Color) return Boolean;

   --  Append, raising Godot_Error if it fails.
   procedure Append (Self : in out Godot.PackedColorArray; Value : Godot.Color);

   procedure Append_Array (Self : in out Godot.PackedColorArray; Array_Value : Godot.PackedColorArray);

   procedure Remove_At (Self : in out Godot.PackedColorArray; Index : Long_Long_Integer);

   function Insert
     (Self     : in out Godot.PackedColorArray;
      At_Index : Long_Long_Integer;
      Value    : Godot.Color) return Long_Long_Integer;

   procedure Fill (Self : in out Godot.PackedColorArray; Value : Godot.Color);

   function Resize (Self : in out Godot.PackedColorArray; New_Size : Long_Long_Integer) return Long_Long_Integer;

   --  Resize, raising Godot_Error if it fails.
   procedure Resize (Self : in out Godot.PackedColorArray; New_Size : Long_Long_Integer);

   procedure Clear (Self : in out Godot.PackedColorArray);

   function Has (Self : Godot.PackedColorArray; Value : Godot.Color) return Boolean;

   procedure Reverse_Value (Self : in out Godot.PackedColorArray);

   function Slice
     (Self        : Godot.PackedColorArray;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedColorArray;

   function To_Byte_Array (Self : Godot.PackedColorArray) return Godot.PackedByteArray;

   procedure Sort (Self : in out Godot.PackedColorArray);

   function Bsearch
     (Self   : Godot.PackedColorArray;
      Value  : Godot.Color;
      Before : Boolean := True) return Long_Long_Integer;

   function Duplicate (Self : Godot.PackedColorArray) return Godot.PackedColorArray;

   function Find
     (Self  : Godot.PackedColorArray;
      Value : Godot.Color;
      From  : Long_Long_Integer := 0) return Long_Long_Integer;

   function Rfind
     (Self  : Godot.PackedColorArray;
      Value : Godot.Color;
      From  : Long_Long_Integer := -1) return Long_Long_Integer;

   function Count (Self : Godot.PackedColorArray; Value : Godot.Color) return Long_Long_Integer;

   function Erase (Self : in out Godot.PackedColorArray; Value : Godot.Color) return Boolean;

   function "=" (Left : Godot.PackedColorArray; Right : Godot.PackedColorArray) return Boolean;

   function "+" (Left : Godot.PackedColorArray; Right : Godot.PackedColorArray) return Godot.PackedColorArray;

   ------------------------
   -- PackedVector4Array --
   ------------------------

   function To_PackedVector4Array (From : Godot.GArray) return Godot.PackedVector4Array;

   function Get (Self : Godot.PackedVector4Array; Index : Long_Long_Integer) return Godot.Vector4;

   procedure Set
     (Self  : in out Godot.PackedVector4Array;
      Index : Long_Long_Integer;
      Value : Godot.Vector4);

   function Size (Self : Godot.PackedVector4Array) return Long_Long_Integer;

   function Is_Empty (Self : Godot.PackedVector4Array) return Boolean;

   function Push_Back (Self : in out Godot.PackedVector4Array; Value : Godot.Vector4) return Boolean;

   --  Push_Back, raising Godot_Error if it fails.
   procedure Push_Back (Self : in out Godot.PackedVector4Array; Value : Godot.Vector4);

   function Append (Self : in out Godot.PackedVector4Array; Value : Godot.Vector4) return Boolean;

   --  Append, raising Godot_Error if it fails.
   procedure Append (Self : in out Godot.PackedVector4Array; Value : Godot.Vector4);

   procedure Append_Array (Self : in out Godot.PackedVector4Array; Array_Value : Godot.PackedVector4Array);

   procedure Remove_At (Self : in out Godot.PackedVector4Array; Index : Long_Long_Integer);

   function Insert
     (Self     : in out Godot.PackedVector4Array;
      At_Index : Long_Long_Integer;
      Value    : Godot.Vector4) return Long_Long_Integer;

   procedure Fill (Self : in out Godot.PackedVector4Array; Value : Godot.Vector4);

   function Resize (Self : in out Godot.PackedVector4Array; New_Size : Long_Long_Integer) return Long_Long_Integer;

   --  Resize, raising Godot_Error if it fails.
   procedure Resize (Self : in out Godot.PackedVector4Array; New_Size : Long_Long_Integer);

   procedure Clear (Self : in out Godot.PackedVector4Array);

   function Has (Self : Godot.PackedVector4Array; Value : Godot.Vector4) return Boolean;

   procedure Reverse_Value (Self : in out Godot.PackedVector4Array);

   function Slice
     (Self        : Godot.PackedVector4Array;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedVector4Array;

   function To_Byte_Array (Self : Godot.PackedVector4Array) return Godot.PackedByteArray;

   procedure Sort (Self : in out Godot.PackedVector4Array);

   function Bsearch
     (Self   : Godot.PackedVector4Array;
      Value  : Godot.Vector4;
      Before : Boolean := True) return Long_Long_Integer;

   function Duplicate (Self : Godot.PackedVector4Array) return Godot.PackedVector4Array;

   function Find
     (Self  : Godot.PackedVector4Array;
      Value : Godot.Vector4;
      From  : Long_Long_Integer := 0) return Long_Long_Integer;

   function Rfind
     (Self  : Godot.PackedVector4Array;
      Value : Godot.Vector4;
      From  : Long_Long_Integer := -1) return Long_Long_Integer;

   function Count (Self : Godot.PackedVector4Array; Value : Godot.Vector4) return Long_Long_Integer;

   function Erase (Self : in out Godot.PackedVector4Array; Value : Godot.Vector4) return Boolean;

   function "=" (Left : Godot.PackedVector4Array; Right : Godot.PackedVector4Array) return Boolean;

   function "+" (Left : Godot.PackedVector4Array; Right : Godot.PackedVector4Array) return Godot.PackedVector4Array;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector2) return Godot.Vector2;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector2i) return Godot.Vector2i;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector3) return Godot.Vector3;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector3i) return Godot.Vector3i;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector4) return Godot.Vector4;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector4i) return Godot.Vector4i;

   function "*" (Left : Long_Long_Integer; Right : Godot.Quaternion) return Godot.Quaternion;

   function "*" (Left : Long_Long_Integer; Right : Godot.Color) return Godot.Color;

   function "*" (Left : Long_Float; Right : Godot.Vector2) return Godot.Vector2;

   function "*" (Left : Long_Float; Right : Godot.Vector2i) return Godot.Vector2;

   function "*" (Left : Long_Float; Right : Godot.Vector3) return Godot.Vector3;

   function "*" (Left : Long_Float; Right : Godot.Vector3i) return Godot.Vector3;

   function "*" (Left : Long_Float; Right : Godot.Vector4) return Godot.Vector4;

   function "*" (Left : Long_Float; Right : Godot.Vector4i) return Godot.Vector4;

   function "*" (Left : Long_Float; Right : Godot.Quaternion) return Godot.Quaternion;

   function "*" (Left : Long_Float; Right : Godot.Color) return Godot.Color;


private

   type Wrapper is abstract new Ada.Finalization.Controlled with record
      Handle  : System.Address := System.Null_Address;
      --  The wrapper owns one reference of a RefCounted object.
      Counted : Boolean := False;
   end record;

   overriding procedure Adjust (Self : in out Wrapper);
   overriding procedure Finalize (Self : in out Wrapper);

   function Handle (Item : Wrapper'Class) return System.Address is (Item.Handle);

   function Is_Null (Item : Wrapper'Class) return Boolean is (System."=" (Item.Handle, System.Null_Address));

   --  Storage for a value the engine manages, 8-byte aligned.
   type Native_Storage is array (Positive range <>) of Interfaces.Unsigned_64
     with Convention => C;

   --  The engine storage of each built-in value, finalized through its holder.
   package Holders is
      type GString_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 1) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out GString_Holder);
      overriding procedure Adjust (Self : in out GString_Holder);
      overriding procedure Finalize (Self : in out GString_Holder);

      type StringName_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 1) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out StringName_Holder);
      overriding procedure Adjust (Self : in out StringName_Holder);
      overriding procedure Finalize (Self : in out StringName_Holder);

      type NodePath_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 1) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out NodePath_Holder);
      overriding procedure Adjust (Self : in out NodePath_Holder);
      overriding procedure Finalize (Self : in out NodePath_Holder);

      type Callable_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out Callable_Holder);
      overriding procedure Adjust (Self : in out Callable_Holder);
      overriding procedure Finalize (Self : in out Callable_Holder);

      type Signal_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out Signal_Holder);
      overriding procedure Adjust (Self : in out Signal_Holder);
      overriding procedure Finalize (Self : in out Signal_Holder);

      type Dictionary_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 1) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out Dictionary_Holder);
      overriding procedure Adjust (Self : in out Dictionary_Holder);
      overriding procedure Finalize (Self : in out Dictionary_Holder);

      type GArray_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 1) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out GArray_Holder);
      overriding procedure Adjust (Self : in out GArray_Holder);
      overriding procedure Finalize (Self : in out GArray_Holder);

      type PackedByteArray_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out PackedByteArray_Holder);
      overriding procedure Adjust (Self : in out PackedByteArray_Holder);
      overriding procedure Finalize (Self : in out PackedByteArray_Holder);

      type PackedInt32Array_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out PackedInt32Array_Holder);
      overriding procedure Adjust (Self : in out PackedInt32Array_Holder);
      overriding procedure Finalize (Self : in out PackedInt32Array_Holder);

      type PackedInt64Array_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out PackedInt64Array_Holder);
      overriding procedure Adjust (Self : in out PackedInt64Array_Holder);
      overriding procedure Finalize (Self : in out PackedInt64Array_Holder);

      type PackedFloat32Array_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out PackedFloat32Array_Holder);
      overriding procedure Adjust (Self : in out PackedFloat32Array_Holder);
      overriding procedure Finalize (Self : in out PackedFloat32Array_Holder);

      type PackedFloat64Array_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out PackedFloat64Array_Holder);
      overriding procedure Adjust (Self : in out PackedFloat64Array_Holder);
      overriding procedure Finalize (Self : in out PackedFloat64Array_Holder);

      type PackedStringArray_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out PackedStringArray_Holder);
      overriding procedure Adjust (Self : in out PackedStringArray_Holder);
      overriding procedure Finalize (Self : in out PackedStringArray_Holder);

      type PackedVector2Array_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out PackedVector2Array_Holder);
      overriding procedure Adjust (Self : in out PackedVector2Array_Holder);
      overriding procedure Finalize (Self : in out PackedVector2Array_Holder);

      type PackedVector3Array_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out PackedVector3Array_Holder);
      overriding procedure Adjust (Self : in out PackedVector3Array_Holder);
      overriding procedure Finalize (Self : in out PackedVector3Array_Holder);

      type PackedColorArray_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out PackedColorArray_Holder);
      overriding procedure Adjust (Self : in out PackedColorArray_Holder);
      overriding procedure Finalize (Self : in out PackedColorArray_Holder);

      type PackedVector4Array_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 2) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out PackedVector4Array_Holder);
      overriding procedure Adjust (Self : in out PackedVector4Array_Holder);
      overriding procedure Finalize (Self : in out PackedVector4Array_Holder);

      type Variant_Holder is new Ada.Finalization.Controlled with record
         Native : Native_Storage (1 .. 3) := [others => 0];
      end record;
      overriding procedure Initialize (Self : in out Variant_Holder);
      overriding procedure Adjust (Self : in out Variant_Holder);
      overriding procedure Finalize (Self : in out Variant_Holder);
   end Holders;

   pragma Compile_Time_Error (Vector2'Size /= 64, "Vector2 does not match the engine's layout");
   pragma Compile_Time_Error (Vector2i'Size /= 64, "Vector2i does not match the engine's layout");
   pragma Compile_Time_Error (Rect2'Size /= 128, "Rect2 does not match the engine's layout");
   pragma Compile_Time_Error (Rect2i'Size /= 128, "Rect2i does not match the engine's layout");
   pragma Compile_Time_Error (Vector3'Size /= 96, "Vector3 does not match the engine's layout");
   pragma Compile_Time_Error (Vector3i'Size /= 96, "Vector3i does not match the engine's layout");
   pragma Compile_Time_Error (Transform2D'Size /= 192, "Transform2D does not match the engine's layout");
   pragma Compile_Time_Error (Vector4'Size /= 128, "Vector4 does not match the engine's layout");
   pragma Compile_Time_Error (Vector4i'Size /= 128, "Vector4i does not match the engine's layout");
   pragma Compile_Time_Error (Plane'Size /= 128, "Plane does not match the engine's layout");
   pragma Compile_Time_Error (Quaternion'Size /= 128, "Quaternion does not match the engine's layout");
   pragma Compile_Time_Error (AABB'Size /= 192, "AABB does not match the engine's layout");
   pragma Compile_Time_Error (Basis'Size /= 288, "Basis does not match the engine's layout");
   pragma Compile_Time_Error (Transform3D'Size /= 384, "Transform3D does not match the engine's layout");
   pragma Compile_Time_Error (Projection'Size /= 512, "Projection does not match the engine's layout");
   pragma Compile_Time_Error (Color'Size /= 128, "Color does not match the engine's layout");
   type RID is record
      Id : Interfaces.Unsigned_64 := 0;
   end record
     with Convention => C;

   pragma Compile_Time_Error (RID'Size /= 64, "RID does not match the engine's layout");
   type GString is record
      Value : Holders.GString_Holder;
   end record;

   --  A copy of the GString at Source; Store replaces the GString at Target by a copy of Value.
   function GString_At (Source : System.Address) return GString;
   procedure Store (Target : System.Address; Value : GString);

   type StringName is record
      Value : Holders.StringName_Holder;
   end record;

   --  A copy of the StringName at Source; Store replaces the StringName at Target by a copy of Value.
   function StringName_At (Source : System.Address) return StringName;
   procedure Store (Target : System.Address; Value : StringName);

   type NodePath is record
      Value : Holders.NodePath_Holder;
   end record;

   --  A copy of the NodePath at Source; Store replaces the NodePath at Target by a copy of Value.
   function NodePath_At (Source : System.Address) return NodePath;
   procedure Store (Target : System.Address; Value : NodePath);

   type Callable is record
      Value : Holders.Callable_Holder;
   end record;

   --  A copy of the Callable at Source; Store replaces the Callable at Target by a copy of Value.
   function Callable_At (Source : System.Address) return Callable;
   procedure Store (Target : System.Address; Value : Callable);

   type Signal is record
      Value : Holders.Signal_Holder;
   end record;

   --  A copy of the Signal at Source; Store replaces the Signal at Target by a copy of Value.
   function Signal_At (Source : System.Address) return Signal;
   procedure Store (Target : System.Address; Value : Signal);

   type Dictionary is record
      Value : Holders.Dictionary_Holder;
   end record;

   --  A copy of the Dictionary at Source; Store replaces the Dictionary at Target by a copy of Value.
   function Dictionary_At (Source : System.Address) return Dictionary;
   procedure Store (Target : System.Address; Value : Dictionary);

   type GArray is record
      Value : Holders.GArray_Holder;
   end record;

   --  A copy of the GArray at Source; Store replaces the GArray at Target by a copy of Value.
   function GArray_At (Source : System.Address) return GArray;
   procedure Store (Target : System.Address; Value : GArray);

   type PackedByteArray is record
      Value : Holders.PackedByteArray_Holder;
   end record;

   --  A copy of the PackedByteArray at Source; Store replaces the PackedByteArray at Target by a copy of Value.
   function PackedByteArray_At (Source : System.Address) return PackedByteArray;
   procedure Store (Target : System.Address; Value : PackedByteArray);

   type PackedInt32Array is record
      Value : Holders.PackedInt32Array_Holder;
   end record;

   --  A copy of the PackedInt32Array at Source; Store replaces the PackedInt32Array at Target by a copy of Value.
   function PackedInt32Array_At (Source : System.Address) return PackedInt32Array;
   procedure Store (Target : System.Address; Value : PackedInt32Array);

   type PackedInt64Array is record
      Value : Holders.PackedInt64Array_Holder;
   end record;

   --  A copy of the PackedInt64Array at Source; Store replaces the PackedInt64Array at Target by a copy of Value.
   function PackedInt64Array_At (Source : System.Address) return PackedInt64Array;
   procedure Store (Target : System.Address; Value : PackedInt64Array);

   type PackedFloat32Array is record
      Value : Holders.PackedFloat32Array_Holder;
   end record;

   --  A copy of the PackedFloat32Array at Source; Store replaces the PackedFloat32Array at Target by a copy of Value.
   function PackedFloat32Array_At (Source : System.Address) return PackedFloat32Array;
   procedure Store (Target : System.Address; Value : PackedFloat32Array);

   type PackedFloat64Array is record
      Value : Holders.PackedFloat64Array_Holder;
   end record;

   --  A copy of the PackedFloat64Array at Source; Store replaces the PackedFloat64Array at Target by a copy of Value.
   function PackedFloat64Array_At (Source : System.Address) return PackedFloat64Array;
   procedure Store (Target : System.Address; Value : PackedFloat64Array);

   type PackedStringArray is record
      Value : Holders.PackedStringArray_Holder;
   end record;

   --  A copy of the PackedStringArray at Source; Store replaces the PackedStringArray at Target by a copy of Value.
   function PackedStringArray_At (Source : System.Address) return PackedStringArray;
   procedure Store (Target : System.Address; Value : PackedStringArray);

   type PackedVector2Array is record
      Value : Holders.PackedVector2Array_Holder;
   end record;

   --  A copy of the PackedVector2Array at Source; Store replaces the PackedVector2Array at Target by a copy of Value.
   function PackedVector2Array_At (Source : System.Address) return PackedVector2Array;
   procedure Store (Target : System.Address; Value : PackedVector2Array);

   type PackedVector3Array is record
      Value : Holders.PackedVector3Array_Holder;
   end record;

   --  A copy of the PackedVector3Array at Source; Store replaces the PackedVector3Array at Target by a copy of Value.
   function PackedVector3Array_At (Source : System.Address) return PackedVector3Array;
   procedure Store (Target : System.Address; Value : PackedVector3Array);

   type PackedColorArray is record
      Value : Holders.PackedColorArray_Holder;
   end record;

   --  A copy of the PackedColorArray at Source; Store replaces the PackedColorArray at Target by a copy of Value.
   function PackedColorArray_At (Source : System.Address) return PackedColorArray;
   procedure Store (Target : System.Address; Value : PackedColorArray);

   type PackedVector4Array is record
      Value : Holders.PackedVector4Array_Holder;
   end record;

   --  A copy of the PackedVector4Array at Source; Store replaces the PackedVector4Array at Target by a copy of Value.
   function PackedVector4Array_At (Source : System.Address) return PackedVector4Array;
   procedure Store (Target : System.Address; Value : PackedVector4Array);

   type Variant is record
      Value : Holders.Variant_Holder;
   end record;

   function Variant_At (Source : System.Address) return Variant;
   procedure Store (Target : System.Address; Value : Variant);

   NO_VARIANTS : constant Variant_Array (1 .. 0) := [others => <>];
   NIL         : constant Variant := (Value => (Ada.Finalization.Controlled with Native => [others => 0]));

   type Address_List is array (Positive range <>) of System.Address;

   --  The addresses of the engine values in Items.
   function Addresses (Items : Variant_Array) return Address_List;

end Godot;
