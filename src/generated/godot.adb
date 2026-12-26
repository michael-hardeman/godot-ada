--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Ada.Strings.UTF_Encoding.Wide_Wide_Strings;
with Godot.Object;
with Godot.Runtime;
with Godot.Thin;

package body Godot is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   ------------------
   -- Engine objects --
   ------------------

   overriding procedure Adjust (Self : in out Wrapper) is
   begin
      if Self.Counted and then not Is_Null (Self) then
         Runtime.Reference (Self.Handle);
      end if;
   end Adjust;

   overriding procedure Finalize (Self : in out Wrapper) is
   begin
      if Self.Counted and then not Is_Null (Self) then
         Runtime.Unreference (Self.Handle);
      end if;
      Self.Handle := System.Null_Address;
      Self.Counted := False;
   end Finalize;

   GString_Lifetime : Runtime.Lifetime (Thin.GDEXTENSION_VARIANT_TYPE_STRING, 1, 1);
   StringName_Lifetime : Runtime.Lifetime (Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, 1, 1);
   NodePath_Lifetime : Runtime.Lifetime (Thin.GDEXTENSION_VARIANT_TYPE_NODE_PATH, 1, 1);
   Callable_Lifetime : Runtime.Lifetime (Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, 1, 2);
   Signal_Lifetime : Runtime.Lifetime (Thin.GDEXTENSION_VARIANT_TYPE_SIGNAL, 1, 2);
   Dictionary_Lifetime : Runtime.Lifetime (Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, 1, 1);
   GArray_Lifetime : Runtime.Lifetime (Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, 1, 1);
   PackedByteArray_Lifetime : Runtime.Lifetime (Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, 1, 2);
   PackedInt32Array_Lifetime : Runtime.Lifetime (Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY, 1, 2);
   PackedInt64Array_Lifetime : Runtime.Lifetime (Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY, 1, 2);
   PackedFloat32Array_Lifetime : Runtime.Lifetime (Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY, 1, 2);
   PackedFloat64Array_Lifetime : Runtime.Lifetime (Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY, 1, 2);
   PackedStringArray_Lifetime : Runtime.Lifetime (Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY, 1, 2);
   PackedVector2Array_Lifetime : Runtime.Lifetime (Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY, 1, 2);
   PackedVector3Array_Lifetime : Runtime.Lifetime (Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY, 1, 2);
   PackedColorArray_Lifetime : Runtime.Lifetime (Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY, 1, 2);
   PackedVector4Array_Lifetime : Runtime.Lifetime (Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY, 1, 2);

   package body Holders is

      overriding procedure Initialize (Self : in out GString_Holder) is
      begin
         Runtime.Default (GString_Lifetime, Self.Native'Address);
      end Initialize;

      overriding procedure Adjust (Self : in out GString_Holder) is
      begin
         Runtime.Copy (GString_Lifetime, Self.Native'Address);
      end Adjust;

      overriding procedure Finalize (Self : in out GString_Holder) is
      begin
         Runtime.Destroy (GString_Lifetime, Self.Native'Address);
      end Finalize;

      overriding procedure Initialize (Self : in out StringName_Holder) is
      begin
         Runtime.Default (StringName_Lifetime, Self.Native'Address);
      end Initialize;

      overriding procedure Adjust (Self : in out StringName_Holder) is
      begin
         Runtime.Copy (StringName_Lifetime, Self.Native'Address);
      end Adjust;

      overriding procedure Finalize (Self : in out StringName_Holder) is
      begin
         Runtime.Destroy (StringName_Lifetime, Self.Native'Address);
      end Finalize;

      overriding procedure Initialize (Self : in out NodePath_Holder) is
      begin
         Runtime.Default (NodePath_Lifetime, Self.Native'Address);
      end Initialize;

      overriding procedure Adjust (Self : in out NodePath_Holder) is
      begin
         Runtime.Copy (NodePath_Lifetime, Self.Native'Address);
      end Adjust;

      overriding procedure Finalize (Self : in out NodePath_Holder) is
      begin
         Runtime.Destroy (NodePath_Lifetime, Self.Native'Address);
      end Finalize;

      overriding procedure Initialize (Self : in out Callable_Holder) is
      begin
         Runtime.Default (Callable_Lifetime, Self.Native'Address);
      end Initialize;

      overriding procedure Adjust (Self : in out Callable_Holder) is
      begin
         Runtime.Copy (Callable_Lifetime, Self.Native'Address);
      end Adjust;

      overriding procedure Finalize (Self : in out Callable_Holder) is
      begin
         Runtime.Destroy (Callable_Lifetime, Self.Native'Address);
      end Finalize;

      overriding procedure Initialize (Self : in out Signal_Holder) is
      begin
         Runtime.Default (Signal_Lifetime, Self.Native'Address);
      end Initialize;

      overriding procedure Adjust (Self : in out Signal_Holder) is
      begin
         Runtime.Copy (Signal_Lifetime, Self.Native'Address);
      end Adjust;

      overriding procedure Finalize (Self : in out Signal_Holder) is
      begin
         Runtime.Destroy (Signal_Lifetime, Self.Native'Address);
      end Finalize;

      overriding procedure Initialize (Self : in out Dictionary_Holder) is
      begin
         Runtime.Default (Dictionary_Lifetime, Self.Native'Address);
      end Initialize;

      overriding procedure Adjust (Self : in out Dictionary_Holder) is
      begin
         Runtime.Copy (Dictionary_Lifetime, Self.Native'Address);
      end Adjust;

      overriding procedure Finalize (Self : in out Dictionary_Holder) is
      begin
         Runtime.Destroy (Dictionary_Lifetime, Self.Native'Address);
      end Finalize;

      overriding procedure Initialize (Self : in out GArray_Holder) is
      begin
         Runtime.Default (GArray_Lifetime, Self.Native'Address);
      end Initialize;

      overriding procedure Adjust (Self : in out GArray_Holder) is
      begin
         Runtime.Copy (GArray_Lifetime, Self.Native'Address);
      end Adjust;

      overriding procedure Finalize (Self : in out GArray_Holder) is
      begin
         Runtime.Destroy (GArray_Lifetime, Self.Native'Address);
      end Finalize;

      overriding procedure Initialize (Self : in out PackedByteArray_Holder) is
      begin
         Runtime.Default (PackedByteArray_Lifetime, Self.Native'Address);
      end Initialize;

      overriding procedure Adjust (Self : in out PackedByteArray_Holder) is
      begin
         Runtime.Copy (PackedByteArray_Lifetime, Self.Native'Address);
      end Adjust;

      overriding procedure Finalize (Self : in out PackedByteArray_Holder) is
      begin
         Runtime.Destroy (PackedByteArray_Lifetime, Self.Native'Address);
      end Finalize;

      overriding procedure Initialize (Self : in out PackedInt32Array_Holder) is
      begin
         Runtime.Default (PackedInt32Array_Lifetime, Self.Native'Address);
      end Initialize;

      overriding procedure Adjust (Self : in out PackedInt32Array_Holder) is
      begin
         Runtime.Copy (PackedInt32Array_Lifetime, Self.Native'Address);
      end Adjust;

      overriding procedure Finalize (Self : in out PackedInt32Array_Holder) is
      begin
         Runtime.Destroy (PackedInt32Array_Lifetime, Self.Native'Address);
      end Finalize;

      overriding procedure Initialize (Self : in out PackedInt64Array_Holder) is
      begin
         Runtime.Default (PackedInt64Array_Lifetime, Self.Native'Address);
      end Initialize;

      overriding procedure Adjust (Self : in out PackedInt64Array_Holder) is
      begin
         Runtime.Copy (PackedInt64Array_Lifetime, Self.Native'Address);
      end Adjust;

      overriding procedure Finalize (Self : in out PackedInt64Array_Holder) is
      begin
         Runtime.Destroy (PackedInt64Array_Lifetime, Self.Native'Address);
      end Finalize;

      overriding procedure Initialize (Self : in out PackedFloat32Array_Holder) is
      begin
         Runtime.Default (PackedFloat32Array_Lifetime, Self.Native'Address);
      end Initialize;

      overriding procedure Adjust (Self : in out PackedFloat32Array_Holder) is
      begin
         Runtime.Copy (PackedFloat32Array_Lifetime, Self.Native'Address);
      end Adjust;

      overriding procedure Finalize (Self : in out PackedFloat32Array_Holder) is
      begin
         Runtime.Destroy (PackedFloat32Array_Lifetime, Self.Native'Address);
      end Finalize;

      overriding procedure Initialize (Self : in out PackedFloat64Array_Holder) is
      begin
         Runtime.Default (PackedFloat64Array_Lifetime, Self.Native'Address);
      end Initialize;

      overriding procedure Adjust (Self : in out PackedFloat64Array_Holder) is
      begin
         Runtime.Copy (PackedFloat64Array_Lifetime, Self.Native'Address);
      end Adjust;

      overriding procedure Finalize (Self : in out PackedFloat64Array_Holder) is
      begin
         Runtime.Destroy (PackedFloat64Array_Lifetime, Self.Native'Address);
      end Finalize;

      overriding procedure Initialize (Self : in out PackedStringArray_Holder) is
      begin
         Runtime.Default (PackedStringArray_Lifetime, Self.Native'Address);
      end Initialize;

      overriding procedure Adjust (Self : in out PackedStringArray_Holder) is
      begin
         Runtime.Copy (PackedStringArray_Lifetime, Self.Native'Address);
      end Adjust;

      overriding procedure Finalize (Self : in out PackedStringArray_Holder) is
      begin
         Runtime.Destroy (PackedStringArray_Lifetime, Self.Native'Address);
      end Finalize;

      overriding procedure Initialize (Self : in out PackedVector2Array_Holder) is
      begin
         Runtime.Default (PackedVector2Array_Lifetime, Self.Native'Address);
      end Initialize;

      overriding procedure Adjust (Self : in out PackedVector2Array_Holder) is
      begin
         Runtime.Copy (PackedVector2Array_Lifetime, Self.Native'Address);
      end Adjust;

      overriding procedure Finalize (Self : in out PackedVector2Array_Holder) is
      begin
         Runtime.Destroy (PackedVector2Array_Lifetime, Self.Native'Address);
      end Finalize;

      overriding procedure Initialize (Self : in out PackedVector3Array_Holder) is
      begin
         Runtime.Default (PackedVector3Array_Lifetime, Self.Native'Address);
      end Initialize;

      overriding procedure Adjust (Self : in out PackedVector3Array_Holder) is
      begin
         Runtime.Copy (PackedVector3Array_Lifetime, Self.Native'Address);
      end Adjust;

      overriding procedure Finalize (Self : in out PackedVector3Array_Holder) is
      begin
         Runtime.Destroy (PackedVector3Array_Lifetime, Self.Native'Address);
      end Finalize;

      overriding procedure Initialize (Self : in out PackedColorArray_Holder) is
      begin
         Runtime.Default (PackedColorArray_Lifetime, Self.Native'Address);
      end Initialize;

      overriding procedure Adjust (Self : in out PackedColorArray_Holder) is
      begin
         Runtime.Copy (PackedColorArray_Lifetime, Self.Native'Address);
      end Adjust;

      overriding procedure Finalize (Self : in out PackedColorArray_Holder) is
      begin
         Runtime.Destroy (PackedColorArray_Lifetime, Self.Native'Address);
      end Finalize;

      overriding procedure Initialize (Self : in out PackedVector4Array_Holder) is
      begin
         Runtime.Default (PackedVector4Array_Lifetime, Self.Native'Address);
      end Initialize;

      overriding procedure Adjust (Self : in out PackedVector4Array_Holder) is
      begin
         Runtime.Copy (PackedVector4Array_Lifetime, Self.Native'Address);
      end Adjust;

      overriding procedure Finalize (Self : in out PackedVector4Array_Holder) is
      begin
         Runtime.Destroy (PackedVector4Array_Lifetime, Self.Native'Address);
      end Finalize;

      overriding procedure Initialize (Self : in out Variant_Holder) is
      begin
         Runtime.Variant_Default (Self.Native'Address);
      end Initialize;

      overriding procedure Adjust (Self : in out Variant_Holder) is
      begin
         Runtime.Variant_Copy (Self.Native'Address);
      end Adjust;

      overriding procedure Finalize (Self : in out Variant_Holder) is
      begin
         Runtime.Variant_Destroy (Self.Native'Address);
      end Finalize;

   end Holders;

   function GString_At (Source : System.Address) return GString is
   begin
      return Result : GString do
         Runtime.Destroy (GString_Lifetime, Result.Value.Native'Address);
         Runtime.Copy_From (GString_Lifetime, Result.Value.Native'Address, Source);
      end return;
   end GString_At;

   procedure Store (Target : System.Address; Value : GString) is
   begin
      Runtime.Destroy (GString_Lifetime, Target);
      Runtime.Copy_From (GString_Lifetime, Target, Value.Value.Native'Address);
   end Store;

   function StringName_At (Source : System.Address) return StringName is
   begin
      return Result : StringName do
         Runtime.Destroy (StringName_Lifetime, Result.Value.Native'Address);
         Runtime.Copy_From (StringName_Lifetime, Result.Value.Native'Address, Source);
      end return;
   end StringName_At;

   procedure Store (Target : System.Address; Value : StringName) is
   begin
      Runtime.Destroy (StringName_Lifetime, Target);
      Runtime.Copy_From (StringName_Lifetime, Target, Value.Value.Native'Address);
   end Store;

   function NodePath_At (Source : System.Address) return NodePath is
   begin
      return Result : NodePath do
         Runtime.Destroy (NodePath_Lifetime, Result.Value.Native'Address);
         Runtime.Copy_From (NodePath_Lifetime, Result.Value.Native'Address, Source);
      end return;
   end NodePath_At;

   procedure Store (Target : System.Address; Value : NodePath) is
   begin
      Runtime.Destroy (NodePath_Lifetime, Target);
      Runtime.Copy_From (NodePath_Lifetime, Target, Value.Value.Native'Address);
   end Store;

   function Callable_At (Source : System.Address) return Callable is
   begin
      return Result : Callable do
         Runtime.Destroy (Callable_Lifetime, Result.Value.Native'Address);
         Runtime.Copy_From (Callable_Lifetime, Result.Value.Native'Address, Source);
      end return;
   end Callable_At;

   procedure Store (Target : System.Address; Value : Callable) is
   begin
      Runtime.Destroy (Callable_Lifetime, Target);
      Runtime.Copy_From (Callable_Lifetime, Target, Value.Value.Native'Address);
   end Store;

   function Signal_At (Source : System.Address) return Signal is
   begin
      return Result : Signal do
         Runtime.Destroy (Signal_Lifetime, Result.Value.Native'Address);
         Runtime.Copy_From (Signal_Lifetime, Result.Value.Native'Address, Source);
      end return;
   end Signal_At;

   procedure Store (Target : System.Address; Value : Signal) is
   begin
      Runtime.Destroy (Signal_Lifetime, Target);
      Runtime.Copy_From (Signal_Lifetime, Target, Value.Value.Native'Address);
   end Store;

   function Dictionary_At (Source : System.Address) return Dictionary is
   begin
      return Result : Dictionary do
         Runtime.Destroy (Dictionary_Lifetime, Result.Value.Native'Address);
         Runtime.Copy_From (Dictionary_Lifetime, Result.Value.Native'Address, Source);
      end return;
   end Dictionary_At;

   procedure Store (Target : System.Address; Value : Dictionary) is
   begin
      Runtime.Destroy (Dictionary_Lifetime, Target);
      Runtime.Copy_From (Dictionary_Lifetime, Target, Value.Value.Native'Address);
   end Store;

   function GArray_At (Source : System.Address) return GArray is
   begin
      return Result : GArray do
         Runtime.Destroy (GArray_Lifetime, Result.Value.Native'Address);
         Runtime.Copy_From (GArray_Lifetime, Result.Value.Native'Address, Source);
      end return;
   end GArray_At;

   procedure Store (Target : System.Address; Value : GArray) is
   begin
      Runtime.Destroy (GArray_Lifetime, Target);
      Runtime.Copy_From (GArray_Lifetime, Target, Value.Value.Native'Address);
   end Store;

   function PackedByteArray_At (Source : System.Address) return PackedByteArray is
   begin
      return Result : PackedByteArray do
         Runtime.Destroy (PackedByteArray_Lifetime, Result.Value.Native'Address);
         Runtime.Copy_From (PackedByteArray_Lifetime, Result.Value.Native'Address, Source);
      end return;
   end PackedByteArray_At;

   procedure Store (Target : System.Address; Value : PackedByteArray) is
   begin
      Runtime.Destroy (PackedByteArray_Lifetime, Target);
      Runtime.Copy_From (PackedByteArray_Lifetime, Target, Value.Value.Native'Address);
   end Store;

   function PackedInt32Array_At (Source : System.Address) return PackedInt32Array is
   begin
      return Result : PackedInt32Array do
         Runtime.Destroy (PackedInt32Array_Lifetime, Result.Value.Native'Address);
         Runtime.Copy_From (PackedInt32Array_Lifetime, Result.Value.Native'Address, Source);
      end return;
   end PackedInt32Array_At;

   procedure Store (Target : System.Address; Value : PackedInt32Array) is
   begin
      Runtime.Destroy (PackedInt32Array_Lifetime, Target);
      Runtime.Copy_From (PackedInt32Array_Lifetime, Target, Value.Value.Native'Address);
   end Store;

   function PackedInt64Array_At (Source : System.Address) return PackedInt64Array is
   begin
      return Result : PackedInt64Array do
         Runtime.Destroy (PackedInt64Array_Lifetime, Result.Value.Native'Address);
         Runtime.Copy_From (PackedInt64Array_Lifetime, Result.Value.Native'Address, Source);
      end return;
   end PackedInt64Array_At;

   procedure Store (Target : System.Address; Value : PackedInt64Array) is
   begin
      Runtime.Destroy (PackedInt64Array_Lifetime, Target);
      Runtime.Copy_From (PackedInt64Array_Lifetime, Target, Value.Value.Native'Address);
   end Store;

   function PackedFloat32Array_At (Source : System.Address) return PackedFloat32Array is
   begin
      return Result : PackedFloat32Array do
         Runtime.Destroy (PackedFloat32Array_Lifetime, Result.Value.Native'Address);
         Runtime.Copy_From (PackedFloat32Array_Lifetime, Result.Value.Native'Address, Source);
      end return;
   end PackedFloat32Array_At;

   procedure Store (Target : System.Address; Value : PackedFloat32Array) is
   begin
      Runtime.Destroy (PackedFloat32Array_Lifetime, Target);
      Runtime.Copy_From (PackedFloat32Array_Lifetime, Target, Value.Value.Native'Address);
   end Store;

   function PackedFloat64Array_At (Source : System.Address) return PackedFloat64Array is
   begin
      return Result : PackedFloat64Array do
         Runtime.Destroy (PackedFloat64Array_Lifetime, Result.Value.Native'Address);
         Runtime.Copy_From (PackedFloat64Array_Lifetime, Result.Value.Native'Address, Source);
      end return;
   end PackedFloat64Array_At;

   procedure Store (Target : System.Address; Value : PackedFloat64Array) is
   begin
      Runtime.Destroy (PackedFloat64Array_Lifetime, Target);
      Runtime.Copy_From (PackedFloat64Array_Lifetime, Target, Value.Value.Native'Address);
   end Store;

   function PackedStringArray_At (Source : System.Address) return PackedStringArray is
   begin
      return Result : PackedStringArray do
         Runtime.Destroy (PackedStringArray_Lifetime, Result.Value.Native'Address);
         Runtime.Copy_From (PackedStringArray_Lifetime, Result.Value.Native'Address, Source);
      end return;
   end PackedStringArray_At;

   procedure Store (Target : System.Address; Value : PackedStringArray) is
   begin
      Runtime.Destroy (PackedStringArray_Lifetime, Target);
      Runtime.Copy_From (PackedStringArray_Lifetime, Target, Value.Value.Native'Address);
   end Store;

   function PackedVector2Array_At (Source : System.Address) return PackedVector2Array is
   begin
      return Result : PackedVector2Array do
         Runtime.Destroy (PackedVector2Array_Lifetime, Result.Value.Native'Address);
         Runtime.Copy_From (PackedVector2Array_Lifetime, Result.Value.Native'Address, Source);
      end return;
   end PackedVector2Array_At;

   procedure Store (Target : System.Address; Value : PackedVector2Array) is
   begin
      Runtime.Destroy (PackedVector2Array_Lifetime, Target);
      Runtime.Copy_From (PackedVector2Array_Lifetime, Target, Value.Value.Native'Address);
   end Store;

   function PackedVector3Array_At (Source : System.Address) return PackedVector3Array is
   begin
      return Result : PackedVector3Array do
         Runtime.Destroy (PackedVector3Array_Lifetime, Result.Value.Native'Address);
         Runtime.Copy_From (PackedVector3Array_Lifetime, Result.Value.Native'Address, Source);
      end return;
   end PackedVector3Array_At;

   procedure Store (Target : System.Address; Value : PackedVector3Array) is
   begin
      Runtime.Destroy (PackedVector3Array_Lifetime, Target);
      Runtime.Copy_From (PackedVector3Array_Lifetime, Target, Value.Value.Native'Address);
   end Store;

   function PackedColorArray_At (Source : System.Address) return PackedColorArray is
   begin
      return Result : PackedColorArray do
         Runtime.Destroy (PackedColorArray_Lifetime, Result.Value.Native'Address);
         Runtime.Copy_From (PackedColorArray_Lifetime, Result.Value.Native'Address, Source);
      end return;
   end PackedColorArray_At;

   procedure Store (Target : System.Address; Value : PackedColorArray) is
   begin
      Runtime.Destroy (PackedColorArray_Lifetime, Target);
      Runtime.Copy_From (PackedColorArray_Lifetime, Target, Value.Value.Native'Address);
   end Store;

   function PackedVector4Array_At (Source : System.Address) return PackedVector4Array is
   begin
      return Result : PackedVector4Array do
         Runtime.Destroy (PackedVector4Array_Lifetime, Result.Value.Native'Address);
         Runtime.Copy_From (PackedVector4Array_Lifetime, Result.Value.Native'Address, Source);
      end return;
   end PackedVector4Array_At;

   procedure Store (Target : System.Address; Value : PackedVector4Array) is
   begin
      Runtime.Destroy (PackedVector4Array_Lifetime, Target);
      Runtime.Copy_From (PackedVector4Array_Lifetime, Target, Value.Value.Native'Address);
   end Store;

   function Variant_At (Source : System.Address) return Variant is
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.Variant_Copy_From (Result.Value.Native'Address, Source);
      end return;
   end Variant_At;

   procedure Store (Target : System.Address; Value : Variant) is
   begin
      Runtime.Variant_Destroy (Target);
      Runtime.Variant_Copy_From (Target, Value.Value.Native'Address);
   end Store;

   function Addresses (Items : Variant_Array) return Address_List is
      Result : Address_List (Items'Range);
   begin
      for Index in Items'Range loop
         Result (Index) := Items (Index).Value.Native'Address;
      end loop;
      return Result;
   end Addresses;

   function Empty return GString is
   begin
      return Result : GString;
   end Empty;

   function Empty return StringName is
   begin
      return Result : StringName;
   end Empty;

   function Empty return NodePath is
   begin
      return Result : NodePath;
   end Empty;

   function Empty return RID is
   begin
      return Result : RID;
   end Empty;

   function Empty return Callable is
   begin
      return Result : Callable;
   end Empty;

   function Empty return Signal is
   begin
      return Result : Signal;
   end Empty;

   function Empty return Dictionary is
   begin
      return Result : Dictionary;
   end Empty;

   function Empty return GArray is
   begin
      return Result : GArray;
   end Empty;

   function Empty return PackedByteArray is
   begin
      return Result : PackedByteArray;
   end Empty;

   function Empty return PackedInt32Array is
   begin
      return Result : PackedInt32Array;
   end Empty;

   function Empty return PackedInt64Array is
   begin
      return Result : PackedInt64Array;
   end Empty;

   function Empty return PackedFloat32Array is
   begin
      return Result : PackedFloat32Array;
   end Empty;

   function Empty return PackedFloat64Array is
   begin
      return Result : PackedFloat64Array;
   end Empty;

   function Empty return PackedStringArray is
   begin
      return Result : PackedStringArray;
   end Empty;

   function Empty return PackedVector2Array is
   begin
      return Result : PackedVector2Array;
   end Empty;

   function Empty return PackedVector3Array is
   begin
      return Result : PackedVector3Array;
   end Empty;

   function Empty return PackedColorArray is
   begin
      return Result : PackedColorArray;
   end Empty;

   function Empty return PackedVector4Array is
   begin
      return Result : PackedVector4Array;
   end Empty;

   function Data (Item : in out PackedByteArray) return System.Address is
   begin
      if Size (Item) = 0 then
         raise Godot_Error with "Data of an empty PackedByteArray";
      end if;
      return Thin.packed_byte_array_operator_index (Thin.GDExtensionTypePtr (Item.Value.Native'Address), 0).all'Address;
   end Data;

   function Data (Item : in out PackedInt32Array) return System.Address is
   begin
      if Size (Item) = 0 then
         raise Godot_Error with "Data of an empty PackedInt32Array";
      end if;
      return Thin.packed_int32_array_operator_index (Thin.GDExtensionTypePtr (Item.Value.Native'Address),
        0).all'Address;
   end Data;

   function Data (Item : in out PackedInt64Array) return System.Address is
   begin
      if Size (Item) = 0 then
         raise Godot_Error with "Data of an empty PackedInt64Array";
      end if;
      return Thin.packed_int64_array_operator_index (Thin.GDExtensionTypePtr (Item.Value.Native'Address),
        0).all'Address;
   end Data;

   function Data (Item : in out PackedFloat32Array) return System.Address is
   begin
      if Size (Item) = 0 then
         raise Godot_Error with "Data of an empty PackedFloat32Array";
      end if;
      return Thin.packed_float32_array_operator_index (Thin.GDExtensionTypePtr (Item.Value.Native'Address),
        0).all'Address;
   end Data;

   function Data (Item : in out PackedFloat64Array) return System.Address is
   begin
      if Size (Item) = 0 then
         raise Godot_Error with "Data of an empty PackedFloat64Array";
      end if;
      return Thin.packed_float64_array_operator_index (Thin.GDExtensionTypePtr (Item.Value.Native'Address),
        0).all'Address;
   end Data;

   function Data (Item : in out PackedVector2Array) return System.Address is
   begin
      if Size (Item) = 0 then
         raise Godot_Error with "Data of an empty PackedVector2Array";
      end if;
      return System.Address (Thin.packed_vector2_array_operator_index (Thin.GDExtensionTypePtr
        (Item.Value.Native'Address), 0));
   end Data;

   function Data (Item : in out PackedVector3Array) return System.Address is
   begin
      if Size (Item) = 0 then
         raise Godot_Error with "Data of an empty PackedVector3Array";
      end if;
      return System.Address (Thin.packed_vector3_array_operator_index (Thin.GDExtensionTypePtr
        (Item.Value.Native'Address), 0));
   end Data;

   function Data (Item : in out PackedVector4Array) return System.Address is
   begin
      if Size (Item) = 0 then
         raise Godot_Error with "Data of an empty PackedVector4Array";
      end if;
      return System.Address (Thin.packed_vector4_array_operator_index (Thin.GDExtensionTypePtr
        (Item.Value.Native'Address), 0));
   end Data;

   function Data (Item : in out PackedColorArray) return System.Address is
   begin
      if Size (Item) = 0 then
         raise Godot_Error with "Data of an empty PackedColorArray";
      end if;
      return System.Address (Thin.packed_color_array_operator_index (Thin.GDExtensionTypePtr
        (Item.Value.Native'Address), 0));
   end Data;

   function "+" (Text : Standard.String) return GString is
   begin
      return Result : GString do
         Runtime.Destroy (GString_Lifetime, Result.Value.Native'Address);
         Runtime.New_String (Result.Value.Native'Address, Text);
      end return;
   end "+";

   function "+" (Text : Standard.String) return StringName is
   begin
      return Result : StringName do
         Runtime.Destroy (StringName_Lifetime, Result.Value.Native'Address);
         Runtime.New_String_Name (Result.Value.Native'Address, Text);
      end return;
   end "+";

   function "+" (Text : Standard.String) return NodePath is
   begin
      return To_NodePath (GString'(+Text));
   end "+";

   function To_String (Text : GString) return Standard.String is (Runtime.To_UTF_8 (Text.Value.Native'Address));
   function To_String (Text : StringName) return Standard.String is (To_String (To_GString (Text)));
   function To_String (Text : NodePath) return Standard.String is (To_String (To_GString (Text)));

   function Get_Type (Item : Variant) return Variant_Type is
     (Variant_Type'Enum_Val (Runtime.Type_Of (Item.Value.Native'Address)));

   --  The UTF-8 form of a literal. GNAT reads sources as Latin-1 unless told -gnatW8, so without it a UTF-8 e-acute
   --  arrives as two characters, the bytes of its UTF-8 form: take characters that all fit in a byte and form
   --  valid UTF-8 as those bytes, and encode anything else.
   function UTF_8 (Text : Wide_Wide_String) return Standard.String is
   begin
      if (for all Item of Text => Wide_Wide_Character'Pos (Item) < 256) then
         declare
            Bytes : constant Standard.String (1 .. Text'Length) :=
              [for Index in 1 .. Text'Length => Character'Val
                 (Wide_Wide_Character'Pos (Text (Text'First + Index - 1)))];
         begin
            if Ada.Strings.UTF_Encoding.Wide_Wide_Strings.Encode
              (Ada.Strings.UTF_Encoding.Wide_Wide_Strings.Decode (Bytes)) = Bytes
            then
               return Bytes;
            end if;
         exception
            when Ada.Strings.UTF_Encoding.Encoding_Error =>
               null;
         end;
      end if;
      return Ada.Strings.UTF_Encoding.Wide_Wide_Strings.Encode (Text);
   end UTF_8;

   function GString_Literal (Text : Wide_Wide_String) return GString is (+UTF_8 (Text));
   function StringName_Literal (Text : Wide_Wide_String) return StringName is (+UTF_8 (Text));
   function NodePath_Literal (Text : Wide_Wide_String) return NodePath is (+UTF_8 (Text));
   function Variant_Integer_Literal (Text : Standard.String) return Variant is
     (To_Variant (Long_Long_Integer'Value (Text)));
   function Variant_Real_Literal (Text : Standard.String) return Variant is (To_Variant (Long_Float'Value (Text)));
   function Variant_String_Literal (Text : Wide_Wide_String) return Variant is (To_Variant (UTF_8 (Text)));

   Boolean_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : Boolean) return Variant is
      Value : aliased Interfaces.Unsigned_8 := Boolean'Pos (Item);
   begin
      return Result : Variant do
         Runtime.To_Variant (Boolean_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_BOOL, Value'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_Boolean (Item : Variant) return Boolean is
      Value : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.From_Variant (Boolean_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_BOOL, Item.Value.Native'Address,
        Value'Address);
      return Value /= 0;
   end To_Boolean;

   Integer_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : Long_Long_Integer) return Variant is
      Value : aliased Interfaces.Integer_64 := Interfaces.Integer_64 (Item);
   begin
      return Result : Variant do
         Runtime.To_Variant (Integer_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_INT, Value'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_Integer (Item : Variant) return Long_Long_Integer is
      Value : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.From_Variant (Integer_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_INT, Item.Value.Native'Address,
        Value'Address);
      return Long_Long_Integer (Value);
   end To_Integer;

   Float_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : Long_Float) return Variant is
      Value : aliased Long_Float := Item;
   begin
      return Result : Variant do
         Runtime.To_Variant (Float_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Value'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_Float (Item : Variant) return Long_Float is
      Value : aliased Long_Float := 0.0;
   begin
      Runtime.From_Variant (Float_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Item.Value.Native'Address,
        Value'Address);
      return Value;
   end To_Float;

   function To_Variant (Item : Standard.String) return Variant is (To_Variant (GString'(+Item)));

   Object_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : Wrapper'Class) return Variant is
      Value : aliased System.Address := Item.Handle;
   begin
      return Result : Variant do
         Runtime.To_Variant (Object_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_OBJECT, Value'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_Object (Item : Variant) return Wrapper'Class is
      Value : aliased System.Address := System.Null_Address;
   begin
      if Get_Type (Item) /= TYPE_OBJECT then
         raise Godot_Error with "the Variant holds no object";
      end if;
      Runtime.From_Variant (Object_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_OBJECT, Item.Value.Native'Address,
        Value'Address);
      return Runtime.Wrap (Value, Godot.Object.Object'Tag, Owned => False);
   end To_Object;

   GString_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : GString) return Variant is
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (GString_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_STRING, Item.Value.Native'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_GString (Item : Variant) return GString is
   begin
      return Result : GString do
         Runtime.Destroy (GString_Lifetime, Result.Value.Native'Address);
         Runtime.From_Variant (GString_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_STRING, Item.Value.Native'Address,
           Result.Value.Native'Address);
      end return;
   end To_GString;

   Vector2_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : Vector2) return Variant is
      Value : aliased Vector2 := Item;
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (Vector2_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Value'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_Vector2 (Item : Variant) return Vector2 is
   begin
      return Result : Vector2 do
         Runtime.From_Variant (Vector2_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Item.Value.Native'Address,
           Result'Address);
      end return;
   end To_Vector2;

   Vector2i_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : Vector2i) return Variant is
      Value : aliased Vector2i := Item;
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (Vector2i_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Value'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_Vector2i (Item : Variant) return Vector2i is
   begin
      return Result : Vector2i do
         Runtime.From_Variant (Vector2i_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Item.Value.Native'Address,
           Result'Address);
      end return;
   end To_Vector2i;

   Rect2_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : Rect2) return Variant is
      Value : aliased Rect2 := Item;
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (Rect2_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_RECT2, Value'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_Rect2 (Item : Variant) return Rect2 is
   begin
      return Result : Rect2 do
         Runtime.From_Variant (Rect2_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_RECT2, Item.Value.Native'Address,
           Result'Address);
      end return;
   end To_Rect2;

   Rect2i_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : Rect2i) return Variant is
      Value : aliased Rect2i := Item;
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (Rect2i_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_RECT2I, Value'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_Rect2i (Item : Variant) return Rect2i is
   begin
      return Result : Rect2i do
         Runtime.From_Variant (Rect2i_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_RECT2I, Item.Value.Native'Address,
           Result'Address);
      end return;
   end To_Rect2i;

   Vector3_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : Vector3) return Variant is
      Value : aliased Vector3 := Item;
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (Vector3_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Value'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_Vector3 (Item : Variant) return Vector3 is
   begin
      return Result : Vector3 do
         Runtime.From_Variant (Vector3_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Item.Value.Native'Address,
           Result'Address);
      end return;
   end To_Vector3;

   Vector3i_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : Vector3i) return Variant is
      Value : aliased Vector3i := Item;
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (Vector3i_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Value'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_Vector3i (Item : Variant) return Vector3i is
   begin
      return Result : Vector3i do
         Runtime.From_Variant (Vector3i_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Item.Value.Native'Address,
           Result'Address);
      end return;
   end To_Vector3i;

   Transform2D_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : Transform2D) return Variant is
      Value : aliased Transform2D := Item;
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (Transform2D_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, Value'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_Transform2D (Item : Variant) return Transform2D is
   begin
      return Result : Transform2D do
         Runtime.From_Variant (Transform2D_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D,
           Item.Value.Native'Address, Result'Address);
      end return;
   end To_Transform2D;

   Vector4_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : Vector4) return Variant is
      Value : aliased Vector4 := Item;
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (Vector4_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Value'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_Vector4 (Item : Variant) return Vector4 is
   begin
      return Result : Vector4 do
         Runtime.From_Variant (Vector4_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Item.Value.Native'Address,
           Result'Address);
      end return;
   end To_Vector4;

   Vector4i_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : Vector4i) return Variant is
      Value : aliased Vector4i := Item;
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (Vector4i_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Value'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_Vector4i (Item : Variant) return Vector4i is
   begin
      return Result : Vector4i do
         Runtime.From_Variant (Vector4i_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Item.Value.Native'Address,
           Result'Address);
      end return;
   end To_Vector4i;

   Plane_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : Plane) return Variant is
      Value : aliased Plane := Item;
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (Plane_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, Value'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_Plane (Item : Variant) return Plane is
   begin
      return Result : Plane do
         Runtime.From_Variant (Plane_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, Item.Value.Native'Address,
           Result'Address);
      end return;
   end To_Plane;

   Quaternion_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : Quaternion) return Variant is
      Value : aliased Quaternion := Item;
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (Quaternion_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Value'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_Quaternion (Item : Variant) return Quaternion is
   begin
      return Result : Quaternion do
         Runtime.From_Variant (Quaternion_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION,
           Item.Value.Native'Address, Result'Address);
      end return;
   end To_Quaternion;

   AABB_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : AABB) return Variant is
      Value : aliased AABB := Item;
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (AABB_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_AABB, Value'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_AABB (Item : Variant) return AABB is
   begin
      return Result : AABB do
         Runtime.From_Variant (AABB_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_AABB, Item.Value.Native'Address,
           Result'Address);
      end return;
   end To_AABB;

   Basis_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : Basis) return Variant is
      Value : aliased Basis := Item;
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (Basis_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, Value'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_Basis (Item : Variant) return Basis is
   begin
      return Result : Basis do
         Runtime.From_Variant (Basis_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, Item.Value.Native'Address,
           Result'Address);
      end return;
   end To_Basis;

   Transform3D_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : Transform3D) return Variant is
      Value : aliased Transform3D := Item;
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (Transform3D_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, Value'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_Transform3D (Item : Variant) return Transform3D is
   begin
      return Result : Transform3D do
         Runtime.From_Variant (Transform3D_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D,
           Item.Value.Native'Address, Result'Address);
      end return;
   end To_Transform3D;

   Projection_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : Projection) return Variant is
      Value : aliased Projection := Item;
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (Projection_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION, Value'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_Projection (Item : Variant) return Projection is
   begin
      return Result : Projection do
         Runtime.From_Variant (Projection_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION,
           Item.Value.Native'Address, Result'Address);
      end return;
   end To_Projection;

   Color_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : Color) return Variant is
      Value : aliased Color := Item;
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (Color_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, Value'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_Color (Item : Variant) return Color is
   begin
      return Result : Color do
         Runtime.From_Variant (Color_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, Item.Value.Native'Address,
           Result'Address);
      end return;
   end To_Color;

   StringName_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : StringName) return Variant is
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (StringName_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_StringName (Item : Variant) return StringName is
   begin
      return Result : StringName do
         Runtime.Destroy (StringName_Lifetime, Result.Value.Native'Address);
         Runtime.From_Variant (StringName_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_StringName;

   NodePath_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : NodePath) return Variant is
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (NodePath_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_NODE_PATH, Item.Value.Native'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_NodePath (Item : Variant) return NodePath is
   begin
      return Result : NodePath do
         Runtime.Destroy (NodePath_Lifetime, Result.Value.Native'Address);
         Runtime.From_Variant (NodePath_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_NODE_PATH, Item.Value.Native'Address,
           Result.Value.Native'Address);
      end return;
   end To_NodePath;

   RID_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : RID) return Variant is
      Value : aliased RID := Item;
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (RID_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_RID, Value'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_RID (Item : Variant) return RID is
   begin
      return Result : RID do
         Runtime.From_Variant (RID_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_RID, Item.Value.Native'Address,
           Result'Address);
      end return;
   end To_RID;

   Callable_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : Callable) return Variant is
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (Callable_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, Item.Value.Native'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_Callable (Item : Variant) return Callable is
   begin
      return Result : Callable do
         Runtime.Destroy (Callable_Lifetime, Result.Value.Native'Address);
         Runtime.From_Variant (Callable_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, Item.Value.Native'Address,
           Result.Value.Native'Address);
      end return;
   end To_Callable;

   Signal_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : Signal) return Variant is
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (Signal_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_SIGNAL, Item.Value.Native'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_Signal (Item : Variant) return Signal is
   begin
      return Result : Signal do
         Runtime.Destroy (Signal_Lifetime, Result.Value.Native'Address);
         Runtime.From_Variant (Signal_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_SIGNAL, Item.Value.Native'Address,
           Result.Value.Native'Address);
      end return;
   end To_Signal;

   Dictionary_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : Dictionary) return Variant is
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (Dictionary_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_Dictionary (Item : Variant) return Dictionary is
   begin
      return Result : Dictionary do
         Runtime.Destroy (Dictionary_Lifetime, Result.Value.Native'Address);
         Runtime.From_Variant (Dictionary_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_Dictionary;

   GArray_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : GArray) return Variant is
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (GArray_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, Item.Value.Native'Address,
           Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_GArray (Item : Variant) return GArray is
   begin
      return Result : GArray do
         Runtime.Destroy (GArray_Lifetime, Result.Value.Native'Address);
         Runtime.From_Variant (GArray_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, Item.Value.Native'Address,
           Result.Value.Native'Address);
      end return;
   end To_GArray;

   PackedByteArray_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : PackedByteArray) return Variant is
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (PackedByteArray_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_PackedByteArray (Item : Variant) return PackedByteArray is
   begin
      return Result : PackedByteArray do
         Runtime.Destroy (PackedByteArray_Lifetime, Result.Value.Native'Address);
         Runtime.From_Variant (PackedByteArray_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_PackedByteArray;

   PackedInt32Array_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : PackedInt32Array) return Variant is
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (PackedInt32Array_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_PackedInt32Array (Item : Variant) return PackedInt32Array is
   begin
      return Result : PackedInt32Array do
         Runtime.Destroy (PackedInt32Array_Lifetime, Result.Value.Native'Address);
         Runtime.From_Variant (PackedInt32Array_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_PackedInt32Array;

   PackedInt64Array_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : PackedInt64Array) return Variant is
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (PackedInt64Array_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_PackedInt64Array (Item : Variant) return PackedInt64Array is
   begin
      return Result : PackedInt64Array do
         Runtime.Destroy (PackedInt64Array_Lifetime, Result.Value.Native'Address);
         Runtime.From_Variant (PackedInt64Array_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_PackedInt64Array;

   PackedFloat32Array_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : PackedFloat32Array) return Variant is
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (PackedFloat32Array_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_PackedFloat32Array (Item : Variant) return PackedFloat32Array is
   begin
      return Result : PackedFloat32Array do
         Runtime.Destroy (PackedFloat32Array_Lifetime, Result.Value.Native'Address);
         Runtime.From_Variant (PackedFloat32Array_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_PackedFloat32Array;

   PackedFloat64Array_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : PackedFloat64Array) return Variant is
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (PackedFloat64Array_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_PackedFloat64Array (Item : Variant) return PackedFloat64Array is
   begin
      return Result : PackedFloat64Array do
         Runtime.Destroy (PackedFloat64Array_Lifetime, Result.Value.Native'Address);
         Runtime.From_Variant (PackedFloat64Array_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_PackedFloat64Array;

   PackedStringArray_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : PackedStringArray) return Variant is
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (PackedStringArray_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_PackedStringArray (Item : Variant) return PackedStringArray is
   begin
      return Result : PackedStringArray do
         Runtime.Destroy (PackedStringArray_Lifetime, Result.Value.Native'Address);
         Runtime.From_Variant (PackedStringArray_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_PackedStringArray;

   PackedVector2Array_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : PackedVector2Array) return Variant is
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (PackedVector2Array_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_PackedVector2Array (Item : Variant) return PackedVector2Array is
   begin
      return Result : PackedVector2Array do
         Runtime.Destroy (PackedVector2Array_Lifetime, Result.Value.Native'Address);
         Runtime.From_Variant (PackedVector2Array_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_PackedVector2Array;

   PackedVector3Array_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : PackedVector3Array) return Variant is
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (PackedVector3Array_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_PackedVector3Array (Item : Variant) return PackedVector3Array is
   begin
      return Result : PackedVector3Array do
         Runtime.Destroy (PackedVector3Array_Lifetime, Result.Value.Native'Address);
         Runtime.From_Variant (PackedVector3Array_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_PackedVector3Array;

   PackedColorArray_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : PackedColorArray) return Variant is
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (PackedColorArray_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_PackedColorArray (Item : Variant) return PackedColorArray is
   begin
      return Result : PackedColorArray do
         Runtime.Destroy (PackedColorArray_Lifetime, Result.Value.Native'Address);
         Runtime.From_Variant (PackedColorArray_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_PackedColorArray;

   PackedVector4Array_Conversion : Runtime.Variant_Conversion_Cache;

   function To_Variant (Item : PackedVector4Array) return Variant is
   begin
      return Result : Variant do
         Runtime.Variant_Destroy (Result.Value.Native'Address);
         Runtime.To_Variant (PackedVector4Array_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_Variant;

   function To_PackedVector4Array (Item : Variant) return PackedVector4Array is
   begin
      return Result : PackedVector4Array do
         Runtime.Destroy (PackedVector4Array_Lifetime, Result.Value.Native'Address);
         Runtime.From_Variant (PackedVector4Array_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY,
           Item.Value.Native'Address, Result.Value.Native'Address);
      end return;
   end To_PackedVector4Array;

   function From_Variant (Item : Variant) return Standard.String is (To_String (To_GString (Item)));

   GString_Constructor_2 : Runtime.Constructor_Cache;

   function To_GString (From : Godot.StringName) return Godot.GString is
   begin
      return Result : Godot.GString do
         Runtime.Destroy (GString_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (GString_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_STRING, 2,
            Result.Value.Native'Address, [From.Value.Native'Address]);
      end return;
   end To_GString;

   GString_Constructor_3 : Runtime.Constructor_Cache;

   function To_GString (From : Godot.NodePath) return Godot.GString is
   begin
      return Result : Godot.GString do
         Runtime.Destroy (GString_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (GString_Constructor_3, Thin.GDEXTENSION_VARIANT_TYPE_STRING, 3,
            Result.Value.Native'Address, [From.Value.Native'Address]);
      end return;
   end To_GString;

   GString_Casecmp_To_Method : Runtime.Builtin_Method_Cache;

   function Casecmp_To (Self : Godot.GString; To : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GString_Casecmp_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "casecmp_to", 2920860731,
         Self.Value.Native'Address, [To.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Casecmp_To;

   GString_Nocasecmp_To_Method : Runtime.Builtin_Method_Cache;

   function Nocasecmp_To (Self : Godot.GString; To : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GString_Nocasecmp_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "nocasecmp_to",
         2920860731, Self.Value.Native'Address, [To.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Nocasecmp_To;

   GString_Naturalcasecmp_To_Method : Runtime.Builtin_Method_Cache;

   function Naturalcasecmp_To (Self : Godot.GString; To : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GString_Naturalcasecmp_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING,
         "naturalcasecmp_to", 2920860731, Self.Value.Native'Address, [To.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Naturalcasecmp_To;

   GString_Naturalnocasecmp_To_Method : Runtime.Builtin_Method_Cache;

   function Naturalnocasecmp_To (Self : Godot.GString; To : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GString_Naturalnocasecmp_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING,
         "naturalnocasecmp_to", 2920860731, Self.Value.Native'Address, [To.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Naturalnocasecmp_To;

   GString_Filecasecmp_To_Method : Runtime.Builtin_Method_Cache;

   function Filecasecmp_To (Self : Godot.GString; To : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GString_Filecasecmp_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "filecasecmp_to",
         2920860731, Self.Value.Native'Address, [To.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Filecasecmp_To;

   GString_Filenocasecmp_To_Method : Runtime.Builtin_Method_Cache;

   function Filenocasecmp_To (Self : Godot.GString; To : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GString_Filenocasecmp_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "filenocasecmp_to",
         2920860731, Self.Value.Native'Address, [To.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Filenocasecmp_To;

   GString_Length_Method : Runtime.Builtin_Method_Cache;

   function Length (Self : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GString_Length_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "length", 3173160232,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Length;

   GString_Substr_Method : Runtime.Builtin_Method_Cache;

   function Substr
     (Self : Godot.GString;
      From : Long_Long_Integer;
      Len  : Long_Long_Integer := -1) return Godot.GString is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Len_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Len);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Substr_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "substr", 787537301,
         Self.Value.Native'Address, [From_Argument'Address, Len_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Substr;

   GString_Get_Slice_Method : Runtime.Builtin_Method_Cache;

   function Get_Slice
     (Self      : Godot.GString;
      Delimiter : Godot.GString;
      Slice     : Long_Long_Integer) return Godot.GString is
      Slice_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Slice);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Get_Slice_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "get_slice", 3535100402,
         Self.Value.Native'Address, [Delimiter.Value.Native'Address, Slice_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Slice;

   GString_Get_Slicec_Method : Runtime.Builtin_Method_Cache;

   function Get_Slicec
     (Self      : Godot.GString;
      Delimiter : Long_Long_Integer;
      Slice     : Long_Long_Integer) return Godot.GString is
      Delimiter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Delimiter);
      Slice_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Slice);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Get_Slicec_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "get_slicec", 787537301,
         Self.Value.Native'Address, [Delimiter_Argument'Address, Slice_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Slicec;

   GString_Get_Slice_Count_Method : Runtime.Builtin_Method_Cache;

   function Get_Slice_Count (Self : Godot.GString; Delimiter : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GString_Get_Slice_Count_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "get_slice_count",
         2920860731, Self.Value.Native'Address, [Delimiter.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Get_Slice_Count;

   GString_Find_Method : Runtime.Builtin_Method_Cache;

   function Find
     (Self : Godot.GString;
      What : Godot.GString;
      From : Long_Long_Integer := 0) return Long_Long_Integer is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GString_Find_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "find", 1760645412,
         Self.Value.Native'Address, [What.Value.Native'Address, From_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Find;

   GString_Findn_Method : Runtime.Builtin_Method_Cache;

   function Findn
     (Self : Godot.GString;
      What : Godot.GString;
      From : Long_Long_Integer := 0) return Long_Long_Integer is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GString_Findn_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "findn", 1760645412,
         Self.Value.Native'Address, [What.Value.Native'Address, From_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Findn;

   GString_Count_Method : Runtime.Builtin_Method_Cache;

   function Count
     (Self : Godot.GString;
      What : Godot.GString;
      From : Long_Long_Integer := 0;
      To   : Long_Long_Integer := 0) return Long_Long_Integer is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      To_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GString_Count_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "count", 2343087891,
         Self.Value.Native'Address, [What.Value.Native'Address, From_Argument'Address, To_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Count;

   GString_Countn_Method : Runtime.Builtin_Method_Cache;

   function Countn
     (Self : Godot.GString;
      What : Godot.GString;
      From : Long_Long_Integer := 0;
      To   : Long_Long_Integer := 0) return Long_Long_Integer is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      To_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GString_Countn_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "countn", 2343087891,
         Self.Value.Native'Address, [What.Value.Native'Address, From_Argument'Address, To_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Countn;

   GString_Rfind_Method : Runtime.Builtin_Method_Cache;

   function Rfind
     (Self : Godot.GString;
      What : Godot.GString;
      From : Long_Long_Integer := -1) return Long_Long_Integer is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GString_Rfind_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "rfind", 1760645412,
         Self.Value.Native'Address, [What.Value.Native'Address, From_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Rfind;

   GString_Rfindn_Method : Runtime.Builtin_Method_Cache;

   function Rfindn
     (Self : Godot.GString;
      What : Godot.GString;
      From : Long_Long_Integer := -1) return Long_Long_Integer is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GString_Rfindn_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "rfindn", 1760645412,
         Self.Value.Native'Address, [What.Value.Native'Address, From_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Rfindn;

   GString_Match_Method : Runtime.Builtin_Method_Cache;

   function Match (Self : Godot.GString; Expr : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GString_Match_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "match", 2566493496,
         Self.Value.Native'Address, [Expr.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Match;

   GString_Matchn_Method : Runtime.Builtin_Method_Cache;

   function Matchn (Self : Godot.GString; Expr : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GString_Matchn_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "matchn", 2566493496,
         Self.Value.Native'Address, [Expr.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Matchn;

   GString_Begins_With_Method : Runtime.Builtin_Method_Cache;

   function Begins_With (Self : Godot.GString; Text : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GString_Begins_With_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "begins_with",
         2566493496, Self.Value.Native'Address, [Text.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Begins_With;

   GString_Ends_With_Method : Runtime.Builtin_Method_Cache;

   function Ends_With (Self : Godot.GString; Text : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GString_Ends_With_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "ends_with", 2566493496,
         Self.Value.Native'Address, [Text.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Ends_With;

   GString_Is_Subsequence_Of_Method : Runtime.Builtin_Method_Cache;

   function Is_Subsequence_Of (Self : Godot.GString; Text : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GString_Is_Subsequence_Of_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING,
         "is_subsequence_of", 2566493496, Self.Value.Native'Address, [Text.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Subsequence_Of;

   GString_Is_Subsequence_Ofn_Method : Runtime.Builtin_Method_Cache;

   function Is_Subsequence_Ofn (Self : Godot.GString; Text : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GString_Is_Subsequence_Ofn_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING,
         "is_subsequence_ofn", 2566493496, Self.Value.Native'Address, [Text.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Subsequence_Ofn;

   GString_Bigrams_Method : Runtime.Builtin_Method_Cache;

   function Bigrams (Self : Godot.GString) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call_Builtin (GString_Bigrams_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "bigrams", 747180633,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Bigrams;

   GString_Similarity_Method : Runtime.Builtin_Method_Cache;

   function Similarity (Self : Godot.GString; Text : Godot.GString) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (GString_Similarity_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "similarity", 2697460964,
         Self.Value.Native'Address, [Text.Value.Native'Address], Result'Address);
      return Result;
   end Similarity;

   GString_Format_Method : Runtime.Builtin_Method_Cache;

   function Format
     (Self        : Godot.GString;
      Values      : Godot.Variant;
      Placeholder : Godot.GString := +"{_}") return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Format_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "format", 3212199029,
         Self.Value.Native'Address, [Values.Value.Native'Address, Placeholder.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Format;

   GString_Replace_Method : Runtime.Builtin_Method_Cache;

   function Replace
     (Self    : Godot.GString;
      What    : Godot.GString;
      Forwhat : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Replace_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "replace", 1340436205,
         Self.Value.Native'Address, [What.Value.Native'Address, Forwhat.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Replace;

   GString_Replacen_Method : Runtime.Builtin_Method_Cache;

   function Replacen
     (Self    : Godot.GString;
      What    : Godot.GString;
      Forwhat : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Replacen_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "replacen", 1340436205,
         Self.Value.Native'Address, [What.Value.Native'Address, Forwhat.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Replacen;

   GString_Replace_Char_Method : Runtime.Builtin_Method_Cache;

   function Replace_Char
     (Self       : Godot.GString;
      Key        : Long_Long_Integer;
      With_Value : Long_Long_Integer) return Godot.GString is
      Key_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key);
      With_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (With_Value);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Replace_Char_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "replace_char",
         787537301, Self.Value.Native'Address, [Key_Argument'Address, With_Value_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Replace_Char;

   GString_Replace_Chars_Method : Runtime.Builtin_Method_Cache;

   function Replace_Chars
     (Self       : Godot.GString;
      Keys       : Godot.GString;
      With_Value : Long_Long_Integer) return Godot.GString is
      With_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (With_Value);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Replace_Chars_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "replace_chars",
         3535100402, Self.Value.Native'Address, [Keys.Value.Native'Address, With_Value_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Replace_Chars;

   GString_Remove_Char_Method : Runtime.Builtin_Method_Cache;

   function Remove_Char (Self : Godot.GString; What : Long_Long_Integer) return Godot.GString is
      What_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (What);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Remove_Char_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "remove_char",
         2162347432, Self.Value.Native'Address, [What_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Remove_Char;

   GString_Remove_Chars_Method : Runtime.Builtin_Method_Cache;

   function Remove_Chars (Self : Godot.GString; Chars : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Remove_Chars_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "remove_chars",
         3134094431, Self.Value.Native'Address, [Chars.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Remove_Chars;

   GString_Repeat_Method : Runtime.Builtin_Method_Cache;

   function Repeat (Self : Godot.GString; Count : Long_Long_Integer) return Godot.GString is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Repeat_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "repeat", 2162347432,
         Self.Value.Native'Address, [Count_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Repeat;

   GString_Reverse_Value_Method : Runtime.Builtin_Method_Cache;

   function Reverse_Value (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Reverse_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "reverse", 3942272618,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Reverse_Value;

   GString_Insert_Method : Runtime.Builtin_Method_Cache;

   function Insert
     (Self     : Godot.GString;
      Position : Long_Long_Integer;
      What     : Godot.GString) return Godot.GString is
      Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Position);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Insert_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "insert", 248737229,
         Self.Value.Native'Address, [Position_Argument'Address, What.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Insert;

   GString_Erase_Method : Runtime.Builtin_Method_Cache;

   function Erase
     (Self     : Godot.GString;
      Position : Long_Long_Integer;
      Chars    : Long_Long_Integer := 1) return Godot.GString is
      Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Position);
      Chars_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Chars);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Erase_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "erase", 787537301,
         Self.Value.Native'Address, [Position_Argument'Address, Chars_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Erase;

   GString_Capitalize_Method : Runtime.Builtin_Method_Cache;

   function Capitalize (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Capitalize_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "capitalize", 3942272618,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Capitalize;

   GString_To_Camel_Case_Method : Runtime.Builtin_Method_Cache;

   function To_Camel_Case (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_To_Camel_Case_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "to_camel_case",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Camel_Case;

   GString_To_Pascal_Case_Method : Runtime.Builtin_Method_Cache;

   function To_Pascal_Case (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_To_Pascal_Case_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "to_pascal_case",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Pascal_Case;

   GString_To_Snake_Case_Method : Runtime.Builtin_Method_Cache;

   function To_Snake_Case (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_To_Snake_Case_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "to_snake_case",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Snake_Case;

   GString_To_Kebab_Case_Method : Runtime.Builtin_Method_Cache;

   function To_Kebab_Case (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_To_Kebab_Case_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "to_kebab_case",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Kebab_Case;

   GString_Split_Method : Runtime.Builtin_Method_Cache;

   function Split
     (Self        : Godot.GString;
      Delimiter   : Godot.GString := +"";
      Allow_Empty : Boolean := True;
      Maxsplit    : Long_Long_Integer := 0) return Godot.PackedStringArray is
      Allow_Empty_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Empty);
      Maxsplit_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Maxsplit);
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call_Builtin (GString_Split_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "split", 1252735785,
         Self.Value.Native'Address, [Delimiter.Value.Native'Address, Allow_Empty_Argument'Address,
         Maxsplit_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Split;

   GString_Rsplit_Method : Runtime.Builtin_Method_Cache;

   function Rsplit
     (Self        : Godot.GString;
      Delimiter   : Godot.GString := +"";
      Allow_Empty : Boolean := True;
      Maxsplit    : Long_Long_Integer := 0) return Godot.PackedStringArray is
      Allow_Empty_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Empty);
      Maxsplit_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Maxsplit);
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call_Builtin (GString_Rsplit_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "rsplit", 1252735785,
         Self.Value.Native'Address, [Delimiter.Value.Native'Address, Allow_Empty_Argument'Address,
         Maxsplit_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Rsplit;

   GString_Split_Floats_Method : Runtime.Builtin_Method_Cache;

   function Split_Floats
     (Self        : Godot.GString;
      Delimiter   : Godot.GString;
      Allow_Empty : Boolean := True) return Godot.PackedFloat64Array is
      Allow_Empty_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Empty);
      Result : aliased Godot.PackedFloat64Array;
   begin
      Runtime.Call_Builtin (GString_Split_Floats_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "split_floats",
         2092079095, Self.Value.Native'Address, [Delimiter.Value.Native'Address, Allow_Empty_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Split_Floats;

   GString_Join_Method : Runtime.Builtin_Method_Cache;

   function Join (Self : Godot.GString; Parts : Godot.PackedStringArray) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Join_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "join", 3595973238,
         Self.Value.Native'Address, [Parts.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Join;

   GString_To_Upper_Method : Runtime.Builtin_Method_Cache;

   function To_Upper (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_To_Upper_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "to_upper", 3942272618,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Upper;

   GString_To_Lower_Method : Runtime.Builtin_Method_Cache;

   function To_Lower (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_To_Lower_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "to_lower", 3942272618,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Lower;

   GString_Left_Method : Runtime.Builtin_Method_Cache;

   function Left (Self : Godot.GString; Length : Long_Long_Integer) return Godot.GString is
      Length_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Length);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Left_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "left", 2162347432,
         Self.Value.Native'Address, [Length_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Left;

   GString_Right_Method : Runtime.Builtin_Method_Cache;

   function Right (Self : Godot.GString; Length : Long_Long_Integer) return Godot.GString is
      Length_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Length);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Right_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "right", 2162347432,
         Self.Value.Native'Address, [Length_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Right;

   GString_Strip_Edges_Method : Runtime.Builtin_Method_Cache;

   function Strip_Edges
     (Self  : Godot.GString;
      Left  : Boolean := True;
      Right : Boolean := True) return Godot.GString is
      Left_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Left);
      Right_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Right);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Strip_Edges_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "strip_edges",
         907855311, Self.Value.Native'Address, [Left_Argument'Address, Right_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Strip_Edges;

   GString_Strip_Escapes_Method : Runtime.Builtin_Method_Cache;

   function Strip_Escapes (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Strip_Escapes_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "strip_escapes",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Strip_Escapes;

   GString_Lstrip_Method : Runtime.Builtin_Method_Cache;

   function Lstrip (Self : Godot.GString; Chars : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Lstrip_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "lstrip", 3134094431,
         Self.Value.Native'Address, [Chars.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Lstrip;

   GString_Rstrip_Method : Runtime.Builtin_Method_Cache;

   function Rstrip (Self : Godot.GString; Chars : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Rstrip_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "rstrip", 3134094431,
         Self.Value.Native'Address, [Chars.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Rstrip;

   GString_Get_Extension_Method : Runtime.Builtin_Method_Cache;

   function Get_Extension (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Get_Extension_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "get_extension",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Extension;

   GString_Get_Basename_Method : Runtime.Builtin_Method_Cache;

   function Get_Basename (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Get_Basename_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "get_basename",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Basename;

   GString_Path_Join_Method : Runtime.Builtin_Method_Cache;

   function Path_Join (Self : Godot.GString; Path : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Path_Join_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "path_join", 3134094431,
         Self.Value.Native'Address, [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Path_Join;

   GString_Unicode_At_Method : Runtime.Builtin_Method_Cache;

   function Unicode_At (Self : Godot.GString; At_Value : Long_Long_Integer) return Long_Long_Integer is
      At_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (At_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GString_Unicode_At_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "unicode_at", 4103005248,
         Self.Value.Native'Address, [At_Value_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Unicode_At;

   GString_Indent_Method : Runtime.Builtin_Method_Cache;

   function Indent (Self : Godot.GString; Prefix : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Indent_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "indent", 3134094431,
         Self.Value.Native'Address, [Prefix.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Indent;

   GString_Dedent_Method : Runtime.Builtin_Method_Cache;

   function Dedent (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Dedent_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "dedent", 3942272618,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Dedent;

   GString_Hash_Method : Runtime.Builtin_Method_Cache;

   function Hash (Self : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GString_Hash_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "hash", 3173160232,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Hash;

   GString_Md_5_Text_Method : Runtime.Builtin_Method_Cache;

   function Md_5_Text (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Md_5_Text_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "md5_text", 3942272618,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Md_5_Text;

   GString_Sha_1_Text_Method : Runtime.Builtin_Method_Cache;

   function Sha_1_Text (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Sha_1_Text_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "sha1_text", 3942272618,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Sha_1_Text;

   GString_Sha_256_Text_Method : Runtime.Builtin_Method_Cache;

   function Sha_256_Text (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Sha_256_Text_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "sha256_text",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Sha_256_Text;

   GString_Md_5_Buffer_Method : Runtime.Builtin_Method_Cache;

   function Md_5_Buffer (Self : Godot.GString) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (GString_Md_5_Buffer_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "md5_buffer", 247621236,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Md_5_Buffer;

   GString_Sha_1_Buffer_Method : Runtime.Builtin_Method_Cache;

   function Sha_1_Buffer (Self : Godot.GString) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (GString_Sha_1_Buffer_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "sha1_buffer",
         247621236, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Sha_1_Buffer;

   GString_Sha_256_Buffer_Method : Runtime.Builtin_Method_Cache;

   function Sha_256_Buffer (Self : Godot.GString) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (GString_Sha_256_Buffer_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "sha256_buffer",
         247621236, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Sha_256_Buffer;

   GString_Is_Empty_Method : Runtime.Builtin_Method_Cache;

   function Is_Empty (Self : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GString_Is_Empty_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "is_empty", 3918633141,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Empty;

   GString_Contains_Method : Runtime.Builtin_Method_Cache;

   function Contains (Self : Godot.GString; What : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GString_Contains_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "contains", 2566493496,
         Self.Value.Native'Address, [What.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Contains;

   GString_Containsn_Method : Runtime.Builtin_Method_Cache;

   function Containsn (Self : Godot.GString; What : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GString_Containsn_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "containsn", 2566493496,
         Self.Value.Native'Address, [What.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Containsn;

   GString_Is_Absolute_Path_Method : Runtime.Builtin_Method_Cache;

   function Is_Absolute_Path (Self : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GString_Is_Absolute_Path_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "is_absolute_path",
         3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Absolute_Path;

   GString_Is_Relative_Path_Method : Runtime.Builtin_Method_Cache;

   function Is_Relative_Path (Self : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GString_Is_Relative_Path_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "is_relative_path",
         3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Relative_Path;

   GString_Simplify_Path_Method : Runtime.Builtin_Method_Cache;

   function Simplify_Path (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Simplify_Path_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "simplify_path",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Simplify_Path;

   GString_Get_Base_Dir_Method : Runtime.Builtin_Method_Cache;

   function Get_Base_Dir (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Get_Base_Dir_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "get_base_dir",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Base_Dir;

   GString_Get_File_Method : Runtime.Builtin_Method_Cache;

   function Get_File (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Get_File_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "get_file", 3942272618,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_File;

   GString_Xml_Escape_Method : Runtime.Builtin_Method_Cache;

   function Xml_Escape (Self : Godot.GString; Escape_Quotes : Boolean := False) return Godot.GString is
      Escape_Quotes_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Escape_Quotes);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Xml_Escape_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "xml_escape", 3429816538,
         Self.Value.Native'Address, [Escape_Quotes_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Xml_Escape;

   GString_Xml_Unescape_Method : Runtime.Builtin_Method_Cache;

   function Xml_Unescape (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Xml_Unescape_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "xml_unescape",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Xml_Unescape;

   GString_Uri_Encode_Method : Runtime.Builtin_Method_Cache;

   function Uri_Encode (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Uri_Encode_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "uri_encode", 3942272618,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Uri_Encode;

   GString_Uri_Decode_Method : Runtime.Builtin_Method_Cache;

   function Uri_Decode (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Uri_Decode_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "uri_decode", 3942272618,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Uri_Decode;

   GString_Uri_File_Decode_Method : Runtime.Builtin_Method_Cache;

   function Uri_File_Decode (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Uri_File_Decode_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "uri_file_decode",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Uri_File_Decode;

   GString_C_Escape_Method : Runtime.Builtin_Method_Cache;

   function C_Escape (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_C_Escape_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "c_escape", 3942272618,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end C_Escape;

   GString_C_Unescape_Method : Runtime.Builtin_Method_Cache;

   function C_Unescape (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_C_Unescape_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "c_unescape", 3942272618,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end C_Unescape;

   GString_Json_Escape_Method : Runtime.Builtin_Method_Cache;

   function Json_Escape (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Json_Escape_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "json_escape",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Json_Escape;

   GString_Validate_Node_Name_Method : Runtime.Builtin_Method_Cache;

   function Validate_Node_Name (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Validate_Node_Name_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING,
         "validate_node_name", 3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Validate_Node_Name;

   GString_Validate_Filename_Method : Runtime.Builtin_Method_Cache;

   function Validate_Filename (Self : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Validate_Filename_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING,
         "validate_filename", 3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Validate_Filename;

   GString_Is_Valid_Ascii_Identifier_Method : Runtime.Builtin_Method_Cache;

   function Is_Valid_Ascii_Identifier (Self : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GString_Is_Valid_Ascii_Identifier_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING,
         "is_valid_ascii_identifier", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Valid_Ascii_Identifier;

   GString_Is_Valid_Unicode_Identifier_Method : Runtime.Builtin_Method_Cache;

   function Is_Valid_Unicode_Identifier (Self : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GString_Is_Valid_Unicode_Identifier_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING,
         "is_valid_unicode_identifier", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Valid_Unicode_Identifier;

   GString_Is_Valid_Identifier_Method : Runtime.Builtin_Method_Cache;

   function Is_Valid_Identifier (Self : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GString_Is_Valid_Identifier_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING,
         "is_valid_identifier", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Valid_Identifier;

   GString_Is_Valid_Int_Method : Runtime.Builtin_Method_Cache;

   function Is_Valid_Int (Self : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GString_Is_Valid_Int_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "is_valid_int",
         3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Valid_Int;

   GString_Is_Valid_Float_Method : Runtime.Builtin_Method_Cache;

   function Is_Valid_Float (Self : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GString_Is_Valid_Float_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "is_valid_float",
         3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Valid_Float;

   GString_Is_Valid_Hex_Number_Method : Runtime.Builtin_Method_Cache;

   function Is_Valid_Hex_Number (Self : Godot.GString; With_Prefix : Boolean := False) return Boolean is
      With_Prefix_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (With_Prefix);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GString_Is_Valid_Hex_Number_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING,
         "is_valid_hex_number", 593672999, Self.Value.Native'Address, [With_Prefix_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Valid_Hex_Number;

   GString_Is_Valid_Html_Color_Method : Runtime.Builtin_Method_Cache;

   function Is_Valid_Html_Color (Self : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GString_Is_Valid_Html_Color_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING,
         "is_valid_html_color", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Valid_Html_Color;

   GString_Is_Valid_Ip_Address_Method : Runtime.Builtin_Method_Cache;

   function Is_Valid_Ip_Address (Self : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GString_Is_Valid_Ip_Address_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING,
         "is_valid_ip_address", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Valid_Ip_Address;

   GString_Is_Valid_Filename_Method : Runtime.Builtin_Method_Cache;

   function Is_Valid_Filename (Self : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GString_Is_Valid_Filename_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING,
         "is_valid_filename", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Valid_Filename;

   GString_To_Int_Method : Runtime.Builtin_Method_Cache;

   function To_Int (Self : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GString_To_Int_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "to_int", 3173160232,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end To_Int;

   GString_To_Float_Method : Runtime.Builtin_Method_Cache;

   function To_Float (Self : Godot.GString) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (GString_To_Float_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "to_float", 466405837,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end To_Float;

   GString_Hex_To_Int_Method : Runtime.Builtin_Method_Cache;

   function Hex_To_Int (Self : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GString_Hex_To_Int_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "hex_to_int", 3173160232,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Hex_To_Int;

   GString_Bin_To_Int_Method : Runtime.Builtin_Method_Cache;

   function Bin_To_Int (Self : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GString_Bin_To_Int_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "bin_to_int", 3173160232,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Bin_To_Int;

   GString_Lpad_Method : Runtime.Builtin_Method_Cache;

   function Lpad
     (Self       : Godot.GString;
      Min_Length : Long_Long_Integer;
      Character  : Godot.GString := +" ") return Godot.GString is
      Min_Length_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Min_Length);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Lpad_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "lpad", 248737229,
         Self.Value.Native'Address, [Min_Length_Argument'Address, Character.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Lpad;

   GString_Rpad_Method : Runtime.Builtin_Method_Cache;

   function Rpad
     (Self       : Godot.GString;
      Min_Length : Long_Long_Integer;
      Character  : Godot.GString := +" ") return Godot.GString is
      Min_Length_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Min_Length);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Rpad_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "rpad", 248737229,
         Self.Value.Native'Address, [Min_Length_Argument'Address, Character.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Rpad;

   GString_Pad_Decimals_Method : Runtime.Builtin_Method_Cache;

   function Pad_Decimals (Self : Godot.GString; Digits_Value : Long_Long_Integer) return Godot.GString is
      Digits_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Digits_Value);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Pad_Decimals_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "pad_decimals",
         2162347432, Self.Value.Native'Address, [Digits_Value_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Pad_Decimals;

   GString_Pad_Zeros_Method : Runtime.Builtin_Method_Cache;

   function Pad_Zeros (Self : Godot.GString; Digits_Value : Long_Long_Integer) return Godot.GString is
      Digits_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Digits_Value);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Pad_Zeros_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "pad_zeros", 2162347432,
         Self.Value.Native'Address, [Digits_Value_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Pad_Zeros;

   GString_Trim_Prefix_Method : Runtime.Builtin_Method_Cache;

   function Trim_Prefix (Self : Godot.GString; Prefix : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Trim_Prefix_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "trim_prefix",
         3134094431, Self.Value.Native'Address, [Prefix.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Trim_Prefix;

   GString_Trim_Suffix_Method : Runtime.Builtin_Method_Cache;

   function Trim_Suffix (Self : Godot.GString; Suffix : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Trim_Suffix_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "trim_suffix",
         3134094431, Self.Value.Native'Address, [Suffix.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Trim_Suffix;

   GString_To_Ascii_Buffer_Method : Runtime.Builtin_Method_Cache;

   function To_Ascii_Buffer (Self : Godot.GString) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (GString_To_Ascii_Buffer_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "to_ascii_buffer",
         247621236, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Ascii_Buffer;

   GString_To_Utf_8_Buffer_Method : Runtime.Builtin_Method_Cache;

   function To_Utf_8_Buffer (Self : Godot.GString) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (GString_To_Utf_8_Buffer_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "to_utf8_buffer",
         247621236, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Utf_8_Buffer;

   GString_To_Utf_16_Buffer_Method : Runtime.Builtin_Method_Cache;

   function To_Utf_16_Buffer (Self : Godot.GString) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (GString_To_Utf_16_Buffer_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "to_utf16_buffer",
         247621236, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Utf_16_Buffer;

   GString_To_Utf_32_Buffer_Method : Runtime.Builtin_Method_Cache;

   function To_Utf_32_Buffer (Self : Godot.GString) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (GString_To_Utf_32_Buffer_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "to_utf32_buffer",
         247621236, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Utf_32_Buffer;

   GString_To_Wchar_Buffer_Method : Runtime.Builtin_Method_Cache;

   function To_Wchar_Buffer (Self : Godot.GString) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (GString_To_Wchar_Buffer_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "to_wchar_buffer",
         247621236, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Wchar_Buffer;

   GString_To_Multibyte_Char_Buffer_Method : Runtime.Builtin_Method_Cache;

   function To_Multibyte_Char_Buffer
     (Self     : Godot.GString;
      Encoding : Godot.GString := +"") return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (GString_To_Multibyte_Char_Buffer_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING,
         "to_multibyte_char_buffer", 3055765187, Self.Value.Native'Address, [Encoding.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end To_Multibyte_Char_Buffer;

   GString_Hex_Decode_Method : Runtime.Builtin_Method_Cache;

   function Hex_Decode (Self : Godot.GString) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (GString_Hex_Decode_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "hex_decode", 247621236,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Hex_Decode;

   GString_Num_Scientific_Method : Runtime.Builtin_Method_Cache;

   function Num_Scientific (Number : Long_Float) return Godot.GString is
      Number_Argument : aliased constant Long_Float := Number;
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Num_Scientific_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "num_scientific",
         2710373411, System.Null_Address, [Number_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Num_Scientific;

   GString_Num_Method : Runtime.Builtin_Method_Cache;

   function Num (Number : Long_Float; Decimals : Long_Long_Integer := -1) return Godot.GString is
      Number_Argument : aliased constant Long_Float := Number;
      Decimals_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Decimals);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Num_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "num", 1555901022,
         System.Null_Address, [Number_Argument'Address, Decimals_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Num;

   GString_Num_Int_64_Method : Runtime.Builtin_Method_Cache;

   function Num_Int_64
     (Number         : Long_Long_Integer;
      Base           : Long_Long_Integer := 10;
      Capitalize_Hex : Boolean := False) return Godot.GString is
      Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Number);
      Base_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Base);
      Capitalize_Hex_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Capitalize_Hex);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Num_Int_64_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "num_int64", 2111271071,
         System.Null_Address, [Number_Argument'Address, Base_Argument'Address, Capitalize_Hex_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Num_Int_64;

   GString_Num_Uint_64_Method : Runtime.Builtin_Method_Cache;

   function Num_Uint_64
     (Number         : Long_Long_Integer;
      Base           : Long_Long_Integer := 10;
      Capitalize_Hex : Boolean := False) return Godot.GString is
      Number_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Number);
      Base_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Base);
      Capitalize_Hex_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Capitalize_Hex);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Num_Uint_64_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "num_uint64",
         2111271071, System.Null_Address, [Number_Argument'Address, Base_Argument'Address,
         Capitalize_Hex_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Num_Uint_64;

   GString_Chr_Method : Runtime.Builtin_Method_Cache;

   function Chr (Code : Long_Long_Integer) return Godot.GString is
      Code_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Code);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Chr_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "chr", 897497541,
         System.Null_Address, [Code_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Chr;

   GString_Humanize_Size_Method : Runtime.Builtin_Method_Cache;

   function Humanize_Size (Size : Long_Long_Integer) return Godot.GString is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (GString_Humanize_Size_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING, "humanize_size",
         897497541, System.Null_Address, [Size_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Humanize_Size;

   GString_EQUAL_GString : Runtime.Operator_Cache;

   function "=" (Left : Godot.GString; Right : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (GString_EQUAL_GString, Thin.GDEXTENSION_VARIANT_OP_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_STRING, Thin.GDEXTENSION_VARIANT_TYPE_STRING, Left.Value.Native'Address,
         Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "=";

   GString_LESS_GString : Runtime.Operator_Cache;

   function "<" (Left : Godot.GString; Right : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (GString_LESS_GString, Thin.GDEXTENSION_VARIANT_OP_LESS, Thin.GDEXTENSION_VARIANT_TYPE_STRING,
         Thin.GDEXTENSION_VARIANT_TYPE_STRING, Left.Value.Native'Address, Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "<";

   GString_LESS_EQUAL_GString : Runtime.Operator_Cache;

   function "<=" (Left : Godot.GString; Right : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (GString_LESS_EQUAL_GString, Thin.GDEXTENSION_VARIANT_OP_LESS_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_STRING, Thin.GDEXTENSION_VARIANT_TYPE_STRING, Left.Value.Native'Address,
         Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "<=";

   GString_GREATER_GString : Runtime.Operator_Cache;

   function ">" (Left : Godot.GString; Right : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (GString_GREATER_GString, Thin.GDEXTENSION_VARIANT_OP_GREATER,
         Thin.GDEXTENSION_VARIANT_TYPE_STRING, Thin.GDEXTENSION_VARIANT_TYPE_STRING, Left.Value.Native'Address,
         Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end ">";

   GString_GREATER_EQUAL_GString : Runtime.Operator_Cache;

   function ">=" (Left : Godot.GString; Right : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (GString_GREATER_EQUAL_GString, Thin.GDEXTENSION_VARIANT_OP_GREATER_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_STRING, Thin.GDEXTENSION_VARIANT_TYPE_STRING, Left.Value.Native'Address,
         Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end ">=";

   GString_ADD_GString : Runtime.Operator_Cache;

   function "+" (Left : Godot.GString; Right : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Evaluate (GString_ADD_GString, Thin.GDEXTENSION_VARIANT_OP_ADD, Thin.GDEXTENSION_VARIANT_TYPE_STRING,
         Thin.GDEXTENSION_VARIANT_TYPE_STRING, Left.Value.Native'Address, Right.Value.Native'Address,
         Result.Value.Native'Address);
      return Result;
   end "+";

   GString_ADD_StringName : Runtime.Operator_Cache;

   function "+" (Left : Godot.GString; Right : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Evaluate (GString_ADD_StringName, Thin.GDEXTENSION_VARIANT_OP_ADD, Thin.GDEXTENSION_VARIANT_TYPE_STRING,
         Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, Left.Value.Native'Address, Right.Value.Native'Address,
         Result.Value.Native'Address);
      return Result;
   end "+";

   Vector2_Constructor_2 : Runtime.Constructor_Cache;

   function To_Vector2 (From : Godot.Vector2i) return Godot.Vector2 is
      From_Argument : aliased constant Godot.Vector2i := From;
   begin
      return Result : Godot.Vector2 do
         Runtime.Construct (Vector2_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, 2, Result'Address,
            [From_Argument'Address]);
      end return;
   end To_Vector2;

   Vector2_Angle_Method : Runtime.Builtin_Method_Cache;

   function Angle (Self : Godot.Vector2) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2_Angle_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "angle", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Angle;

   Vector2_Angle_To_Method : Runtime.Builtin_Method_Cache;

   function Angle_To (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float is
      To_Argument : aliased constant Godot.Vector2 := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2_Angle_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "angle_to", 3819070308,
         Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Angle_To;

   Vector2_Angle_To_Point_Method : Runtime.Builtin_Method_Cache;

   function Angle_To_Point (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float is
      To_Argument : aliased constant Godot.Vector2 := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2_Angle_To_Point_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "angle_to_point",
         3819070308, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Angle_To_Point;

   Vector2_Direction_To_Method : Runtime.Builtin_Method_Cache;

   function Direction_To (Self : Godot.Vector2; To : Godot.Vector2) return Godot.Vector2 is
      To_Argument : aliased constant Godot.Vector2 := To;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Direction_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "direction_to",
         2026743667, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Direction_To;

   Vector2_Distance_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_To (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float is
      To_Argument : aliased constant Godot.Vector2 := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2_Distance_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "distance_to",
         3819070308, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Distance_To;

   Vector2_Distance_Squared_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_Squared_To (Self : Godot.Vector2; To : Godot.Vector2) return Long_Float is
      To_Argument : aliased constant Godot.Vector2 := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2_Distance_Squared_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2,
         "distance_squared_to", 3819070308, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Distance_Squared_To;

   Vector2_Length_Method : Runtime.Builtin_Method_Cache;

   function Length (Self : Godot.Vector2) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2_Length_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "length", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Length;

   Vector2_Length_Squared_Method : Runtime.Builtin_Method_Cache;

   function Length_Squared (Self : Godot.Vector2) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2_Length_Squared_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "length_squared",
         466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Length_Squared;

   Vector2_Limit_Length_Method : Runtime.Builtin_Method_Cache;

   function Limit_Length (Self : Godot.Vector2; Length : Long_Float := 1.0) return Godot.Vector2 is
      Length_Argument : aliased constant Long_Float := Length;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Limit_Length_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "limit_length",
         2544004089, Self'Address, [Length_Argument'Address], Result'Address);
      return Result;
   end Limit_Length;

   Vector2_Normalized_Method : Runtime.Builtin_Method_Cache;

   function Normalized (Self : Godot.Vector2) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Normalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "normalized",
         2428350749, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Normalized;

   Vector2_Is_Normalized_Method : Runtime.Builtin_Method_Cache;

   function Is_Normalized (Self : Godot.Vector2) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector2_Is_Normalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "is_normalized",
         3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Normalized;

   Vector2_Is_Equal_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Equal_Approx (Self : Godot.Vector2; To : Godot.Vector2) return Boolean is
      To_Argument : aliased constant Godot.Vector2 := To;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector2_Is_Equal_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "is_equal_approx",
         3190634762, Self'Address, [To_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Equal_Approx;

   Vector2_Is_Zero_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Zero_Approx (Self : Godot.Vector2) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector2_Is_Zero_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "is_zero_approx",
         3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Zero_Approx;

   Vector2_Is_Finite_Method : Runtime.Builtin_Method_Cache;

   function Is_Finite (Self : Godot.Vector2) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector2_Is_Finite_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "is_finite", 3918633141,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Finite;

   Vector2_Inverse_Method : Runtime.Builtin_Method_Cache;

   function Inverse (Self : Godot.Vector2) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Inverse_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "inverse", 2428350749,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Inverse;

   Vector2_Posmod_Method : Runtime.Builtin_Method_Cache;

   function Posmod (Self : Godot.Vector2; Mod_Value : Long_Float) return Godot.Vector2 is
      Mod_Value_Argument : aliased constant Long_Float := Mod_Value;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Posmod_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "posmod", 2544004089,
         Self'Address, [Mod_Value_Argument'Address], Result'Address);
      return Result;
   end Posmod;

   Vector2_Posmodv_Method : Runtime.Builtin_Method_Cache;

   function Posmodv (Self : Godot.Vector2; Modv : Godot.Vector2) return Godot.Vector2 is
      Modv_Argument : aliased constant Godot.Vector2 := Modv;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Posmodv_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "posmodv", 2026743667,
         Self'Address, [Modv_Argument'Address], Result'Address);
      return Result;
   end Posmodv;

   Vector2_Project_Method : Runtime.Builtin_Method_Cache;

   function Project (Self : Godot.Vector2; B : Godot.Vector2) return Godot.Vector2 is
      B_Argument : aliased constant Godot.Vector2 := B;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Project_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "project", 2026743667,
         Self'Address, [B_Argument'Address], Result'Address);
      return Result;
   end Project;

   Vector2_Lerp_Method : Runtime.Builtin_Method_Cache;

   function Lerp
     (Self   : Godot.Vector2;
      To     : Godot.Vector2;
      Weight : Long_Float) return Godot.Vector2 is
      To_Argument : aliased constant Godot.Vector2 := To;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Lerp_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "lerp", 4250033116,
         Self'Address, [To_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Lerp;

   Vector2_Slerp_Method : Runtime.Builtin_Method_Cache;

   function Slerp
     (Self   : Godot.Vector2;
      To     : Godot.Vector2;
      Weight : Long_Float) return Godot.Vector2 is
      To_Argument : aliased constant Godot.Vector2 := To;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Slerp_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "slerp", 4250033116,
         Self'Address, [To_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Slerp;

   Vector2_Cubic_Interpolate_Method : Runtime.Builtin_Method_Cache;

   function Cubic_Interpolate
     (Self   : Godot.Vector2;
      B      : Godot.Vector2;
      Pre_A  : Godot.Vector2;
      Post_B : Godot.Vector2;
      Weight : Long_Float) return Godot.Vector2 is
      B_Argument : aliased constant Godot.Vector2 := B;
      Pre_A_Argument : aliased constant Godot.Vector2 := Pre_A;
      Post_B_Argument : aliased constant Godot.Vector2 := Post_B;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Cubic_Interpolate_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2,
         "cubic_interpolate", 193522989, Self'Address, [B_Argument'Address, Pre_A_Argument'Address,
         Post_B_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Cubic_Interpolate;

   Vector2_Cubic_Interpolate_In_Time_Method : Runtime.Builtin_Method_Cache;

   function Cubic_Interpolate_In_Time
     (Self     : Godot.Vector2;
      B        : Godot.Vector2;
      Pre_A    : Godot.Vector2;
      Post_B   : Godot.Vector2;
      Weight   : Long_Float;
      B_T      : Long_Float;
      Pre_A_T  : Long_Float;
      Post_B_T : Long_Float) return Godot.Vector2 is
      B_Argument : aliased constant Godot.Vector2 := B;
      Pre_A_Argument : aliased constant Godot.Vector2 := Pre_A;
      Post_B_Argument : aliased constant Godot.Vector2 := Post_B;
      Weight_Argument : aliased constant Long_Float := Weight;
      B_T_Argument : aliased constant Long_Float := B_T;
      Pre_A_T_Argument : aliased constant Long_Float := Pre_A_T;
      Post_B_T_Argument : aliased constant Long_Float := Post_B_T;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Cubic_Interpolate_In_Time_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2,
         "cubic_interpolate_in_time", 1957055074, Self'Address, [B_Argument'Address, Pre_A_Argument'Address,
         Post_B_Argument'Address, Weight_Argument'Address, B_T_Argument'Address, Pre_A_T_Argument'Address,
         Post_B_T_Argument'Address], Result'Address);
      return Result;
   end Cubic_Interpolate_In_Time;

   Vector2_Bezier_Interpolate_Method : Runtime.Builtin_Method_Cache;

   function Bezier_Interpolate
     (Self      : Godot.Vector2;
      Control_1 : Godot.Vector2;
      Control_2 : Godot.Vector2;
      End_Value : Godot.Vector2;
      T         : Long_Float) return Godot.Vector2 is
      Control_1_Argument : aliased constant Godot.Vector2 := Control_1;
      Control_2_Argument : aliased constant Godot.Vector2 := Control_2;
      End_Value_Argument : aliased constant Godot.Vector2 := End_Value;
      T_Argument : aliased constant Long_Float := T;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Bezier_Interpolate_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2,
         "bezier_interpolate", 193522989, Self'Address, [Control_1_Argument'Address, Control_2_Argument'Address,
         End_Value_Argument'Address, T_Argument'Address], Result'Address);
      return Result;
   end Bezier_Interpolate;

   Vector2_Bezier_Derivative_Method : Runtime.Builtin_Method_Cache;

   function Bezier_Derivative
     (Self      : Godot.Vector2;
      Control_1 : Godot.Vector2;
      Control_2 : Godot.Vector2;
      End_Value : Godot.Vector2;
      T         : Long_Float) return Godot.Vector2 is
      Control_1_Argument : aliased constant Godot.Vector2 := Control_1;
      Control_2_Argument : aliased constant Godot.Vector2 := Control_2;
      End_Value_Argument : aliased constant Godot.Vector2 := End_Value;
      T_Argument : aliased constant Long_Float := T;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Bezier_Derivative_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2,
         "bezier_derivative", 193522989, Self'Address, [Control_1_Argument'Address, Control_2_Argument'Address,
         End_Value_Argument'Address, T_Argument'Address], Result'Address);
      return Result;
   end Bezier_Derivative;

   Vector2_Max_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Max_Axis_Index (Self : Godot.Vector2) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector2_Max_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "max_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Max_Axis_Index;

   Vector2_Min_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Min_Axis_Index (Self : Godot.Vector2) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector2_Min_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "min_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Min_Axis_Index;

   Vector2_Move_Toward_Method : Runtime.Builtin_Method_Cache;

   function Move_Toward
     (Self        : Godot.Vector2;
      To          : Godot.Vector2;
      Delta_Value : Long_Float) return Godot.Vector2 is
      To_Argument : aliased constant Godot.Vector2 := To;
      Delta_Value_Argument : aliased constant Long_Float := Delta_Value;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Move_Toward_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "move_toward",
         4250033116, Self'Address, [To_Argument'Address, Delta_Value_Argument'Address], Result'Address);
      return Result;
   end Move_Toward;

   Vector2_Rotated_Method : Runtime.Builtin_Method_Cache;

   function Rotated (Self : Godot.Vector2; Angle : Long_Float) return Godot.Vector2 is
      Angle_Argument : aliased constant Long_Float := Angle;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Rotated_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "rotated", 2544004089,
         Self'Address, [Angle_Argument'Address], Result'Address);
      return Result;
   end Rotated;

   Vector2_Orthogonal_Method : Runtime.Builtin_Method_Cache;

   function Orthogonal (Self : Godot.Vector2) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Orthogonal_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "orthogonal",
         2428350749, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Orthogonal;

   Vector2_Floor_Method : Runtime.Builtin_Method_Cache;

   function Floor (Self : Godot.Vector2) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Floor_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "floor", 2428350749,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Floor;

   Vector2_Ceil_Method : Runtime.Builtin_Method_Cache;

   function Ceil (Self : Godot.Vector2) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Ceil_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "ceil", 2428350749,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Ceil;

   Vector2_Round_Method : Runtime.Builtin_Method_Cache;

   function Round (Self : Godot.Vector2) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Round_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "round", 2428350749,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Round;

   Vector2_Aspect_Method : Runtime.Builtin_Method_Cache;

   function Aspect (Self : Godot.Vector2) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2_Aspect_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "aspect", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Aspect;

   Vector2_Dot_Method : Runtime.Builtin_Method_Cache;

   function Dot (Self : Godot.Vector2; With_Value : Godot.Vector2) return Long_Float is
      With_Value_Argument : aliased constant Godot.Vector2 := With_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2_Dot_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "dot", 3819070308,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Dot;

   Vector2_Slide_Method : Runtime.Builtin_Method_Cache;

   function Slide (Self : Godot.Vector2; N : Godot.Vector2) return Godot.Vector2 is
      N_Argument : aliased constant Godot.Vector2 := N;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Slide_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "slide", 2026743667,
         Self'Address, [N_Argument'Address], Result'Address);
      return Result;
   end Slide;

   Vector2_Bounce_Method : Runtime.Builtin_Method_Cache;

   function Bounce (Self : Godot.Vector2; N : Godot.Vector2) return Godot.Vector2 is
      N_Argument : aliased constant Godot.Vector2 := N;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Bounce_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "bounce", 2026743667,
         Self'Address, [N_Argument'Address], Result'Address);
      return Result;
   end Bounce;

   Vector2_Reflect_Method : Runtime.Builtin_Method_Cache;

   function Reflect (Self : Godot.Vector2; Line : Godot.Vector2) return Godot.Vector2 is
      Line_Argument : aliased constant Godot.Vector2 := Line;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Reflect_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "reflect", 2026743667,
         Self'Address, [Line_Argument'Address], Result'Address);
      return Result;
   end Reflect;

   Vector2_Cross_Method : Runtime.Builtin_Method_Cache;

   function Cross (Self : Godot.Vector2; With_Value : Godot.Vector2) return Long_Float is
      With_Value_Argument : aliased constant Godot.Vector2 := With_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2_Cross_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "cross", 3819070308,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Cross;

   Vector2_Abs_Value_Method : Runtime.Builtin_Method_Cache;

   function Abs_Value (Self : Godot.Vector2) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Abs_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "abs", 2428350749,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Abs_Value;

   Vector2_Sign_Method : Runtime.Builtin_Method_Cache;

   function Sign (Self : Godot.Vector2) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Sign_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "sign", 2428350749,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Sign;

   Vector2_Clamp_Method : Runtime.Builtin_Method_Cache;

   function Clamp
     (Self : Godot.Vector2;
      Min  : Godot.Vector2;
      Max  : Godot.Vector2) return Godot.Vector2 is
      Min_Argument : aliased constant Godot.Vector2 := Min;
      Max_Argument : aliased constant Godot.Vector2 := Max;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Clamp_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "clamp", 318031021,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clamp;

   Vector2_Clampf_Method : Runtime.Builtin_Method_Cache;

   function Clampf
     (Self : Godot.Vector2;
      Min  : Long_Float;
      Max  : Long_Float) return Godot.Vector2 is
      Min_Argument : aliased constant Long_Float := Min;
      Max_Argument : aliased constant Long_Float := Max;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Clampf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "clampf", 3464402636,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clampf;

   Vector2_Snapped_Method : Runtime.Builtin_Method_Cache;

   function Snapped (Self : Godot.Vector2; Step : Godot.Vector2) return Godot.Vector2 is
      Step_Argument : aliased constant Godot.Vector2 := Step;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Snapped_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "snapped", 2026743667,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snapped;

   Vector2_Snappedf_Method : Runtime.Builtin_Method_Cache;

   function Snappedf (Self : Godot.Vector2; Step : Long_Float) return Godot.Vector2 is
      Step_Argument : aliased constant Long_Float := Step;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Snappedf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "snappedf", 2544004089,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snappedf;

   Vector2_Min_Method : Runtime.Builtin_Method_Cache;

   function Min (Self : Godot.Vector2; With_Value : Godot.Vector2) return Godot.Vector2 is
      With_Value_Argument : aliased constant Godot.Vector2 := With_Value;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Min_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "min", 2026743667,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Min;

   Vector2_Minf_Method : Runtime.Builtin_Method_Cache;

   function Minf (Self : Godot.Vector2; With_Value : Long_Float) return Godot.Vector2 is
      With_Value_Argument : aliased constant Long_Float := With_Value;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Minf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "minf", 2544004089,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Minf;

   Vector2_Max_Method : Runtime.Builtin_Method_Cache;

   function Max (Self : Godot.Vector2; With_Value : Godot.Vector2) return Godot.Vector2 is
      With_Value_Argument : aliased constant Godot.Vector2 := With_Value;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Max_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "max", 2026743667,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Max;

   Vector2_Maxf_Method : Runtime.Builtin_Method_Cache;

   function Maxf (Self : Godot.Vector2; With_Value : Long_Float) return Godot.Vector2 is
      With_Value_Argument : aliased constant Long_Float := With_Value;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_Maxf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "maxf", 2544004089,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Maxf;

   Vector2_From_Angle_Method : Runtime.Builtin_Method_Cache;

   function From_Angle (Angle : Long_Float) return Godot.Vector2 is
      Angle_Argument : aliased constant Long_Float := Angle;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector2_From_Angle_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, "from_angle", 889263119,
         System.Null_Address, [Angle_Argument'Address], Result'Address);
      return Result;
   end From_Angle;

   Vector2_NEGATE_Unary : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector2) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2_NEGATE_Unary, Thin.GDEXTENSION_VARIANT_OP_NEGATE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "-";

   Vector2_POSITIVE_Unary : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector2) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2_POSITIVE_Unary, Thin.GDEXTENSION_VARIANT_OP_POSITIVE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "+";

   Vector2_MULTIPLY_int : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector2; Right : Long_Long_Integer) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2_MULTIPLY_int, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector2_DIVIDE_int : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector2; Right : Long_Long_Integer) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2_DIVIDE_int, Thin.GDEXTENSION_VARIANT_OP_DIVIDE, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2,
         Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector2_MULTIPLY_float : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector2; Right : Long_Float) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2_MULTIPLY_float, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector2_DIVIDE_float : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector2; Right : Long_Float) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2_DIVIDE_float, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector2_LESS_Vector2 : Runtime.Operator_Cache;

   function "<" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Godot.Vector2 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector2_LESS_Vector2, Thin.GDEXTENSION_VARIANT_OP_LESS, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<";

   Vector2_LESS_EQUAL_Vector2 : Runtime.Operator_Cache;

   function "<=" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Godot.Vector2 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector2_LESS_EQUAL_Vector2, Thin.GDEXTENSION_VARIANT_OP_LESS_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<=";

   Vector2_GREATER_Vector2 : Runtime.Operator_Cache;

   function ">" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Godot.Vector2 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector2_GREATER_Vector2, Thin.GDEXTENSION_VARIANT_OP_GREATER,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">";

   Vector2_GREATER_EQUAL_Vector2 : Runtime.Operator_Cache;

   function ">=" (Left : Godot.Vector2; Right : Godot.Vector2) return Boolean is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Godot.Vector2 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector2_GREATER_EQUAL_Vector2, Thin.GDEXTENSION_VARIANT_OP_GREATER_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">=";

   Vector2_ADD_Vector2 : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Godot.Vector2 := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2_ADD_Vector2, Thin.GDEXTENSION_VARIANT_OP_ADD, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "+";

   Vector2_SUBTRACT_Vector2 : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Godot.Vector2 := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2_SUBTRACT_Vector2, Thin.GDEXTENSION_VARIANT_OP_SUBTRACT,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "-";

   Vector2_MULTIPLY_Vector2 : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Godot.Vector2 := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2_MULTIPLY_Vector2, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector2_DIVIDE_Vector2 : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector2; Right : Godot.Vector2) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Godot.Vector2 := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2_DIVIDE_Vector2, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector2_MULTIPLY_Transform2D : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector2; Right : Godot.Transform2D) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2 := Left;
      Right_Argument : aliased constant Godot.Transform2D := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2_MULTIPLY_Transform2D, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector2i_Constructor_2 : Runtime.Constructor_Cache;

   function To_Vector2i (From : Godot.Vector2) return Godot.Vector2i is
      From_Argument : aliased constant Godot.Vector2 := From;
   begin
      return Result : Godot.Vector2i do
         Runtime.Construct (Vector2i_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, 2, Result'Address,
            [From_Argument'Address]);
      end return;
   end To_Vector2i;

   Vector2i_Aspect_Method : Runtime.Builtin_Method_Cache;

   function Aspect (Self : Godot.Vector2i) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2i_Aspect_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "aspect", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Aspect;

   Vector2i_Max_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Max_Axis_Index (Self : Godot.Vector2i) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector2i_Max_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "max_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Max_Axis_Index;

   Vector2i_Min_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Min_Axis_Index (Self : Godot.Vector2i) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector2i_Min_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "min_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Min_Axis_Index;

   Vector2i_Distance_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_To (Self : Godot.Vector2i; To : Godot.Vector2i) return Long_Float is
      To_Argument : aliased constant Godot.Vector2i := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2i_Distance_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "distance_to",
         707501214, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Distance_To;

   Vector2i_Distance_Squared_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_Squared_To (Self : Godot.Vector2i; To : Godot.Vector2i) return Long_Long_Integer is
      To_Argument : aliased constant Godot.Vector2i := To;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector2i_Distance_Squared_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I,
         "distance_squared_to", 1130029528, Self'Address, [To_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Distance_Squared_To;

   Vector2i_Length_Method : Runtime.Builtin_Method_Cache;

   function Length (Self : Godot.Vector2i) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector2i_Length_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "length", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Length;

   Vector2i_Length_Squared_Method : Runtime.Builtin_Method_Cache;

   function Length_Squared (Self : Godot.Vector2i) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector2i_Length_Squared_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "length_squared",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Length_Squared;

   Vector2i_Sign_Method : Runtime.Builtin_Method_Cache;

   function Sign (Self : Godot.Vector2i) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call_Builtin (Vector2i_Sign_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "sign", 3444277866,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Sign;

   Vector2i_Abs_Value_Method : Runtime.Builtin_Method_Cache;

   function Abs_Value (Self : Godot.Vector2i) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call_Builtin (Vector2i_Abs_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "abs", 3444277866,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Abs_Value;

   Vector2i_Clamp_Method : Runtime.Builtin_Method_Cache;

   function Clamp
     (Self : Godot.Vector2i;
      Min  : Godot.Vector2i;
      Max  : Godot.Vector2i) return Godot.Vector2i is
      Min_Argument : aliased constant Godot.Vector2i := Min;
      Max_Argument : aliased constant Godot.Vector2i := Max;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call_Builtin (Vector2i_Clamp_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "clamp", 186568249,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clamp;

   Vector2i_Clampi_Method : Runtime.Builtin_Method_Cache;

   function Clampi
     (Self : Godot.Vector2i;
      Min  : Long_Long_Integer;
      Max  : Long_Long_Integer) return Godot.Vector2i is
      Min_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Min);
      Max_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call_Builtin (Vector2i_Clampi_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "clampi", 3686769569,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clampi;

   Vector2i_Snapped_Method : Runtime.Builtin_Method_Cache;

   function Snapped (Self : Godot.Vector2i; Step : Godot.Vector2i) return Godot.Vector2i is
      Step_Argument : aliased constant Godot.Vector2i := Step;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call_Builtin (Vector2i_Snapped_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "snapped", 1735278196,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snapped;

   Vector2i_Snappedi_Method : Runtime.Builtin_Method_Cache;

   function Snappedi (Self : Godot.Vector2i; Step : Long_Long_Integer) return Godot.Vector2i is
      Step_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Step);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call_Builtin (Vector2i_Snappedi_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "snappedi", 2161988953,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snappedi;

   Vector2i_Min_Method : Runtime.Builtin_Method_Cache;

   function Min (Self : Godot.Vector2i; With_Value : Godot.Vector2i) return Godot.Vector2i is
      With_Value_Argument : aliased constant Godot.Vector2i := With_Value;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call_Builtin (Vector2i_Min_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "min", 1735278196,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Min;

   Vector2i_Mini_Method : Runtime.Builtin_Method_Cache;

   function Mini (Self : Godot.Vector2i; With_Value : Long_Long_Integer) return Godot.Vector2i is
      With_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (With_Value);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call_Builtin (Vector2i_Mini_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "mini", 2161988953,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Mini;

   Vector2i_Max_Method : Runtime.Builtin_Method_Cache;

   function Max (Self : Godot.Vector2i; With_Value : Godot.Vector2i) return Godot.Vector2i is
      With_Value_Argument : aliased constant Godot.Vector2i := With_Value;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call_Builtin (Vector2i_Max_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "max", 1735278196,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Max;

   Vector2i_Maxi_Method : Runtime.Builtin_Method_Cache;

   function Maxi (Self : Godot.Vector2i; With_Value : Long_Long_Integer) return Godot.Vector2i is
      With_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (With_Value);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call_Builtin (Vector2i_Maxi_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, "maxi", 2161988953,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Maxi;

   Vector2i_NEGATE_Unary : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector2i) return Godot.Vector2i is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Evaluate (Vector2i_NEGATE_Unary, Thin.GDEXTENSION_VARIANT_OP_NEGATE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "-";

   Vector2i_POSITIVE_Unary : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector2i) return Godot.Vector2i is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Evaluate (Vector2i_POSITIVE_Unary, Thin.GDEXTENSION_VARIANT_OP_POSITIVE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "+";

   Vector2i_MULTIPLY_int : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector2i; Right : Long_Long_Integer) return Godot.Vector2i is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Evaluate (Vector2i_MULTIPLY_int, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector2i_DIVIDE_int : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector2i; Right : Long_Long_Integer) return Godot.Vector2i is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Evaluate (Vector2i_DIVIDE_int, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector2i_MODULE_int : Runtime.Operator_Cache;

   function "rem" (Left : Godot.Vector2i; Right : Long_Long_Integer) return Godot.Vector2i is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Evaluate (Vector2i_MODULE_int, Thin.GDEXTENSION_VARIANT_OP_MODULE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "rem";

   Vector2i_MULTIPLY_float : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector2i; Right : Long_Float) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2i_MULTIPLY_float, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector2i_DIVIDE_float : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector2i; Right : Long_Float) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Vector2i_DIVIDE_float, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector2i_LESS_Vector2i : Runtime.Operator_Cache;

   function "<" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Godot.Vector2i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector2i_LESS_Vector2i, Thin.GDEXTENSION_VARIANT_OP_LESS,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<";

   Vector2i_LESS_EQUAL_Vector2i : Runtime.Operator_Cache;

   function "<=" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Godot.Vector2i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector2i_LESS_EQUAL_Vector2i, Thin.GDEXTENSION_VARIANT_OP_LESS_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<=";

   Vector2i_GREATER_Vector2i : Runtime.Operator_Cache;

   function ">" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Godot.Vector2i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector2i_GREATER_Vector2i, Thin.GDEXTENSION_VARIANT_OP_GREATER,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">";

   Vector2i_GREATER_EQUAL_Vector2i : Runtime.Operator_Cache;

   function ">=" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Boolean is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Godot.Vector2i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector2i_GREATER_EQUAL_Vector2i, Thin.GDEXTENSION_VARIANT_OP_GREATER_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">=";

   Vector2i_ADD_Vector2i : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Godot.Vector2i := Right;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Evaluate (Vector2i_ADD_Vector2i, Thin.GDEXTENSION_VARIANT_OP_ADD,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "+";

   Vector2i_SUBTRACT_Vector2i : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Godot.Vector2i := Right;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Evaluate (Vector2i_SUBTRACT_Vector2i, Thin.GDEXTENSION_VARIANT_OP_SUBTRACT,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "-";

   Vector2i_MULTIPLY_Vector2i : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Godot.Vector2i := Right;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Evaluate (Vector2i_MULTIPLY_Vector2i, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector2i_DIVIDE_Vector2i : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Godot.Vector2i := Right;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Evaluate (Vector2i_DIVIDE_Vector2i, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector2i_MODULE_Vector2i : Runtime.Operator_Cache;

   function "rem" (Left : Godot.Vector2i; Right : Godot.Vector2i) return Godot.Vector2i is
      Left_Argument : aliased constant Godot.Vector2i := Left;
      Right_Argument : aliased constant Godot.Vector2i := Right;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Evaluate (Vector2i_MODULE_Vector2i, Thin.GDEXTENSION_VARIANT_OP_MODULE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "rem";

   Rect2_Constructor_2 : Runtime.Constructor_Cache;

   function To_Rect2 (From : Godot.Rect2i) return Godot.Rect2 is
      From_Argument : aliased constant Godot.Rect2i := From;
   begin
      return Result : Godot.Rect2 do
         Runtime.Construct (Rect2_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_RECT2, 2, Result'Address,
            [From_Argument'Address]);
      end return;
   end To_Rect2;

   Rect2_Constructor_4 : Runtime.Constructor_Cache;

   function To_Rect2
     (X      : Long_Float;
      Y      : Long_Float;
      Width  : Long_Float;
      Height : Long_Float) return Godot.Rect2 is
      X_Argument : aliased constant Long_Float := X;
      Y_Argument : aliased constant Long_Float := Y;
      Width_Argument : aliased constant Long_Float := Width;
      Height_Argument : aliased constant Long_Float := Height;
   begin
      return Result : Godot.Rect2 do
         Runtime.Construct (Rect2_Constructor_4, Thin.GDEXTENSION_VARIANT_TYPE_RECT2, 4, Result'Address,
            [X_Argument'Address, Y_Argument'Address, Width_Argument'Address, Height_Argument'Address]);
      end return;
   end To_Rect2;

   Rect2_Get_Center_Method : Runtime.Builtin_Method_Cache;

   function Get_Center (Self : Godot.Rect2) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Rect2_Get_Center_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2, "get_center", 2428350749,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Center;

   Rect2_Get_Area_Method : Runtime.Builtin_Method_Cache;

   function Get_Area (Self : Godot.Rect2) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Rect2_Get_Area_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2, "get_area", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Area;

   Rect2_Has_Area_Method : Runtime.Builtin_Method_Cache;

   function Has_Area (Self : Godot.Rect2) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Rect2_Has_Area_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2, "has_area", 3918633141,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Area;

   Rect2_Has_Point_Method : Runtime.Builtin_Method_Cache;

   function Has_Point (Self : Godot.Rect2; Point : Godot.Vector2) return Boolean is
      Point_Argument : aliased constant Godot.Vector2 := Point;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Rect2_Has_Point_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2, "has_point", 3190634762,
         Self'Address, [Point_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Point;

   Rect2_Is_Equal_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Equal_Approx (Self : Godot.Rect2; Rect : Godot.Rect2) return Boolean is
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Rect2_Is_Equal_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2, "is_equal_approx",
         1908192260, Self'Address, [Rect_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Equal_Approx;

   Rect2_Is_Finite_Method : Runtime.Builtin_Method_Cache;

   function Is_Finite (Self : Godot.Rect2) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Rect2_Is_Finite_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2, "is_finite", 3918633141,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Finite;

   Rect2_Intersects_Method : Runtime.Builtin_Method_Cache;

   function Intersects
     (Self            : Godot.Rect2;
      B               : Godot.Rect2;
      Include_Borders : Boolean := False) return Boolean is
      B_Argument : aliased constant Godot.Rect2 := B;
      Include_Borders_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Include_Borders);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Rect2_Intersects_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2, "intersects", 819294880,
         Self'Address, [B_Argument'Address, Include_Borders_Argument'Address], Result'Address);
      return Result /= 0;
   end Intersects;

   Rect2_Encloses_Method : Runtime.Builtin_Method_Cache;

   function Encloses (Self : Godot.Rect2; B : Godot.Rect2) return Boolean is
      B_Argument : aliased constant Godot.Rect2 := B;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Rect2_Encloses_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2, "encloses", 1908192260,
         Self'Address, [B_Argument'Address], Result'Address);
      return Result /= 0;
   end Encloses;

   Rect2_Intersection_Method : Runtime.Builtin_Method_Cache;

   function Intersection (Self : Godot.Rect2; B : Godot.Rect2) return Godot.Rect2 is
      B_Argument : aliased constant Godot.Rect2 := B;
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call_Builtin (Rect2_Intersection_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2, "intersection",
         2282977743, Self'Address, [B_Argument'Address], Result'Address);
      return Result;
   end Intersection;

   Rect2_Merge_Method : Runtime.Builtin_Method_Cache;

   function Merge (Self : Godot.Rect2; B : Godot.Rect2) return Godot.Rect2 is
      B_Argument : aliased constant Godot.Rect2 := B;
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call_Builtin (Rect2_Merge_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2, "merge", 2282977743,
         Self'Address, [B_Argument'Address], Result'Address);
      return Result;
   end Merge;

   Rect2_Expand_Method : Runtime.Builtin_Method_Cache;

   function Expand (Self : Godot.Rect2; To : Godot.Vector2) return Godot.Rect2 is
      To_Argument : aliased constant Godot.Vector2 := To;
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call_Builtin (Rect2_Expand_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2, "expand", 293272265,
         Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Expand;

   Rect2_Get_Support_Method : Runtime.Builtin_Method_Cache;

   function Get_Support (Self : Godot.Rect2; Direction : Godot.Vector2) return Godot.Vector2 is
      Direction_Argument : aliased constant Godot.Vector2 := Direction;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Rect2_Get_Support_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2, "get_support", 2026743667,
         Self'Address, [Direction_Argument'Address], Result'Address);
      return Result;
   end Get_Support;

   Rect2_Grow_Method : Runtime.Builtin_Method_Cache;

   function Grow (Self : Godot.Rect2; Amount : Long_Float) return Godot.Rect2 is
      Amount_Argument : aliased constant Long_Float := Amount;
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call_Builtin (Rect2_Grow_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2, "grow", 39664498, Self'Address,
         [Amount_Argument'Address], Result'Address);
      return Result;
   end Grow;

   Rect2_Grow_Side_Method : Runtime.Builtin_Method_Cache;

   function Grow_Side
     (Self   : Godot.Rect2;
      Side   : Long_Long_Integer;
      Amount : Long_Float) return Godot.Rect2 is
      Side_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Side);
      Amount_Argument : aliased constant Long_Float := Amount;
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call_Builtin (Rect2_Grow_Side_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2, "grow_side", 4177736158,
         Self'Address, [Side_Argument'Address, Amount_Argument'Address], Result'Address);
      return Result;
   end Grow_Side;

   Rect2_Grow_Individual_Method : Runtime.Builtin_Method_Cache;

   function Grow_Individual
     (Self   : Godot.Rect2;
      Left   : Long_Float;
      Top    : Long_Float;
      Right  : Long_Float;
      Bottom : Long_Float) return Godot.Rect2 is
      Left_Argument : aliased constant Long_Float := Left;
      Top_Argument : aliased constant Long_Float := Top;
      Right_Argument : aliased constant Long_Float := Right;
      Bottom_Argument : aliased constant Long_Float := Bottom;
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call_Builtin (Rect2_Grow_Individual_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2, "grow_individual",
         3203390369, Self'Address, [Left_Argument'Address, Top_Argument'Address, Right_Argument'Address,
         Bottom_Argument'Address], Result'Address);
      return Result;
   end Grow_Individual;

   Rect2_Abs_Value_Method : Runtime.Builtin_Method_Cache;

   function Abs_Value (Self : Godot.Rect2) return Godot.Rect2 is
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call_Builtin (Rect2_Abs_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2, "abs", 3107653634,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Abs_Value;

   Rect2_MULTIPLY_Transform2D : Runtime.Operator_Cache;

   function "*" (Left : Godot.Rect2; Right : Godot.Transform2D) return Godot.Rect2 is
      Left_Argument : aliased constant Godot.Rect2 := Left;
      Right_Argument : aliased constant Godot.Transform2D := Right;
      Result : aliased Godot.Rect2;
   begin
      Runtime.Evaluate (Rect2_MULTIPLY_Transform2D, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_RECT2, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Rect2i_Constructor_2 : Runtime.Constructor_Cache;

   function To_Rect2i (From : Godot.Rect2) return Godot.Rect2i is
      From_Argument : aliased constant Godot.Rect2 := From;
   begin
      return Result : Godot.Rect2i do
         Runtime.Construct (Rect2i_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_RECT2I, 2, Result'Address,
            [From_Argument'Address]);
      end return;
   end To_Rect2i;

   Rect2i_Constructor_4 : Runtime.Constructor_Cache;

   function To_Rect2i
     (X      : Long_Long_Integer;
      Y      : Long_Long_Integer;
      Width  : Long_Long_Integer;
      Height : Long_Long_Integer) return Godot.Rect2i is
      X_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (X);
      Y_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Y);
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
   begin
      return Result : Godot.Rect2i do
         Runtime.Construct (Rect2i_Constructor_4, Thin.GDEXTENSION_VARIANT_TYPE_RECT2I, 4, Result'Address,
            [X_Argument'Address, Y_Argument'Address, Width_Argument'Address, Height_Argument'Address]);
      end return;
   end To_Rect2i;

   Rect2i_Get_Center_Method : Runtime.Builtin_Method_Cache;

   function Get_Center (Self : Godot.Rect2i) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call_Builtin (Rect2i_Get_Center_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2I, "get_center", 3444277866,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Center;

   Rect2i_Get_Area_Method : Runtime.Builtin_Method_Cache;

   function Get_Area (Self : Godot.Rect2i) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Rect2i_Get_Area_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2I, "get_area", 3173160232,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Area;

   Rect2i_Has_Area_Method : Runtime.Builtin_Method_Cache;

   function Has_Area (Self : Godot.Rect2i) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Rect2i_Has_Area_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2I, "has_area", 3918633141,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Area;

   Rect2i_Has_Point_Method : Runtime.Builtin_Method_Cache;

   function Has_Point (Self : Godot.Rect2i; Point : Godot.Vector2i) return Boolean is
      Point_Argument : aliased constant Godot.Vector2i := Point;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Rect2i_Has_Point_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2I, "has_point", 328189994,
         Self'Address, [Point_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Point;

   Rect2i_Intersects_Method : Runtime.Builtin_Method_Cache;

   function Intersects (Self : Godot.Rect2i; B : Godot.Rect2i) return Boolean is
      B_Argument : aliased constant Godot.Rect2i := B;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Rect2i_Intersects_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2I, "intersects", 3434691493,
         Self'Address, [B_Argument'Address], Result'Address);
      return Result /= 0;
   end Intersects;

   Rect2i_Encloses_Method : Runtime.Builtin_Method_Cache;

   function Encloses (Self : Godot.Rect2i; B : Godot.Rect2i) return Boolean is
      B_Argument : aliased constant Godot.Rect2i := B;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Rect2i_Encloses_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2I, "encloses", 3434691493,
         Self'Address, [B_Argument'Address], Result'Address);
      return Result /= 0;
   end Encloses;

   Rect2i_Intersection_Method : Runtime.Builtin_Method_Cache;

   function Intersection (Self : Godot.Rect2i; B : Godot.Rect2i) return Godot.Rect2i is
      B_Argument : aliased constant Godot.Rect2i := B;
      Result : aliased Godot.Rect2i;
   begin
      Runtime.Call_Builtin (Rect2i_Intersection_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2I, "intersection",
         717431873, Self'Address, [B_Argument'Address], Result'Address);
      return Result;
   end Intersection;

   Rect2i_Merge_Method : Runtime.Builtin_Method_Cache;

   function Merge (Self : Godot.Rect2i; B : Godot.Rect2i) return Godot.Rect2i is
      B_Argument : aliased constant Godot.Rect2i := B;
      Result : aliased Godot.Rect2i;
   begin
      Runtime.Call_Builtin (Rect2i_Merge_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2I, "merge", 717431873,
         Self'Address, [B_Argument'Address], Result'Address);
      return Result;
   end Merge;

   Rect2i_Expand_Method : Runtime.Builtin_Method_Cache;

   function Expand (Self : Godot.Rect2i; To : Godot.Vector2i) return Godot.Rect2i is
      To_Argument : aliased constant Godot.Vector2i := To;
      Result : aliased Godot.Rect2i;
   begin
      Runtime.Call_Builtin (Rect2i_Expand_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2I, "expand", 1355196872,
         Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Expand;

   Rect2i_Grow_Method : Runtime.Builtin_Method_Cache;

   function Grow (Self : Godot.Rect2i; Amount : Long_Long_Integer) return Godot.Rect2i is
      Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Amount);
      Result : aliased Godot.Rect2i;
   begin
      Runtime.Call_Builtin (Rect2i_Grow_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2I, "grow", 1578070074,
         Self'Address, [Amount_Argument'Address], Result'Address);
      return Result;
   end Grow;

   Rect2i_Grow_Side_Method : Runtime.Builtin_Method_Cache;

   function Grow_Side
     (Self   : Godot.Rect2i;
      Side   : Long_Long_Integer;
      Amount : Long_Long_Integer) return Godot.Rect2i is
      Side_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Side);
      Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Amount);
      Result : aliased Godot.Rect2i;
   begin
      Runtime.Call_Builtin (Rect2i_Grow_Side_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2I, "grow_side", 3191154199,
         Self'Address, [Side_Argument'Address, Amount_Argument'Address], Result'Address);
      return Result;
   end Grow_Side;

   Rect2i_Grow_Individual_Method : Runtime.Builtin_Method_Cache;

   function Grow_Individual
     (Self   : Godot.Rect2i;
      Left   : Long_Long_Integer;
      Top    : Long_Long_Integer;
      Right  : Long_Long_Integer;
      Bottom : Long_Long_Integer) return Godot.Rect2i is
      Left_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Left);
      Top_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Top);
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Bottom_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bottom);
      Result : aliased Godot.Rect2i;
   begin
      Runtime.Call_Builtin (Rect2i_Grow_Individual_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2I, "grow_individual",
         1893743416, Self'Address, [Left_Argument'Address, Top_Argument'Address, Right_Argument'Address,
         Bottom_Argument'Address], Result'Address);
      return Result;
   end Grow_Individual;

   Rect2i_Abs_Value_Method : Runtime.Builtin_Method_Cache;

   function Abs_Value (Self : Godot.Rect2i) return Godot.Rect2i is
      Result : aliased Godot.Rect2i;
   begin
      Runtime.Call_Builtin (Rect2i_Abs_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_RECT2I, "abs", 1469025700,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Abs_Value;

   Vector3_Constructor_2 : Runtime.Constructor_Cache;

   function To_Vector3 (From : Godot.Vector3i) return Godot.Vector3 is
      From_Argument : aliased constant Godot.Vector3i := From;
   begin
      return Result : Godot.Vector3 do
         Runtime.Construct (Vector3_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, 2, Result'Address,
            [From_Argument'Address]);
      end return;
   end To_Vector3;

   Vector3_Min_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Min_Axis_Index (Self : Godot.Vector3) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector3_Min_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "min_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Min_Axis_Index;

   Vector3_Max_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Max_Axis_Index (Self : Godot.Vector3) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector3_Max_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "max_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Max_Axis_Index;

   Vector3_Angle_To_Method : Runtime.Builtin_Method_Cache;

   function Angle_To (Self : Godot.Vector3; To : Godot.Vector3) return Long_Float is
      To_Argument : aliased constant Godot.Vector3 := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector3_Angle_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "angle_to", 1047977935,
         Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Angle_To;

   Vector3_Signed_Angle_To_Method : Runtime.Builtin_Method_Cache;

   function Signed_Angle_To
     (Self : Godot.Vector3;
      To   : Godot.Vector3;
      Axis : Godot.Vector3) return Long_Float is
      To_Argument : aliased constant Godot.Vector3 := To;
      Axis_Argument : aliased constant Godot.Vector3 := Axis;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector3_Signed_Angle_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "signed_angle_to",
         2781412522, Self'Address, [To_Argument'Address, Axis_Argument'Address], Result'Address);
      return Result;
   end Signed_Angle_To;

   Vector3_Direction_To_Method : Runtime.Builtin_Method_Cache;

   function Direction_To (Self : Godot.Vector3; To : Godot.Vector3) return Godot.Vector3 is
      To_Argument : aliased constant Godot.Vector3 := To;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Direction_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "direction_to",
         2923479887, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Direction_To;

   Vector3_Distance_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_To (Self : Godot.Vector3; To : Godot.Vector3) return Long_Float is
      To_Argument : aliased constant Godot.Vector3 := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector3_Distance_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "distance_to",
         1047977935, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Distance_To;

   Vector3_Distance_Squared_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_Squared_To (Self : Godot.Vector3; To : Godot.Vector3) return Long_Float is
      To_Argument : aliased constant Godot.Vector3 := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector3_Distance_Squared_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3,
         "distance_squared_to", 1047977935, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Distance_Squared_To;

   Vector3_Length_Method : Runtime.Builtin_Method_Cache;

   function Length (Self : Godot.Vector3) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector3_Length_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "length", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Length;

   Vector3_Length_Squared_Method : Runtime.Builtin_Method_Cache;

   function Length_Squared (Self : Godot.Vector3) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector3_Length_Squared_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "length_squared",
         466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Length_Squared;

   Vector3_Limit_Length_Method : Runtime.Builtin_Method_Cache;

   function Limit_Length (Self : Godot.Vector3; Length : Long_Float := 1.0) return Godot.Vector3 is
      Length_Argument : aliased constant Long_Float := Length;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Limit_Length_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "limit_length",
         514930144, Self'Address, [Length_Argument'Address], Result'Address);
      return Result;
   end Limit_Length;

   Vector3_Normalized_Method : Runtime.Builtin_Method_Cache;

   function Normalized (Self : Godot.Vector3) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Normalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "normalized",
         1776574132, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Normalized;

   Vector3_Is_Normalized_Method : Runtime.Builtin_Method_Cache;

   function Is_Normalized (Self : Godot.Vector3) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector3_Is_Normalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "is_normalized",
         3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Normalized;

   Vector3_Is_Equal_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Equal_Approx (Self : Godot.Vector3; To : Godot.Vector3) return Boolean is
      To_Argument : aliased constant Godot.Vector3 := To;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector3_Is_Equal_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "is_equal_approx",
         1749054343, Self'Address, [To_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Equal_Approx;

   Vector3_Is_Zero_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Zero_Approx (Self : Godot.Vector3) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector3_Is_Zero_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "is_zero_approx",
         3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Zero_Approx;

   Vector3_Is_Finite_Method : Runtime.Builtin_Method_Cache;

   function Is_Finite (Self : Godot.Vector3) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector3_Is_Finite_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "is_finite", 3918633141,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Finite;

   Vector3_Inverse_Method : Runtime.Builtin_Method_Cache;

   function Inverse (Self : Godot.Vector3) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Inverse_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "inverse", 1776574132,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Inverse;

   Vector3_Clamp_Method : Runtime.Builtin_Method_Cache;

   function Clamp
     (Self : Godot.Vector3;
      Min  : Godot.Vector3;
      Max  : Godot.Vector3) return Godot.Vector3 is
      Min_Argument : aliased constant Godot.Vector3 := Min;
      Max_Argument : aliased constant Godot.Vector3 := Max;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Clamp_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "clamp", 4145107892,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clamp;

   Vector3_Clampf_Method : Runtime.Builtin_Method_Cache;

   function Clampf
     (Self : Godot.Vector3;
      Min  : Long_Float;
      Max  : Long_Float) return Godot.Vector3 is
      Min_Argument : aliased constant Long_Float := Min;
      Max_Argument : aliased constant Long_Float := Max;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Clampf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "clampf", 2329594628,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clampf;

   Vector3_Snapped_Method : Runtime.Builtin_Method_Cache;

   function Snapped (Self : Godot.Vector3; Step : Godot.Vector3) return Godot.Vector3 is
      Step_Argument : aliased constant Godot.Vector3 := Step;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Snapped_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "snapped", 2923479887,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snapped;

   Vector3_Snappedf_Method : Runtime.Builtin_Method_Cache;

   function Snappedf (Self : Godot.Vector3; Step : Long_Float) return Godot.Vector3 is
      Step_Argument : aliased constant Long_Float := Step;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Snappedf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "snappedf", 514930144,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snappedf;

   Vector3_Rotated_Method : Runtime.Builtin_Method_Cache;

   function Rotated
     (Self  : Godot.Vector3;
      Axis  : Godot.Vector3;
      Angle : Long_Float) return Godot.Vector3 is
      Axis_Argument : aliased constant Godot.Vector3 := Axis;
      Angle_Argument : aliased constant Long_Float := Angle;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Rotated_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "rotated", 1682608829,
         Self'Address, [Axis_Argument'Address, Angle_Argument'Address], Result'Address);
      return Result;
   end Rotated;

   Vector3_Lerp_Method : Runtime.Builtin_Method_Cache;

   function Lerp
     (Self   : Godot.Vector3;
      To     : Godot.Vector3;
      Weight : Long_Float) return Godot.Vector3 is
      To_Argument : aliased constant Godot.Vector3 := To;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Lerp_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "lerp", 1682608829,
         Self'Address, [To_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Lerp;

   Vector3_Slerp_Method : Runtime.Builtin_Method_Cache;

   function Slerp
     (Self   : Godot.Vector3;
      To     : Godot.Vector3;
      Weight : Long_Float) return Godot.Vector3 is
      To_Argument : aliased constant Godot.Vector3 := To;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Slerp_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "slerp", 1682608829,
         Self'Address, [To_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Slerp;

   Vector3_Cubic_Interpolate_Method : Runtime.Builtin_Method_Cache;

   function Cubic_Interpolate
     (Self   : Godot.Vector3;
      B      : Godot.Vector3;
      Pre_A  : Godot.Vector3;
      Post_B : Godot.Vector3;
      Weight : Long_Float) return Godot.Vector3 is
      B_Argument : aliased constant Godot.Vector3 := B;
      Pre_A_Argument : aliased constant Godot.Vector3 := Pre_A;
      Post_B_Argument : aliased constant Godot.Vector3 := Post_B;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Cubic_Interpolate_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3,
         "cubic_interpolate", 2597922253, Self'Address, [B_Argument'Address, Pre_A_Argument'Address,
         Post_B_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Cubic_Interpolate;

   Vector3_Cubic_Interpolate_In_Time_Method : Runtime.Builtin_Method_Cache;

   function Cubic_Interpolate_In_Time
     (Self     : Godot.Vector3;
      B        : Godot.Vector3;
      Pre_A    : Godot.Vector3;
      Post_B   : Godot.Vector3;
      Weight   : Long_Float;
      B_T      : Long_Float;
      Pre_A_T  : Long_Float;
      Post_B_T : Long_Float) return Godot.Vector3 is
      B_Argument : aliased constant Godot.Vector3 := B;
      Pre_A_Argument : aliased constant Godot.Vector3 := Pre_A;
      Post_B_Argument : aliased constant Godot.Vector3 := Post_B;
      Weight_Argument : aliased constant Long_Float := Weight;
      B_T_Argument : aliased constant Long_Float := B_T;
      Pre_A_T_Argument : aliased constant Long_Float := Pre_A_T;
      Post_B_T_Argument : aliased constant Long_Float := Post_B_T;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Cubic_Interpolate_In_Time_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3,
         "cubic_interpolate_in_time", 3256682901, Self'Address, [B_Argument'Address, Pre_A_Argument'Address,
         Post_B_Argument'Address, Weight_Argument'Address, B_T_Argument'Address, Pre_A_T_Argument'Address,
         Post_B_T_Argument'Address], Result'Address);
      return Result;
   end Cubic_Interpolate_In_Time;

   Vector3_Bezier_Interpolate_Method : Runtime.Builtin_Method_Cache;

   function Bezier_Interpolate
     (Self      : Godot.Vector3;
      Control_1 : Godot.Vector3;
      Control_2 : Godot.Vector3;
      End_Value : Godot.Vector3;
      T         : Long_Float) return Godot.Vector3 is
      Control_1_Argument : aliased constant Godot.Vector3 := Control_1;
      Control_2_Argument : aliased constant Godot.Vector3 := Control_2;
      End_Value_Argument : aliased constant Godot.Vector3 := End_Value;
      T_Argument : aliased constant Long_Float := T;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Bezier_Interpolate_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3,
         "bezier_interpolate", 2597922253, Self'Address, [Control_1_Argument'Address, Control_2_Argument'Address,
         End_Value_Argument'Address, T_Argument'Address], Result'Address);
      return Result;
   end Bezier_Interpolate;

   Vector3_Bezier_Derivative_Method : Runtime.Builtin_Method_Cache;

   function Bezier_Derivative
     (Self      : Godot.Vector3;
      Control_1 : Godot.Vector3;
      Control_2 : Godot.Vector3;
      End_Value : Godot.Vector3;
      T         : Long_Float) return Godot.Vector3 is
      Control_1_Argument : aliased constant Godot.Vector3 := Control_1;
      Control_2_Argument : aliased constant Godot.Vector3 := Control_2;
      End_Value_Argument : aliased constant Godot.Vector3 := End_Value;
      T_Argument : aliased constant Long_Float := T;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Bezier_Derivative_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3,
         "bezier_derivative", 2597922253, Self'Address, [Control_1_Argument'Address, Control_2_Argument'Address,
         End_Value_Argument'Address, T_Argument'Address], Result'Address);
      return Result;
   end Bezier_Derivative;

   Vector3_Move_Toward_Method : Runtime.Builtin_Method_Cache;

   function Move_Toward
     (Self        : Godot.Vector3;
      To          : Godot.Vector3;
      Delta_Value : Long_Float) return Godot.Vector3 is
      To_Argument : aliased constant Godot.Vector3 := To;
      Delta_Value_Argument : aliased constant Long_Float := Delta_Value;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Move_Toward_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "move_toward",
         1682608829, Self'Address, [To_Argument'Address, Delta_Value_Argument'Address], Result'Address);
      return Result;
   end Move_Toward;

   Vector3_Dot_Method : Runtime.Builtin_Method_Cache;

   function Dot (Self : Godot.Vector3; With_Value : Godot.Vector3) return Long_Float is
      With_Value_Argument : aliased constant Godot.Vector3 := With_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector3_Dot_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "dot", 1047977935,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Dot;

   Vector3_Cross_Method : Runtime.Builtin_Method_Cache;

   function Cross (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Vector3 is
      With_Value_Argument : aliased constant Godot.Vector3 := With_Value;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Cross_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "cross", 2923479887,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Cross;

   Vector3_Outer_Method : Runtime.Builtin_Method_Cache;

   function Outer (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Basis is
      With_Value_Argument : aliased constant Godot.Vector3 := With_Value;
      Result : aliased Godot.Basis;
   begin
      Runtime.Call_Builtin (Vector3_Outer_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "outer", 3934786792,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Outer;

   Vector3_Abs_Value_Method : Runtime.Builtin_Method_Cache;

   function Abs_Value (Self : Godot.Vector3) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Abs_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "abs", 1776574132,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Abs_Value;

   Vector3_Floor_Method : Runtime.Builtin_Method_Cache;

   function Floor (Self : Godot.Vector3) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Floor_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "floor", 1776574132,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Floor;

   Vector3_Ceil_Method : Runtime.Builtin_Method_Cache;

   function Ceil (Self : Godot.Vector3) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Ceil_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "ceil", 1776574132,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Ceil;

   Vector3_Round_Method : Runtime.Builtin_Method_Cache;

   function Round (Self : Godot.Vector3) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Round_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "round", 1776574132,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Round;

   Vector3_Posmod_Method : Runtime.Builtin_Method_Cache;

   function Posmod (Self : Godot.Vector3; Mod_Value : Long_Float) return Godot.Vector3 is
      Mod_Value_Argument : aliased constant Long_Float := Mod_Value;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Posmod_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "posmod", 514930144,
         Self'Address, [Mod_Value_Argument'Address], Result'Address);
      return Result;
   end Posmod;

   Vector3_Posmodv_Method : Runtime.Builtin_Method_Cache;

   function Posmodv (Self : Godot.Vector3; Modv : Godot.Vector3) return Godot.Vector3 is
      Modv_Argument : aliased constant Godot.Vector3 := Modv;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Posmodv_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "posmodv", 2923479887,
         Self'Address, [Modv_Argument'Address], Result'Address);
      return Result;
   end Posmodv;

   Vector3_Project_Method : Runtime.Builtin_Method_Cache;

   function Project (Self : Godot.Vector3; B : Godot.Vector3) return Godot.Vector3 is
      B_Argument : aliased constant Godot.Vector3 := B;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Project_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "project", 2923479887,
         Self'Address, [B_Argument'Address], Result'Address);
      return Result;
   end Project;

   Vector3_Slide_Method : Runtime.Builtin_Method_Cache;

   function Slide (Self : Godot.Vector3; N : Godot.Vector3) return Godot.Vector3 is
      N_Argument : aliased constant Godot.Vector3 := N;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Slide_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "slide", 2923479887,
         Self'Address, [N_Argument'Address], Result'Address);
      return Result;
   end Slide;

   Vector3_Bounce_Method : Runtime.Builtin_Method_Cache;

   function Bounce (Self : Godot.Vector3; N : Godot.Vector3) return Godot.Vector3 is
      N_Argument : aliased constant Godot.Vector3 := N;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Bounce_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "bounce", 2923479887,
         Self'Address, [N_Argument'Address], Result'Address);
      return Result;
   end Bounce;

   Vector3_Reflect_Method : Runtime.Builtin_Method_Cache;

   function Reflect (Self : Godot.Vector3; N : Godot.Vector3) return Godot.Vector3 is
      N_Argument : aliased constant Godot.Vector3 := N;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Reflect_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "reflect", 2923479887,
         Self'Address, [N_Argument'Address], Result'Address);
      return Result;
   end Reflect;

   Vector3_Sign_Method : Runtime.Builtin_Method_Cache;

   function Sign (Self : Godot.Vector3) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Sign_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "sign", 1776574132,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Sign;

   Vector3_Octahedron_Encode_Method : Runtime.Builtin_Method_Cache;

   function Octahedron_Encode (Self : Godot.Vector3) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Vector3_Octahedron_Encode_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3,
         "octahedron_encode", 2428350749, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Octahedron_Encode;

   Vector3_Min_Method : Runtime.Builtin_Method_Cache;

   function Min (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Vector3 is
      With_Value_Argument : aliased constant Godot.Vector3 := With_Value;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Min_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "min", 2923479887,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Min;

   Vector3_Minf_Method : Runtime.Builtin_Method_Cache;

   function Minf (Self : Godot.Vector3; With_Value : Long_Float) return Godot.Vector3 is
      With_Value_Argument : aliased constant Long_Float := With_Value;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Minf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "minf", 514930144,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Minf;

   Vector3_Max_Method : Runtime.Builtin_Method_Cache;

   function Max (Self : Godot.Vector3; With_Value : Godot.Vector3) return Godot.Vector3 is
      With_Value_Argument : aliased constant Godot.Vector3 := With_Value;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Max_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "max", 2923479887,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Max;

   Vector3_Maxf_Method : Runtime.Builtin_Method_Cache;

   function Maxf (Self : Godot.Vector3; With_Value : Long_Float) return Godot.Vector3 is
      With_Value_Argument : aliased constant Long_Float := With_Value;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Maxf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, "maxf", 514930144,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Maxf;

   Vector3_Octahedron_Decode_Method : Runtime.Builtin_Method_Cache;

   function Octahedron_Decode (Uv : Godot.Vector2) return Godot.Vector3 is
      Uv_Argument : aliased constant Godot.Vector2 := Uv;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Vector3_Octahedron_Decode_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3,
         "octahedron_decode", 3991820552, System.Null_Address, [Uv_Argument'Address], Result'Address);
      return Result;
   end Octahedron_Decode;

   Vector3_NEGATE_Unary : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector3) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_NEGATE_Unary, Thin.GDEXTENSION_VARIANT_OP_NEGATE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "-";

   Vector3_POSITIVE_Unary : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector3) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_POSITIVE_Unary, Thin.GDEXTENSION_VARIANT_OP_POSITIVE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "+";

   Vector3_MULTIPLY_int : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector3; Right : Long_Long_Integer) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_MULTIPLY_int, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector3_DIVIDE_int : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector3; Right : Long_Long_Integer) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_DIVIDE_int, Thin.GDEXTENSION_VARIANT_OP_DIVIDE, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3,
         Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector3_MULTIPLY_float : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector3; Right : Long_Float) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_MULTIPLY_float, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector3_DIVIDE_float : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector3; Right : Long_Float) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_DIVIDE_float, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector3_LESS_Vector3 : Runtime.Operator_Cache;

   function "<" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector3_LESS_Vector3, Thin.GDEXTENSION_VARIANT_OP_LESS, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<";

   Vector3_LESS_EQUAL_Vector3 : Runtime.Operator_Cache;

   function "<=" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector3_LESS_EQUAL_Vector3, Thin.GDEXTENSION_VARIANT_OP_LESS_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<=";

   Vector3_GREATER_Vector3 : Runtime.Operator_Cache;

   function ">" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector3_GREATER_Vector3, Thin.GDEXTENSION_VARIANT_OP_GREATER,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">";

   Vector3_GREATER_EQUAL_Vector3 : Runtime.Operator_Cache;

   function ">=" (Left : Godot.Vector3; Right : Godot.Vector3) return Boolean is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector3_GREATER_EQUAL_Vector3, Thin.GDEXTENSION_VARIANT_OP_GREATER_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">=";

   Vector3_ADD_Vector3 : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_ADD_Vector3, Thin.GDEXTENSION_VARIANT_OP_ADD, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "+";

   Vector3_SUBTRACT_Vector3 : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_SUBTRACT_Vector3, Thin.GDEXTENSION_VARIANT_OP_SUBTRACT,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "-";

   Vector3_MULTIPLY_Vector3 : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_MULTIPLY_Vector3, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector3_DIVIDE_Vector3 : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector3; Right : Godot.Vector3) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_DIVIDE_Vector3, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector3_MULTIPLY_Quaternion : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector3; Right : Godot.Quaternion) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Godot.Quaternion := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_MULTIPLY_Quaternion, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector3_MULTIPLY_Basis : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector3; Right : Godot.Basis) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Godot.Basis := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_MULTIPLY_Basis, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector3_MULTIPLY_Transform3D : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector3; Right : Godot.Transform3D) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3 := Left;
      Right_Argument : aliased constant Godot.Transform3D := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3_MULTIPLY_Transform3D, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector3i_Constructor_2 : Runtime.Constructor_Cache;

   function To_Vector3i (From : Godot.Vector3) return Godot.Vector3i is
      From_Argument : aliased constant Godot.Vector3 := From;
   begin
      return Result : Godot.Vector3i do
         Runtime.Construct (Vector3i_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, 2, Result'Address,
            [From_Argument'Address]);
      end return;
   end To_Vector3i;

   Vector3i_Min_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Min_Axis_Index (Self : Godot.Vector3i) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector3i_Min_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "min_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Min_Axis_Index;

   Vector3i_Max_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Max_Axis_Index (Self : Godot.Vector3i) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector3i_Max_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "max_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Max_Axis_Index;

   Vector3i_Distance_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_To (Self : Godot.Vector3i; To : Godot.Vector3i) return Long_Float is
      To_Argument : aliased constant Godot.Vector3i := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector3i_Distance_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "distance_to",
         1975170430, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Distance_To;

   Vector3i_Distance_Squared_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_Squared_To (Self : Godot.Vector3i; To : Godot.Vector3i) return Long_Long_Integer is
      To_Argument : aliased constant Godot.Vector3i := To;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector3i_Distance_Squared_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I,
         "distance_squared_to", 2947717320, Self'Address, [To_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Distance_Squared_To;

   Vector3i_Length_Method : Runtime.Builtin_Method_Cache;

   function Length (Self : Godot.Vector3i) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector3i_Length_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "length", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Length;

   Vector3i_Length_Squared_Method : Runtime.Builtin_Method_Cache;

   function Length_Squared (Self : Godot.Vector3i) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector3i_Length_Squared_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "length_squared",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Length_Squared;

   Vector3i_Sign_Method : Runtime.Builtin_Method_Cache;

   function Sign (Self : Godot.Vector3i) return Godot.Vector3i is
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call_Builtin (Vector3i_Sign_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "sign", 3729604559,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Sign;

   Vector3i_Abs_Value_Method : Runtime.Builtin_Method_Cache;

   function Abs_Value (Self : Godot.Vector3i) return Godot.Vector3i is
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call_Builtin (Vector3i_Abs_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "abs", 3729604559,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Abs_Value;

   Vector3i_Clamp_Method : Runtime.Builtin_Method_Cache;

   function Clamp
     (Self : Godot.Vector3i;
      Min  : Godot.Vector3i;
      Max  : Godot.Vector3i) return Godot.Vector3i is
      Min_Argument : aliased constant Godot.Vector3i := Min;
      Max_Argument : aliased constant Godot.Vector3i := Max;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call_Builtin (Vector3i_Clamp_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "clamp", 1086892323,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clamp;

   Vector3i_Clampi_Method : Runtime.Builtin_Method_Cache;

   function Clampi
     (Self : Godot.Vector3i;
      Min  : Long_Long_Integer;
      Max  : Long_Long_Integer) return Godot.Vector3i is
      Min_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Min);
      Max_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max);
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call_Builtin (Vector3i_Clampi_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "clampi", 1077216921,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clampi;

   Vector3i_Snapped_Method : Runtime.Builtin_Method_Cache;

   function Snapped (Self : Godot.Vector3i; Step : Godot.Vector3i) return Godot.Vector3i is
      Step_Argument : aliased constant Godot.Vector3i := Step;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call_Builtin (Vector3i_Snapped_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "snapped", 1989319750,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snapped;

   Vector3i_Snappedi_Method : Runtime.Builtin_Method_Cache;

   function Snappedi (Self : Godot.Vector3i; Step : Long_Long_Integer) return Godot.Vector3i is
      Step_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Step);
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call_Builtin (Vector3i_Snappedi_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "snappedi", 2377625641,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snappedi;

   Vector3i_Min_Method : Runtime.Builtin_Method_Cache;

   function Min (Self : Godot.Vector3i; With_Value : Godot.Vector3i) return Godot.Vector3i is
      With_Value_Argument : aliased constant Godot.Vector3i := With_Value;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call_Builtin (Vector3i_Min_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "min", 1989319750,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Min;

   Vector3i_Mini_Method : Runtime.Builtin_Method_Cache;

   function Mini (Self : Godot.Vector3i; With_Value : Long_Long_Integer) return Godot.Vector3i is
      With_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (With_Value);
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call_Builtin (Vector3i_Mini_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "mini", 2377625641,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Mini;

   Vector3i_Max_Method : Runtime.Builtin_Method_Cache;

   function Max (Self : Godot.Vector3i; With_Value : Godot.Vector3i) return Godot.Vector3i is
      With_Value_Argument : aliased constant Godot.Vector3i := With_Value;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call_Builtin (Vector3i_Max_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "max", 1989319750,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Max;

   Vector3i_Maxi_Method : Runtime.Builtin_Method_Cache;

   function Maxi (Self : Godot.Vector3i; With_Value : Long_Long_Integer) return Godot.Vector3i is
      With_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (With_Value);
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call_Builtin (Vector3i_Maxi_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, "maxi", 2377625641,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Maxi;

   Vector3i_NEGATE_Unary : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector3i) return Godot.Vector3i is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Evaluate (Vector3i_NEGATE_Unary, Thin.GDEXTENSION_VARIANT_OP_NEGATE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "-";

   Vector3i_POSITIVE_Unary : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector3i) return Godot.Vector3i is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Evaluate (Vector3i_POSITIVE_Unary, Thin.GDEXTENSION_VARIANT_OP_POSITIVE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "+";

   Vector3i_MULTIPLY_int : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector3i; Right : Long_Long_Integer) return Godot.Vector3i is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Evaluate (Vector3i_MULTIPLY_int, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector3i_DIVIDE_int : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector3i; Right : Long_Long_Integer) return Godot.Vector3i is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Evaluate (Vector3i_DIVIDE_int, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector3i_MODULE_int : Runtime.Operator_Cache;

   function "rem" (Left : Godot.Vector3i; Right : Long_Long_Integer) return Godot.Vector3i is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Evaluate (Vector3i_MODULE_int, Thin.GDEXTENSION_VARIANT_OP_MODULE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "rem";

   Vector3i_MULTIPLY_float : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector3i; Right : Long_Float) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3i_MULTIPLY_float, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector3i_DIVIDE_float : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector3i; Right : Long_Float) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Vector3i_DIVIDE_float, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector3i_LESS_Vector3i : Runtime.Operator_Cache;

   function "<" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Godot.Vector3i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector3i_LESS_Vector3i, Thin.GDEXTENSION_VARIANT_OP_LESS,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<";

   Vector3i_LESS_EQUAL_Vector3i : Runtime.Operator_Cache;

   function "<=" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Godot.Vector3i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector3i_LESS_EQUAL_Vector3i, Thin.GDEXTENSION_VARIANT_OP_LESS_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<=";

   Vector3i_GREATER_Vector3i : Runtime.Operator_Cache;

   function ">" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Godot.Vector3i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector3i_GREATER_Vector3i, Thin.GDEXTENSION_VARIANT_OP_GREATER,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">";

   Vector3i_GREATER_EQUAL_Vector3i : Runtime.Operator_Cache;

   function ">=" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Boolean is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Godot.Vector3i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector3i_GREATER_EQUAL_Vector3i, Thin.GDEXTENSION_VARIANT_OP_GREATER_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">=";

   Vector3i_ADD_Vector3i : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Godot.Vector3i := Right;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Evaluate (Vector3i_ADD_Vector3i, Thin.GDEXTENSION_VARIANT_OP_ADD,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "+";

   Vector3i_SUBTRACT_Vector3i : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Godot.Vector3i := Right;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Evaluate (Vector3i_SUBTRACT_Vector3i, Thin.GDEXTENSION_VARIANT_OP_SUBTRACT,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "-";

   Vector3i_MULTIPLY_Vector3i : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Godot.Vector3i := Right;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Evaluate (Vector3i_MULTIPLY_Vector3i, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector3i_DIVIDE_Vector3i : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Godot.Vector3i := Right;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Evaluate (Vector3i_DIVIDE_Vector3i, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector3i_MODULE_Vector3i : Runtime.Operator_Cache;

   function "rem" (Left : Godot.Vector3i; Right : Godot.Vector3i) return Godot.Vector3i is
      Left_Argument : aliased constant Godot.Vector3i := Left;
      Right_Argument : aliased constant Godot.Vector3i := Right;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Evaluate (Vector3i_MODULE_Vector3i, Thin.GDEXTENSION_VARIANT_OP_MODULE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "rem";

   Transform2D_Constructor_2 : Runtime.Constructor_Cache;

   function To_Transform2D (Rotation : Long_Float; Position : Godot.Vector2) return Godot.Transform2D is
      Rotation_Argument : aliased constant Long_Float := Rotation;
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      return Result : Godot.Transform2D do
         Runtime.Construct (Transform2D_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, 2, Result'Address,
            [Rotation_Argument'Address, Position_Argument'Address]);
      end return;
   end To_Transform2D;

   Transform2D_Constructor_3 : Runtime.Constructor_Cache;

   function To_Transform2D
     (Rotation : Long_Float;
      Scale    : Godot.Vector2;
      Skew     : Long_Float;
      Position : Godot.Vector2) return Godot.Transform2D is
      Rotation_Argument : aliased constant Long_Float := Rotation;
      Scale_Argument : aliased constant Godot.Vector2 := Scale;
      Skew_Argument : aliased constant Long_Float := Skew;
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      return Result : Godot.Transform2D do
         Runtime.Construct (Transform2D_Constructor_3, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, 3, Result'Address,
            [Rotation_Argument'Address, Scale_Argument'Address, Skew_Argument'Address, Position_Argument'Address]);
      end return;
   end To_Transform2D;

   Transform2D_Inverse_Method : Runtime.Builtin_Method_Cache;

   function Inverse (Self : Godot.Transform2D) return Godot.Transform2D is
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call_Builtin (Transform2D_Inverse_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, "inverse",
         1420440541, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Inverse;

   Transform2D_Affine_Inverse_Method : Runtime.Builtin_Method_Cache;

   function Affine_Inverse (Self : Godot.Transform2D) return Godot.Transform2D is
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call_Builtin (Transform2D_Affine_Inverse_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D,
         "affine_inverse", 1420440541, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Affine_Inverse;

   Transform2D_Get_Rotation_Method : Runtime.Builtin_Method_Cache;

   function Get_Rotation (Self : Godot.Transform2D) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Transform2D_Get_Rotation_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D,
         "get_rotation", 466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Rotation;

   Transform2D_Get_Origin_Method : Runtime.Builtin_Method_Cache;

   function Get_Origin (Self : Godot.Transform2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Transform2D_Get_Origin_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, "get_origin",
         2428350749, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Origin;

   Transform2D_Get_Scale_Method : Runtime.Builtin_Method_Cache;

   function Get_Scale (Self : Godot.Transform2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Transform2D_Get_Scale_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, "get_scale",
         2428350749, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Scale;

   Transform2D_Get_Skew_Method : Runtime.Builtin_Method_Cache;

   function Get_Skew (Self : Godot.Transform2D) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Transform2D_Get_Skew_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, "get_skew",
         466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Skew;

   Transform2D_Orthonormalized_Method : Runtime.Builtin_Method_Cache;

   function Orthonormalized (Self : Godot.Transform2D) return Godot.Transform2D is
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call_Builtin (Transform2D_Orthonormalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D,
         "orthonormalized", 1420440541, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Orthonormalized;

   Transform2D_Rotated_Method : Runtime.Builtin_Method_Cache;

   function Rotated (Self : Godot.Transform2D; Angle : Long_Float) return Godot.Transform2D is
      Angle_Argument : aliased constant Long_Float := Angle;
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call_Builtin (Transform2D_Rotated_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, "rotated",
         729597514, Self'Address, [Angle_Argument'Address], Result'Address);
      return Result;
   end Rotated;

   Transform2D_Rotated_Local_Method : Runtime.Builtin_Method_Cache;

   function Rotated_Local (Self : Godot.Transform2D; Angle : Long_Float) return Godot.Transform2D is
      Angle_Argument : aliased constant Long_Float := Angle;
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call_Builtin (Transform2D_Rotated_Local_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D,
         "rotated_local", 729597514, Self'Address, [Angle_Argument'Address], Result'Address);
      return Result;
   end Rotated_Local;

   Transform2D_Scaled_Method : Runtime.Builtin_Method_Cache;

   function Scaled (Self : Godot.Transform2D; Scale : Godot.Vector2) return Godot.Transform2D is
      Scale_Argument : aliased constant Godot.Vector2 := Scale;
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call_Builtin (Transform2D_Scaled_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, "scaled",
         1446323263, Self'Address, [Scale_Argument'Address], Result'Address);
      return Result;
   end Scaled;

   Transform2D_Scaled_Local_Method : Runtime.Builtin_Method_Cache;

   function Scaled_Local (Self : Godot.Transform2D; Scale : Godot.Vector2) return Godot.Transform2D is
      Scale_Argument : aliased constant Godot.Vector2 := Scale;
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call_Builtin (Transform2D_Scaled_Local_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D,
         "scaled_local", 1446323263, Self'Address, [Scale_Argument'Address], Result'Address);
      return Result;
   end Scaled_Local;

   Transform2D_Translated_Method : Runtime.Builtin_Method_Cache;

   function Translated (Self : Godot.Transform2D; Offset : Godot.Vector2) return Godot.Transform2D is
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call_Builtin (Transform2D_Translated_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, "translated",
         1446323263, Self'Address, [Offset_Argument'Address], Result'Address);
      return Result;
   end Translated;

   Transform2D_Translated_Local_Method : Runtime.Builtin_Method_Cache;

   function Translated_Local (Self : Godot.Transform2D; Offset : Godot.Vector2) return Godot.Transform2D is
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call_Builtin (Transform2D_Translated_Local_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D,
         "translated_local", 1446323263, Self'Address, [Offset_Argument'Address], Result'Address);
      return Result;
   end Translated_Local;

   Transform2D_Determinant_Method : Runtime.Builtin_Method_Cache;

   function Determinant (Self : Godot.Transform2D) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Transform2D_Determinant_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, "determinant",
         466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Determinant;

   Transform2D_Basis_Xform_Method : Runtime.Builtin_Method_Cache;

   function Basis_Xform (Self : Godot.Transform2D; V : Godot.Vector2) return Godot.Vector2 is
      V_Argument : aliased constant Godot.Vector2 := V;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Transform2D_Basis_Xform_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, "basis_xform",
         2026743667, Self'Address, [V_Argument'Address], Result'Address);
      return Result;
   end Basis_Xform;

   Transform2D_Basis_Xform_Inv_Method : Runtime.Builtin_Method_Cache;

   function Basis_Xform_Inv (Self : Godot.Transform2D; V : Godot.Vector2) return Godot.Vector2 is
      V_Argument : aliased constant Godot.Vector2 := V;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Transform2D_Basis_Xform_Inv_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D,
         "basis_xform_inv", 2026743667, Self'Address, [V_Argument'Address], Result'Address);
      return Result;
   end Basis_Xform_Inv;

   Transform2D_Interpolate_With_Method : Runtime.Builtin_Method_Cache;

   function Interpolate_With
     (Self   : Godot.Transform2D;
      Xform  : Godot.Transform2D;
      Weight : Long_Float) return Godot.Transform2D is
      Xform_Argument : aliased constant Godot.Transform2D := Xform;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call_Builtin (Transform2D_Interpolate_With_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D,
         "interpolate_with", 359399686, Self'Address, [Xform_Argument'Address, Weight_Argument'Address],
         Result'Address);
      return Result;
   end Interpolate_With;

   Transform2D_Is_Conformal_Method : Runtime.Builtin_Method_Cache;

   function Is_Conformal (Self : Godot.Transform2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Transform2D_Is_Conformal_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D,
         "is_conformal", 3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Conformal;

   Transform2D_Is_Equal_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Equal_Approx (Self : Godot.Transform2D; Xform : Godot.Transform2D) return Boolean is
      Xform_Argument : aliased constant Godot.Transform2D := Xform;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Transform2D_Is_Equal_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D,
         "is_equal_approx", 3837431929, Self'Address, [Xform_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Equal_Approx;

   Transform2D_Is_Finite_Method : Runtime.Builtin_Method_Cache;

   function Is_Finite (Self : Godot.Transform2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Transform2D_Is_Finite_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, "is_finite",
         3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Finite;

   Transform2D_Looking_At_Method : Runtime.Builtin_Method_Cache;

   function Looking_At
     (Self   : Godot.Transform2D;
      Target : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) return Godot.Transform2D is
      Target_Argument : aliased constant Godot.Vector2 := Target;
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call_Builtin (Transform2D_Looking_At_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, "looking_at",
         1446323263, Self'Address, [Target_Argument'Address], Result'Address);
      return Result;
   end Looking_At;

   Transform2D_MULTIPLY_int : Runtime.Operator_Cache;

   function "*" (Left : Godot.Transform2D; Right : Long_Long_Integer) return Godot.Transform2D is
      Left_Argument : aliased constant Godot.Transform2D := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Evaluate (Transform2D_MULTIPLY_int, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Transform2D_DIVIDE_int : Runtime.Operator_Cache;

   function "/" (Left : Godot.Transform2D; Right : Long_Long_Integer) return Godot.Transform2D is
      Left_Argument : aliased constant Godot.Transform2D := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Evaluate (Transform2D_DIVIDE_int, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Transform2D_MULTIPLY_float : Runtime.Operator_Cache;

   function "*" (Left : Godot.Transform2D; Right : Long_Float) return Godot.Transform2D is
      Left_Argument : aliased constant Godot.Transform2D := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Evaluate (Transform2D_MULTIPLY_float, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Transform2D_DIVIDE_float : Runtime.Operator_Cache;

   function "/" (Left : Godot.Transform2D; Right : Long_Float) return Godot.Transform2D is
      Left_Argument : aliased constant Godot.Transform2D := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Evaluate (Transform2D_DIVIDE_float, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Transform2D_MULTIPLY_Vector2 : Runtime.Operator_Cache;

   function "*" (Left : Godot.Transform2D; Right : Godot.Vector2) return Godot.Vector2 is
      Left_Argument : aliased constant Godot.Transform2D := Left;
      Right_Argument : aliased constant Godot.Vector2 := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (Transform2D_MULTIPLY_Vector2, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Transform2D_MULTIPLY_Rect2 : Runtime.Operator_Cache;

   function "*" (Left : Godot.Transform2D; Right : Godot.Rect2) return Godot.Rect2 is
      Left_Argument : aliased constant Godot.Transform2D := Left;
      Right_Argument : aliased constant Godot.Rect2 := Right;
      Result : aliased Godot.Rect2;
   begin
      Runtime.Evaluate (Transform2D_MULTIPLY_Rect2, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, Thin.GDEXTENSION_VARIANT_TYPE_RECT2, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Transform2D_MULTIPLY_Transform2D : Runtime.Operator_Cache;

   function "*" (Left : Godot.Transform2D; Right : Godot.Transform2D) return Godot.Transform2D is
      Left_Argument : aliased constant Godot.Transform2D := Left;
      Right_Argument : aliased constant Godot.Transform2D := Right;
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Evaluate (Transform2D_MULTIPLY_Transform2D, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Transform2D_MULTIPLY_PackedVector2Array : Runtime.Operator_Cache;

   function "*" (Left : Godot.Transform2D; Right : Godot.PackedVector2Array) return Godot.PackedVector2Array is
      Left_Argument : aliased constant Godot.Transform2D := Left;
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Evaluate (Transform2D_MULTIPLY_PackedVector2Array, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY,
         Left_Argument'Address, Right.Value.Native'Address, Result.Value.Native'Address);
      return Result;
   end "*";

   Vector4_Constructor_2 : Runtime.Constructor_Cache;

   function To_Vector4 (From : Godot.Vector4i) return Godot.Vector4 is
      From_Argument : aliased constant Godot.Vector4i := From;
   begin
      return Result : Godot.Vector4 do
         Runtime.Construct (Vector4_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, 2, Result'Address,
            [From_Argument'Address]);
      end return;
   end To_Vector4;

   Vector4_Min_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Min_Axis_Index (Self : Godot.Vector4) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector4_Min_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "min_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Min_Axis_Index;

   Vector4_Max_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Max_Axis_Index (Self : Godot.Vector4) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector4_Max_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "max_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Max_Axis_Index;

   Vector4_Length_Method : Runtime.Builtin_Method_Cache;

   function Length (Self : Godot.Vector4) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector4_Length_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "length", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Length;

   Vector4_Length_Squared_Method : Runtime.Builtin_Method_Cache;

   function Length_Squared (Self : Godot.Vector4) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector4_Length_Squared_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "length_squared",
         466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Length_Squared;

   Vector4_Abs_Value_Method : Runtime.Builtin_Method_Cache;

   function Abs_Value (Self : Godot.Vector4) return Godot.Vector4 is
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Abs_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "abs", 80860099,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Abs_Value;

   Vector4_Sign_Method : Runtime.Builtin_Method_Cache;

   function Sign (Self : Godot.Vector4) return Godot.Vector4 is
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Sign_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "sign", 80860099,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Sign;

   Vector4_Floor_Method : Runtime.Builtin_Method_Cache;

   function Floor (Self : Godot.Vector4) return Godot.Vector4 is
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Floor_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "floor", 80860099,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Floor;

   Vector4_Ceil_Method : Runtime.Builtin_Method_Cache;

   function Ceil (Self : Godot.Vector4) return Godot.Vector4 is
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Ceil_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "ceil", 80860099,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Ceil;

   Vector4_Round_Method : Runtime.Builtin_Method_Cache;

   function Round (Self : Godot.Vector4) return Godot.Vector4 is
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Round_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "round", 80860099,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Round;

   Vector4_Lerp_Method : Runtime.Builtin_Method_Cache;

   function Lerp
     (Self   : Godot.Vector4;
      To     : Godot.Vector4;
      Weight : Long_Float) return Godot.Vector4 is
      To_Argument : aliased constant Godot.Vector4 := To;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Lerp_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "lerp", 2329757942,
         Self'Address, [To_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Lerp;

   Vector4_Cubic_Interpolate_Method : Runtime.Builtin_Method_Cache;

   function Cubic_Interpolate
     (Self   : Godot.Vector4;
      B      : Godot.Vector4;
      Pre_A  : Godot.Vector4;
      Post_B : Godot.Vector4;
      Weight : Long_Float) return Godot.Vector4 is
      B_Argument : aliased constant Godot.Vector4 := B;
      Pre_A_Argument : aliased constant Godot.Vector4 := Pre_A;
      Post_B_Argument : aliased constant Godot.Vector4 := Post_B;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Cubic_Interpolate_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4,
         "cubic_interpolate", 726768410, Self'Address, [B_Argument'Address, Pre_A_Argument'Address,
         Post_B_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Cubic_Interpolate;

   Vector4_Cubic_Interpolate_In_Time_Method : Runtime.Builtin_Method_Cache;

   function Cubic_Interpolate_In_Time
     (Self     : Godot.Vector4;
      B        : Godot.Vector4;
      Pre_A    : Godot.Vector4;
      Post_B   : Godot.Vector4;
      Weight   : Long_Float;
      B_T      : Long_Float;
      Pre_A_T  : Long_Float;
      Post_B_T : Long_Float) return Godot.Vector4 is
      B_Argument : aliased constant Godot.Vector4 := B;
      Pre_A_Argument : aliased constant Godot.Vector4 := Pre_A;
      Post_B_Argument : aliased constant Godot.Vector4 := Post_B;
      Weight_Argument : aliased constant Long_Float := Weight;
      B_T_Argument : aliased constant Long_Float := B_T;
      Pre_A_T_Argument : aliased constant Long_Float := Pre_A_T;
      Post_B_T_Argument : aliased constant Long_Float := Post_B_T;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Cubic_Interpolate_In_Time_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4,
         "cubic_interpolate_in_time", 681631873, Self'Address, [B_Argument'Address, Pre_A_Argument'Address,
         Post_B_Argument'Address, Weight_Argument'Address, B_T_Argument'Address, Pre_A_T_Argument'Address,
         Post_B_T_Argument'Address], Result'Address);
      return Result;
   end Cubic_Interpolate_In_Time;

   Vector4_Posmod_Method : Runtime.Builtin_Method_Cache;

   function Posmod (Self : Godot.Vector4; Mod_Value : Long_Float) return Godot.Vector4 is
      Mod_Value_Argument : aliased constant Long_Float := Mod_Value;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Posmod_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "posmod", 3129671720,
         Self'Address, [Mod_Value_Argument'Address], Result'Address);
      return Result;
   end Posmod;

   Vector4_Posmodv_Method : Runtime.Builtin_Method_Cache;

   function Posmodv (Self : Godot.Vector4; Modv : Godot.Vector4) return Godot.Vector4 is
      Modv_Argument : aliased constant Godot.Vector4 := Modv;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Posmodv_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "posmodv", 2031281584,
         Self'Address, [Modv_Argument'Address], Result'Address);
      return Result;
   end Posmodv;

   Vector4_Snapped_Method : Runtime.Builtin_Method_Cache;

   function Snapped (Self : Godot.Vector4; Step : Godot.Vector4) return Godot.Vector4 is
      Step_Argument : aliased constant Godot.Vector4 := Step;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Snapped_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "snapped", 2031281584,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snapped;

   Vector4_Snappedf_Method : Runtime.Builtin_Method_Cache;

   function Snappedf (Self : Godot.Vector4; Step : Long_Float) return Godot.Vector4 is
      Step_Argument : aliased constant Long_Float := Step;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Snappedf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "snappedf", 3129671720,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snappedf;

   Vector4_Clamp_Method : Runtime.Builtin_Method_Cache;

   function Clamp
     (Self : Godot.Vector4;
      Min  : Godot.Vector4;
      Max  : Godot.Vector4) return Godot.Vector4 is
      Min_Argument : aliased constant Godot.Vector4 := Min;
      Max_Argument : aliased constant Godot.Vector4 := Max;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Clamp_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "clamp", 823915692,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clamp;

   Vector4_Clampf_Method : Runtime.Builtin_Method_Cache;

   function Clampf
     (Self : Godot.Vector4;
      Min  : Long_Float;
      Max  : Long_Float) return Godot.Vector4 is
      Min_Argument : aliased constant Long_Float := Min;
      Max_Argument : aliased constant Long_Float := Max;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Clampf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "clampf", 4072091586,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clampf;

   Vector4_Normalized_Method : Runtime.Builtin_Method_Cache;

   function Normalized (Self : Godot.Vector4) return Godot.Vector4 is
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Normalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "normalized", 80860099,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Normalized;

   Vector4_Is_Normalized_Method : Runtime.Builtin_Method_Cache;

   function Is_Normalized (Self : Godot.Vector4) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector4_Is_Normalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "is_normalized",
         3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Normalized;

   Vector4_Direction_To_Method : Runtime.Builtin_Method_Cache;

   function Direction_To (Self : Godot.Vector4; To : Godot.Vector4) return Godot.Vector4 is
      To_Argument : aliased constant Godot.Vector4 := To;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Direction_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "direction_to",
         2031281584, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Direction_To;

   Vector4_Distance_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_To (Self : Godot.Vector4; To : Godot.Vector4) return Long_Float is
      To_Argument : aliased constant Godot.Vector4 := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector4_Distance_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "distance_to",
         3770801042, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Distance_To;

   Vector4_Distance_Squared_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_Squared_To (Self : Godot.Vector4; To : Godot.Vector4) return Long_Float is
      To_Argument : aliased constant Godot.Vector4 := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector4_Distance_Squared_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4,
         "distance_squared_to", 3770801042, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Distance_Squared_To;

   Vector4_Dot_Method : Runtime.Builtin_Method_Cache;

   function Dot (Self : Godot.Vector4; With_Value : Godot.Vector4) return Long_Float is
      With_Value_Argument : aliased constant Godot.Vector4 := With_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector4_Dot_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "dot", 3770801042,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Dot;

   Vector4_Inverse_Method : Runtime.Builtin_Method_Cache;

   function Inverse (Self : Godot.Vector4) return Godot.Vector4 is
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Inverse_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "inverse", 80860099,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Inverse;

   Vector4_Is_Equal_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Equal_Approx (Self : Godot.Vector4; To : Godot.Vector4) return Boolean is
      To_Argument : aliased constant Godot.Vector4 := To;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector4_Is_Equal_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "is_equal_approx",
         88913544, Self'Address, [To_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Equal_Approx;

   Vector4_Is_Zero_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Zero_Approx (Self : Godot.Vector4) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector4_Is_Zero_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "is_zero_approx",
         3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Zero_Approx;

   Vector4_Is_Finite_Method : Runtime.Builtin_Method_Cache;

   function Is_Finite (Self : Godot.Vector4) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Vector4_Is_Finite_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "is_finite", 3918633141,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Finite;

   Vector4_Min_Method : Runtime.Builtin_Method_Cache;

   function Min (Self : Godot.Vector4; With_Value : Godot.Vector4) return Godot.Vector4 is
      With_Value_Argument : aliased constant Godot.Vector4 := With_Value;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Min_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "min", 2031281584,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Min;

   Vector4_Minf_Method : Runtime.Builtin_Method_Cache;

   function Minf (Self : Godot.Vector4; With_Value : Long_Float) return Godot.Vector4 is
      With_Value_Argument : aliased constant Long_Float := With_Value;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Minf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "minf", 3129671720,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Minf;

   Vector4_Max_Method : Runtime.Builtin_Method_Cache;

   function Max (Self : Godot.Vector4; With_Value : Godot.Vector4) return Godot.Vector4 is
      With_Value_Argument : aliased constant Godot.Vector4 := With_Value;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Max_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "max", 2031281584,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Max;

   Vector4_Maxf_Method : Runtime.Builtin_Method_Cache;

   function Maxf (Self : Godot.Vector4; With_Value : Long_Float) return Godot.Vector4 is
      With_Value_Argument : aliased constant Long_Float := With_Value;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (Vector4_Maxf_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, "maxf", 3129671720,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Maxf;

   Vector4_NEGATE_Unary : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector4) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4_NEGATE_Unary, Thin.GDEXTENSION_VARIANT_OP_NEGATE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "-";

   Vector4_POSITIVE_Unary : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector4) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4_POSITIVE_Unary, Thin.GDEXTENSION_VARIANT_OP_POSITIVE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "+";

   Vector4_MULTIPLY_int : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector4; Right : Long_Long_Integer) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4_MULTIPLY_int, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector4_DIVIDE_int : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector4; Right : Long_Long_Integer) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4_DIVIDE_int, Thin.GDEXTENSION_VARIANT_OP_DIVIDE, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4,
         Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector4_MULTIPLY_float : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector4; Right : Long_Float) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4_MULTIPLY_float, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector4_DIVIDE_float : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector4; Right : Long_Float) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4_DIVIDE_float, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector4_LESS_Vector4 : Runtime.Operator_Cache;

   function "<" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Godot.Vector4 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector4_LESS_Vector4, Thin.GDEXTENSION_VARIANT_OP_LESS, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<";

   Vector4_LESS_EQUAL_Vector4 : Runtime.Operator_Cache;

   function "<=" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Godot.Vector4 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector4_LESS_EQUAL_Vector4, Thin.GDEXTENSION_VARIANT_OP_LESS_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<=";

   Vector4_GREATER_Vector4 : Runtime.Operator_Cache;

   function ">" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Godot.Vector4 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector4_GREATER_Vector4, Thin.GDEXTENSION_VARIANT_OP_GREATER,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">";

   Vector4_GREATER_EQUAL_Vector4 : Runtime.Operator_Cache;

   function ">=" (Left : Godot.Vector4; Right : Godot.Vector4) return Boolean is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Godot.Vector4 := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector4_GREATER_EQUAL_Vector4, Thin.GDEXTENSION_VARIANT_OP_GREATER_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">=";

   Vector4_ADD_Vector4 : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Godot.Vector4 := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4_ADD_Vector4, Thin.GDEXTENSION_VARIANT_OP_ADD, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "+";

   Vector4_SUBTRACT_Vector4 : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Godot.Vector4 := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4_SUBTRACT_Vector4, Thin.GDEXTENSION_VARIANT_OP_SUBTRACT,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "-";

   Vector4_MULTIPLY_Vector4 : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Godot.Vector4 := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4_MULTIPLY_Vector4, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector4_DIVIDE_Vector4 : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector4; Right : Godot.Vector4) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Godot.Vector4 := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4_DIVIDE_Vector4, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector4_MULTIPLY_Projection : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector4; Right : Godot.Projection) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4 := Left;
      Right_Argument : aliased constant Godot.Projection := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4_MULTIPLY_Projection, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector4i_Constructor_2 : Runtime.Constructor_Cache;

   function To_Vector4i (From : Godot.Vector4) return Godot.Vector4i is
      From_Argument : aliased constant Godot.Vector4 := From;
   begin
      return Result : Godot.Vector4i do
         Runtime.Construct (Vector4i_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, 2, Result'Address,
            [From_Argument'Address]);
      end return;
   end To_Vector4i;

   Vector4i_Min_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Min_Axis_Index (Self : Godot.Vector4i) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector4i_Min_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "min_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Min_Axis_Index;

   Vector4i_Max_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Max_Axis_Index (Self : Godot.Vector4i) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector4i_Max_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "max_axis_index",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Max_Axis_Index;

   Vector4i_Length_Method : Runtime.Builtin_Method_Cache;

   function Length (Self : Godot.Vector4i) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector4i_Length_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "length", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Length;

   Vector4i_Length_Squared_Method : Runtime.Builtin_Method_Cache;

   function Length_Squared (Self : Godot.Vector4i) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector4i_Length_Squared_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "length_squared",
         3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Length_Squared;

   Vector4i_Sign_Method : Runtime.Builtin_Method_Cache;

   function Sign (Self : Godot.Vector4i) return Godot.Vector4i is
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Call_Builtin (Vector4i_Sign_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "sign", 4134919947,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Sign;

   Vector4i_Abs_Value_Method : Runtime.Builtin_Method_Cache;

   function Abs_Value (Self : Godot.Vector4i) return Godot.Vector4i is
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Call_Builtin (Vector4i_Abs_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "abs", 4134919947,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Abs_Value;

   Vector4i_Clamp_Method : Runtime.Builtin_Method_Cache;

   function Clamp
     (Self : Godot.Vector4i;
      Min  : Godot.Vector4i;
      Max  : Godot.Vector4i) return Godot.Vector4i is
      Min_Argument : aliased constant Godot.Vector4i := Min;
      Max_Argument : aliased constant Godot.Vector4i := Max;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Call_Builtin (Vector4i_Clamp_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "clamp", 3046490913,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clamp;

   Vector4i_Clampi_Method : Runtime.Builtin_Method_Cache;

   function Clampi
     (Self : Godot.Vector4i;
      Min  : Long_Long_Integer;
      Max  : Long_Long_Integer) return Godot.Vector4i is
      Min_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Min);
      Max_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max);
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Call_Builtin (Vector4i_Clampi_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "clampi", 2994578256,
         Self'Address, [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clampi;

   Vector4i_Snapped_Method : Runtime.Builtin_Method_Cache;

   function Snapped (Self : Godot.Vector4i; Step : Godot.Vector4i) return Godot.Vector4i is
      Step_Argument : aliased constant Godot.Vector4i := Step;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Call_Builtin (Vector4i_Snapped_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "snapped", 1181693102,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snapped;

   Vector4i_Snappedi_Method : Runtime.Builtin_Method_Cache;

   function Snappedi (Self : Godot.Vector4i; Step : Long_Long_Integer) return Godot.Vector4i is
      Step_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Step);
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Call_Builtin (Vector4i_Snappedi_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "snappedi", 1476494415,
         Self'Address, [Step_Argument'Address], Result'Address);
      return Result;
   end Snappedi;

   Vector4i_Min_Method : Runtime.Builtin_Method_Cache;

   function Min (Self : Godot.Vector4i; With_Value : Godot.Vector4i) return Godot.Vector4i is
      With_Value_Argument : aliased constant Godot.Vector4i := With_Value;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Call_Builtin (Vector4i_Min_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "min", 1181693102,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Min;

   Vector4i_Mini_Method : Runtime.Builtin_Method_Cache;

   function Mini (Self : Godot.Vector4i; With_Value : Long_Long_Integer) return Godot.Vector4i is
      With_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (With_Value);
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Call_Builtin (Vector4i_Mini_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "mini", 1476494415,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Mini;

   Vector4i_Max_Method : Runtime.Builtin_Method_Cache;

   function Max (Self : Godot.Vector4i; With_Value : Godot.Vector4i) return Godot.Vector4i is
      With_Value_Argument : aliased constant Godot.Vector4i := With_Value;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Call_Builtin (Vector4i_Max_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "max", 1181693102,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Max;

   Vector4i_Maxi_Method : Runtime.Builtin_Method_Cache;

   function Maxi (Self : Godot.Vector4i; With_Value : Long_Long_Integer) return Godot.Vector4i is
      With_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (With_Value);
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Call_Builtin (Vector4i_Maxi_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "maxi", 1476494415,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Maxi;

   Vector4i_Distance_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_To (Self : Godot.Vector4i; To : Godot.Vector4i) return Long_Float is
      To_Argument : aliased constant Godot.Vector4i := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Vector4i_Distance_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, "distance_to",
         3446086573, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Distance_To;

   Vector4i_Distance_Squared_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_Squared_To (Self : Godot.Vector4i; To : Godot.Vector4i) return Long_Long_Integer is
      To_Argument : aliased constant Godot.Vector4i := To;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Vector4i_Distance_Squared_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I,
         "distance_squared_to", 346708794, Self'Address, [To_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Distance_Squared_To;

   Vector4i_NEGATE_Unary : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector4i) return Godot.Vector4i is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Evaluate (Vector4i_NEGATE_Unary, Thin.GDEXTENSION_VARIANT_OP_NEGATE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "-";

   Vector4i_POSITIVE_Unary : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector4i) return Godot.Vector4i is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Evaluate (Vector4i_POSITIVE_Unary, Thin.GDEXTENSION_VARIANT_OP_POSITIVE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "+";

   Vector4i_MULTIPLY_int : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector4i; Right : Long_Long_Integer) return Godot.Vector4i is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Evaluate (Vector4i_MULTIPLY_int, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector4i_DIVIDE_int : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector4i; Right : Long_Long_Integer) return Godot.Vector4i is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Evaluate (Vector4i_DIVIDE_int, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector4i_MODULE_int : Runtime.Operator_Cache;

   function "rem" (Left : Godot.Vector4i; Right : Long_Long_Integer) return Godot.Vector4i is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Evaluate (Vector4i_MODULE_int, Thin.GDEXTENSION_VARIANT_OP_MODULE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "rem";

   Vector4i_MULTIPLY_float : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector4i; Right : Long_Float) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4i_MULTIPLY_float, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector4i_DIVIDE_float : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector4i; Right : Long_Float) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Vector4i_DIVIDE_float, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector4i_LESS_Vector4i : Runtime.Operator_Cache;

   function "<" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Godot.Vector4i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector4i_LESS_Vector4i, Thin.GDEXTENSION_VARIANT_OP_LESS,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<";

   Vector4i_LESS_EQUAL_Vector4i : Runtime.Operator_Cache;

   function "<=" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Godot.Vector4i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector4i_LESS_EQUAL_Vector4i, Thin.GDEXTENSION_VARIANT_OP_LESS_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<=";

   Vector4i_GREATER_Vector4i : Runtime.Operator_Cache;

   function ">" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Godot.Vector4i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector4i_GREATER_Vector4i, Thin.GDEXTENSION_VARIANT_OP_GREATER,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">";

   Vector4i_GREATER_EQUAL_Vector4i : Runtime.Operator_Cache;

   function ">=" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Boolean is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Godot.Vector4i := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Vector4i_GREATER_EQUAL_Vector4i, Thin.GDEXTENSION_VARIANT_OP_GREATER_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">=";

   Vector4i_ADD_Vector4i : Runtime.Operator_Cache;

   function "+" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Godot.Vector4i := Right;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Evaluate (Vector4i_ADD_Vector4i, Thin.GDEXTENSION_VARIANT_OP_ADD,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "+";

   Vector4i_SUBTRACT_Vector4i : Runtime.Operator_Cache;

   function "-" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Godot.Vector4i := Right;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Evaluate (Vector4i_SUBTRACT_Vector4i, Thin.GDEXTENSION_VARIANT_OP_SUBTRACT,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "-";

   Vector4i_MULTIPLY_Vector4i : Runtime.Operator_Cache;

   function "*" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Godot.Vector4i := Right;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Evaluate (Vector4i_MULTIPLY_Vector4i, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Vector4i_DIVIDE_Vector4i : Runtime.Operator_Cache;

   function "/" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Godot.Vector4i := Right;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Evaluate (Vector4i_DIVIDE_Vector4i, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Vector4i_MODULE_Vector4i : Runtime.Operator_Cache;

   function "rem" (Left : Godot.Vector4i; Right : Godot.Vector4i) return Godot.Vector4i is
      Left_Argument : aliased constant Godot.Vector4i := Left;
      Right_Argument : aliased constant Godot.Vector4i := Right;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Evaluate (Vector4i_MODULE_Vector4i, Thin.GDEXTENSION_VARIANT_OP_MODULE,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "rem";

   Plane_Constructor_2 : Runtime.Constructor_Cache;

   function To_Plane (Normal : Godot.Vector3) return Godot.Plane is
      Normal_Argument : aliased constant Godot.Vector3 := Normal;
   begin
      return Result : Godot.Plane do
         Runtime.Construct (Plane_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, 2, Result'Address,
            [Normal_Argument'Address]);
      end return;
   end To_Plane;

   Plane_Constructor_4 : Runtime.Constructor_Cache;

   function To_Plane (Normal : Godot.Vector3; Point : Godot.Vector3) return Godot.Plane is
      Normal_Argument : aliased constant Godot.Vector3 := Normal;
      Point_Argument : aliased constant Godot.Vector3 := Point;
   begin
      return Result : Godot.Plane do
         Runtime.Construct (Plane_Constructor_4, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, 4, Result'Address,
            [Normal_Argument'Address, Point_Argument'Address]);
      end return;
   end To_Plane;

   Plane_Constructor_5 : Runtime.Constructor_Cache;

   function To_Plane
     (Point_1 : Godot.Vector3;
      Point_2 : Godot.Vector3;
      Point_3 : Godot.Vector3) return Godot.Plane is
      Point_1_Argument : aliased constant Godot.Vector3 := Point_1;
      Point_2_Argument : aliased constant Godot.Vector3 := Point_2;
      Point_3_Argument : aliased constant Godot.Vector3 := Point_3;
   begin
      return Result : Godot.Plane do
         Runtime.Construct (Plane_Constructor_5, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, 5, Result'Address,
            [Point_1_Argument'Address, Point_2_Argument'Address, Point_3_Argument'Address]);
      end return;
   end To_Plane;

   Plane_Constructor_6 : Runtime.Constructor_Cache;

   function To_Plane
     (A : Long_Float;
      B : Long_Float;
      C : Long_Float;
      D : Long_Float) return Godot.Plane is
      A_Argument : aliased constant Long_Float := A;
      B_Argument : aliased constant Long_Float := B;
      C_Argument : aliased constant Long_Float := C;
      D_Argument : aliased constant Long_Float := D;
   begin
      return Result : Godot.Plane do
         Runtime.Construct (Plane_Constructor_6, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, 6, Result'Address,
            [A_Argument'Address, B_Argument'Address, C_Argument'Address, D_Argument'Address]);
      end return;
   end To_Plane;

   Plane_Normalized_Method : Runtime.Builtin_Method_Cache;

   function Normalized (Self : Godot.Plane) return Godot.Plane is
      Result : aliased Godot.Plane;
   begin
      Runtime.Call_Builtin (Plane_Normalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, "normalized", 1051796340,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Normalized;

   Plane_Get_Center_Method : Runtime.Builtin_Method_Cache;

   function Get_Center (Self : Godot.Plane) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Plane_Get_Center_Method, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, "get_center", 1776574132,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Center;

   Plane_Is_Equal_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Equal_Approx (Self : Godot.Plane; To_Plane : Godot.Plane) return Boolean is
      To_Plane_Argument : aliased constant Godot.Plane := To_Plane;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Plane_Is_Equal_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, "is_equal_approx",
         1150170233, Self'Address, [To_Plane_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Equal_Approx;

   Plane_Is_Finite_Method : Runtime.Builtin_Method_Cache;

   function Is_Finite (Self : Godot.Plane) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Plane_Is_Finite_Method, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, "is_finite", 3918633141,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Finite;

   Plane_Is_Point_Over_Method : Runtime.Builtin_Method_Cache;

   function Is_Point_Over (Self : Godot.Plane; Point : Godot.Vector3) return Boolean is
      Point_Argument : aliased constant Godot.Vector3 := Point;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Plane_Is_Point_Over_Method, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, "is_point_over",
         1749054343, Self'Address, [Point_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Point_Over;

   Plane_Distance_To_Method : Runtime.Builtin_Method_Cache;

   function Distance_To (Self : Godot.Plane; Point : Godot.Vector3) return Long_Float is
      Point_Argument : aliased constant Godot.Vector3 := Point;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Plane_Distance_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, "distance_to", 1047977935,
         Self'Address, [Point_Argument'Address], Result'Address);
      return Result;
   end Distance_To;

   Plane_Has_Point_Method : Runtime.Builtin_Method_Cache;

   function Has_Point
     (Self      : Godot.Plane;
      Point     : Godot.Vector3;
      Tolerance : Long_Float := 1.0E-5) return Boolean is
      Point_Argument : aliased constant Godot.Vector3 := Point;
      Tolerance_Argument : aliased constant Long_Float := Tolerance;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Plane_Has_Point_Method, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, "has_point", 1258189072,
         Self'Address, [Point_Argument'Address, Tolerance_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Point;

   Plane_Project_Method : Runtime.Builtin_Method_Cache;

   function Project (Self : Godot.Plane; Point : Godot.Vector3) return Godot.Vector3 is
      Point_Argument : aliased constant Godot.Vector3 := Point;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Plane_Project_Method, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, "project", 2923479887,
         Self'Address, [Point_Argument'Address], Result'Address);
      return Result;
   end Project;

   Plane_Intersect_3_Method : Runtime.Builtin_Method_Cache;

   function Intersect_3
     (Self : Godot.Plane;
      B    : Godot.Plane;
      C    : Godot.Plane) return Godot.Variant is
      B_Argument : aliased constant Godot.Plane := B;
      C_Argument : aliased constant Godot.Plane := C;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (Plane_Intersect_3_Method, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, "intersect_3", 2012052692,
         Self'Address, [B_Argument'Address, C_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Intersect_3;

   Plane_Intersects_Ray_Method : Runtime.Builtin_Method_Cache;

   function Intersects_Ray
     (Self : Godot.Plane;
      From : Godot.Vector3;
      Dir  : Godot.Vector3) return Godot.Variant is
      From_Argument : aliased constant Godot.Vector3 := From;
      Dir_Argument : aliased constant Godot.Vector3 := Dir;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (Plane_Intersects_Ray_Method, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, "intersects_ray",
         2048133369, Self'Address, [From_Argument'Address, Dir_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Intersects_Ray;

   Plane_Intersects_Segment_Method : Runtime.Builtin_Method_Cache;

   function Intersects_Segment
     (Self : Godot.Plane;
      From : Godot.Vector3;
      To   : Godot.Vector3) return Godot.Variant is
      From_Argument : aliased constant Godot.Vector3 := From;
      To_Argument : aliased constant Godot.Vector3 := To;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (Plane_Intersects_Segment_Method, Thin.GDEXTENSION_VARIANT_TYPE_PLANE,
         "intersects_segment", 2048133369, Self'Address, [From_Argument'Address, To_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Intersects_Segment;

   Plane_NEGATE_Unary : Runtime.Operator_Cache;

   function "-" (Left : Godot.Plane) return Godot.Plane is
      Left_Argument : aliased constant Godot.Plane := Left;
      Result : aliased Godot.Plane;
   begin
      Runtime.Evaluate (Plane_NEGATE_Unary, Thin.GDEXTENSION_VARIANT_OP_NEGATE, Thin.GDEXTENSION_VARIANT_TYPE_PLANE,
         Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address, System.Null_Address, Result'Address);
      return Result;
   end "-";

   Plane_POSITIVE_Unary : Runtime.Operator_Cache;

   function "+" (Left : Godot.Plane) return Godot.Plane is
      Left_Argument : aliased constant Godot.Plane := Left;
      Result : aliased Godot.Plane;
   begin
      Runtime.Evaluate (Plane_POSITIVE_Unary, Thin.GDEXTENSION_VARIANT_OP_POSITIVE,
         Thin.GDEXTENSION_VARIANT_TYPE_PLANE, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "+";

   Plane_MULTIPLY_Transform3D : Runtime.Operator_Cache;

   function "*" (Left : Godot.Plane; Right : Godot.Transform3D) return Godot.Plane is
      Left_Argument : aliased constant Godot.Plane := Left;
      Right_Argument : aliased constant Godot.Transform3D := Right;
      Result : aliased Godot.Plane;
   begin
      Runtime.Evaluate (Plane_MULTIPLY_Transform3D, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_PLANE, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Quaternion_Constructor_2 : Runtime.Constructor_Cache;

   function To_Quaternion (From : Godot.Basis) return Godot.Quaternion is
      From_Argument : aliased constant Godot.Basis := From;
   begin
      return Result : Godot.Quaternion do
         Runtime.Construct (Quaternion_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, 2, Result'Address,
            [From_Argument'Address]);
      end return;
   end To_Quaternion;

   Quaternion_Constructor_3 : Runtime.Constructor_Cache;

   function To_Quaternion (Axis : Godot.Vector3; Angle : Long_Float) return Godot.Quaternion is
      Axis_Argument : aliased constant Godot.Vector3 := Axis;
      Angle_Argument : aliased constant Long_Float := Angle;
   begin
      return Result : Godot.Quaternion do
         Runtime.Construct (Quaternion_Constructor_3, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, 3, Result'Address,
            [Axis_Argument'Address, Angle_Argument'Address]);
      end return;
   end To_Quaternion;

   Quaternion_Constructor_4 : Runtime.Constructor_Cache;

   function To_Quaternion (Arc_From : Godot.Vector3; Arc_To : Godot.Vector3) return Godot.Quaternion is
      Arc_From_Argument : aliased constant Godot.Vector3 := Arc_From;
      Arc_To_Argument : aliased constant Godot.Vector3 := Arc_To;
   begin
      return Result : Godot.Quaternion do
         Runtime.Construct (Quaternion_Constructor_4, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, 4, Result'Address,
            [Arc_From_Argument'Address, Arc_To_Argument'Address]);
      end return;
   end To_Quaternion;

   Quaternion_Length_Method : Runtime.Builtin_Method_Cache;

   function Length (Self : Godot.Quaternion) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Quaternion_Length_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "length", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Length;

   Quaternion_Length_Squared_Method : Runtime.Builtin_Method_Cache;

   function Length_Squared (Self : Godot.Quaternion) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Quaternion_Length_Squared_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION,
         "length_squared", 466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Length_Squared;

   Quaternion_Normalized_Method : Runtime.Builtin_Method_Cache;

   function Normalized (Self : Godot.Quaternion) return Godot.Quaternion is
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call_Builtin (Quaternion_Normalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "normalized",
         4274879941, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Normalized;

   Quaternion_Is_Normalized_Method : Runtime.Builtin_Method_Cache;

   function Is_Normalized (Self : Godot.Quaternion) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Quaternion_Is_Normalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION,
         "is_normalized", 3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Normalized;

   Quaternion_Is_Equal_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Equal_Approx (Self : Godot.Quaternion; To : Godot.Quaternion) return Boolean is
      To_Argument : aliased constant Godot.Quaternion := To;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Quaternion_Is_Equal_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION,
         "is_equal_approx", 1682156903, Self'Address, [To_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Equal_Approx;

   Quaternion_Is_Finite_Method : Runtime.Builtin_Method_Cache;

   function Is_Finite (Self : Godot.Quaternion) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Quaternion_Is_Finite_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "is_finite",
         3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Finite;

   Quaternion_Inverse_Method : Runtime.Builtin_Method_Cache;

   function Inverse (Self : Godot.Quaternion) return Godot.Quaternion is
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call_Builtin (Quaternion_Inverse_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "inverse",
         4274879941, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Inverse;

   Quaternion_Log_Method : Runtime.Builtin_Method_Cache;

   function Log (Self : Godot.Quaternion) return Godot.Quaternion is
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call_Builtin (Quaternion_Log_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "log", 4274879941,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Log;

   Quaternion_Exp_Method : Runtime.Builtin_Method_Cache;

   function Exp (Self : Godot.Quaternion) return Godot.Quaternion is
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call_Builtin (Quaternion_Exp_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "exp", 4274879941,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Exp;

   Quaternion_Angle_To_Method : Runtime.Builtin_Method_Cache;

   function Angle_To (Self : Godot.Quaternion; To : Godot.Quaternion) return Long_Float is
      To_Argument : aliased constant Godot.Quaternion := To;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Quaternion_Angle_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "angle_to",
         3244682419, Self'Address, [To_Argument'Address], Result'Address);
      return Result;
   end Angle_To;

   Quaternion_Dot_Method : Runtime.Builtin_Method_Cache;

   function Dot (Self : Godot.Quaternion; With_Value : Godot.Quaternion) return Long_Float is
      With_Value_Argument : aliased constant Godot.Quaternion := With_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Quaternion_Dot_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "dot", 3244682419,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Dot;

   Quaternion_Slerp_Method : Runtime.Builtin_Method_Cache;

   function Slerp
     (Self   : Godot.Quaternion;
      To     : Godot.Quaternion;
      Weight : Long_Float) return Godot.Quaternion is
      To_Argument : aliased constant Godot.Quaternion := To;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call_Builtin (Quaternion_Slerp_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "slerp", 1773590316,
         Self'Address, [To_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Slerp;

   Quaternion_Slerpni_Method : Runtime.Builtin_Method_Cache;

   function Slerpni
     (Self   : Godot.Quaternion;
      To     : Godot.Quaternion;
      Weight : Long_Float) return Godot.Quaternion is
      To_Argument : aliased constant Godot.Quaternion := To;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call_Builtin (Quaternion_Slerpni_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "slerpni",
         1773590316, Self'Address, [To_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Slerpni;

   Quaternion_Spherical_Cubic_Interpolate_Method : Runtime.Builtin_Method_Cache;

   function Spherical_Cubic_Interpolate
     (Self   : Godot.Quaternion;
      B      : Godot.Quaternion;
      Pre_A  : Godot.Quaternion;
      Post_B : Godot.Quaternion;
      Weight : Long_Float) return Godot.Quaternion is
      B_Argument : aliased constant Godot.Quaternion := B;
      Pre_A_Argument : aliased constant Godot.Quaternion := Pre_A;
      Post_B_Argument : aliased constant Godot.Quaternion := Post_B;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call_Builtin (Quaternion_Spherical_Cubic_Interpolate_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION,
         "spherical_cubic_interpolate", 2150967576, Self'Address, [B_Argument'Address, Pre_A_Argument'Address,
         Post_B_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Spherical_Cubic_Interpolate;

   Quaternion_Spherical_Cubic_Interpolate_In_Time_Method : Runtime.Builtin_Method_Cache;

   function Spherical_Cubic_Interpolate_In_Time
     (Self     : Godot.Quaternion;
      B        : Godot.Quaternion;
      Pre_A    : Godot.Quaternion;
      Post_B   : Godot.Quaternion;
      Weight   : Long_Float;
      B_T      : Long_Float;
      Pre_A_T  : Long_Float;
      Post_B_T : Long_Float) return Godot.Quaternion is
      B_Argument : aliased constant Godot.Quaternion := B;
      Pre_A_Argument : aliased constant Godot.Quaternion := Pre_A;
      Post_B_Argument : aliased constant Godot.Quaternion := Post_B;
      Weight_Argument : aliased constant Long_Float := Weight;
      B_T_Argument : aliased constant Long_Float := B_T;
      Pre_A_T_Argument : aliased constant Long_Float := Pre_A_T;
      Post_B_T_Argument : aliased constant Long_Float := Post_B_T;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call_Builtin (Quaternion_Spherical_Cubic_Interpolate_In_Time_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "spherical_cubic_interpolate_in_time", 1436023539, Self'Address,
         [B_Argument'Address, Pre_A_Argument'Address, Post_B_Argument'Address, Weight_Argument'Address,
         B_T_Argument'Address, Pre_A_T_Argument'Address, Post_B_T_Argument'Address], Result'Address);
      return Result;
   end Spherical_Cubic_Interpolate_In_Time;

   Quaternion_Get_Euler_Method : Runtime.Builtin_Method_Cache;

   function Get_Euler (Self : Godot.Quaternion; Order : Long_Long_Integer := 2) return Godot.Vector3 is
      Order_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Order);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Quaternion_Get_Euler_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "get_euler",
         1394941017, Self'Address, [Order_Argument'Address], Result'Address);
      return Result;
   end Get_Euler;

   Quaternion_From_Euler_Method : Runtime.Builtin_Method_Cache;

   function From_Euler (Euler : Godot.Vector3) return Godot.Quaternion is
      Euler_Argument : aliased constant Godot.Vector3 := Euler;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call_Builtin (Quaternion_From_Euler_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "from_euler",
         4053467903, System.Null_Address, [Euler_Argument'Address], Result'Address);
      return Result;
   end From_Euler;

   Quaternion_Get_Axis_Method : Runtime.Builtin_Method_Cache;

   function Get_Axis (Self : Godot.Quaternion) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Quaternion_Get_Axis_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "get_axis",
         1776574132, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Axis;

   Quaternion_Get_Angle_Method : Runtime.Builtin_Method_Cache;

   function Get_Angle (Self : Godot.Quaternion) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Quaternion_Get_Angle_Method, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, "get_angle",
         466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Angle;

   Quaternion_NEGATE_Unary : Runtime.Operator_Cache;

   function "-" (Left : Godot.Quaternion) return Godot.Quaternion is
      Left_Argument : aliased constant Godot.Quaternion := Left;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Evaluate (Quaternion_NEGATE_Unary, Thin.GDEXTENSION_VARIANT_OP_NEGATE,
         Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "-";

   Quaternion_POSITIVE_Unary : Runtime.Operator_Cache;

   function "+" (Left : Godot.Quaternion) return Godot.Quaternion is
      Left_Argument : aliased constant Godot.Quaternion := Left;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Evaluate (Quaternion_POSITIVE_Unary, Thin.GDEXTENSION_VARIANT_OP_POSITIVE,
         Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "+";

   Quaternion_MULTIPLY_int : Runtime.Operator_Cache;

   function "*" (Left : Godot.Quaternion; Right : Long_Long_Integer) return Godot.Quaternion is
      Left_Argument : aliased constant Godot.Quaternion := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Evaluate (Quaternion_MULTIPLY_int, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Quaternion_DIVIDE_int : Runtime.Operator_Cache;

   function "/" (Left : Godot.Quaternion; Right : Long_Long_Integer) return Godot.Quaternion is
      Left_Argument : aliased constant Godot.Quaternion := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Evaluate (Quaternion_DIVIDE_int, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Quaternion_MULTIPLY_float : Runtime.Operator_Cache;

   function "*" (Left : Godot.Quaternion; Right : Long_Float) return Godot.Quaternion is
      Left_Argument : aliased constant Godot.Quaternion := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Evaluate (Quaternion_MULTIPLY_float, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Quaternion_DIVIDE_float : Runtime.Operator_Cache;

   function "/" (Left : Godot.Quaternion; Right : Long_Float) return Godot.Quaternion is
      Left_Argument : aliased constant Godot.Quaternion := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Evaluate (Quaternion_DIVIDE_float, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Quaternion_MULTIPLY_Vector3 : Runtime.Operator_Cache;

   function "*" (Left : Godot.Quaternion; Right : Godot.Vector3) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Quaternion := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Quaternion_MULTIPLY_Vector3, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Quaternion_ADD_Quaternion : Runtime.Operator_Cache;

   function "+" (Left : Godot.Quaternion; Right : Godot.Quaternion) return Godot.Quaternion is
      Left_Argument : aliased constant Godot.Quaternion := Left;
      Right_Argument : aliased constant Godot.Quaternion := Right;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Evaluate (Quaternion_ADD_Quaternion, Thin.GDEXTENSION_VARIANT_OP_ADD,
         Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "+";

   Quaternion_SUBTRACT_Quaternion : Runtime.Operator_Cache;

   function "-" (Left : Godot.Quaternion; Right : Godot.Quaternion) return Godot.Quaternion is
      Left_Argument : aliased constant Godot.Quaternion := Left;
      Right_Argument : aliased constant Godot.Quaternion := Right;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Evaluate (Quaternion_SUBTRACT_Quaternion, Thin.GDEXTENSION_VARIANT_OP_SUBTRACT,
         Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "-";

   Quaternion_MULTIPLY_Quaternion : Runtime.Operator_Cache;

   function "*" (Left : Godot.Quaternion; Right : Godot.Quaternion) return Godot.Quaternion is
      Left_Argument : aliased constant Godot.Quaternion := Left;
      Right_Argument : aliased constant Godot.Quaternion := Right;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Evaluate (Quaternion_MULTIPLY_Quaternion, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   AABB_Abs_Value_Method : Runtime.Builtin_Method_Cache;

   function Abs_Value (Self : Godot.AABB) return Godot.AABB is
      Result : aliased Godot.AABB;
   begin
      Runtime.Call_Builtin (AABB_Abs_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB, "abs", 1576868580,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Abs_Value;

   AABB_Get_Center_Method : Runtime.Builtin_Method_Cache;

   function Get_Center (Self : Godot.AABB) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (AABB_Get_Center_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB, "get_center", 1776574132,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Center;

   AABB_Get_Volume_Method : Runtime.Builtin_Method_Cache;

   function Get_Volume (Self : Godot.AABB) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (AABB_Get_Volume_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB, "get_volume", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Volume;

   AABB_Has_Volume_Method : Runtime.Builtin_Method_Cache;

   function Has_Volume (Self : Godot.AABB) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (AABB_Has_Volume_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB, "has_volume", 3918633141,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Volume;

   AABB_Has_Surface_Method : Runtime.Builtin_Method_Cache;

   function Has_Surface (Self : Godot.AABB) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (AABB_Has_Surface_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB, "has_surface", 3918633141,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Surface;

   AABB_Has_Point_Method : Runtime.Builtin_Method_Cache;

   function Has_Point (Self : Godot.AABB; Point : Godot.Vector3) return Boolean is
      Point_Argument : aliased constant Godot.Vector3 := Point;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (AABB_Has_Point_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB, "has_point", 1749054343,
         Self'Address, [Point_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Point;

   AABB_Is_Equal_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Equal_Approx (Self : Godot.AABB; Aabb_Value : Godot.AABB) return Boolean is
      Aabb_Value_Argument : aliased constant Godot.AABB := Aabb_Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (AABB_Is_Equal_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB, "is_equal_approx",
         299946684, Self'Address, [Aabb_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Equal_Approx;

   AABB_Is_Finite_Method : Runtime.Builtin_Method_Cache;

   function Is_Finite (Self : Godot.AABB) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (AABB_Is_Finite_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB, "is_finite", 3918633141,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Finite;

   AABB_Intersects_Method : Runtime.Builtin_Method_Cache;

   function Intersects (Self : Godot.AABB; With_Value : Godot.AABB) return Boolean is
      With_Value_Argument : aliased constant Godot.AABB := With_Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (AABB_Intersects_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB, "intersects", 299946684,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Intersects;

   AABB_Encloses_Method : Runtime.Builtin_Method_Cache;

   function Encloses (Self : Godot.AABB; With_Value : Godot.AABB) return Boolean is
      With_Value_Argument : aliased constant Godot.AABB := With_Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (AABB_Encloses_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB, "encloses", 299946684,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Encloses;

   AABB_Intersects_Plane_Method : Runtime.Builtin_Method_Cache;

   function Intersects_Plane (Self : Godot.AABB; Plane_Value : Godot.Plane) return Boolean is
      Plane_Value_Argument : aliased constant Godot.Plane := Plane_Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (AABB_Intersects_Plane_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB, "intersects_plane",
         1150170233, Self'Address, [Plane_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Intersects_Plane;

   AABB_Intersection_Method : Runtime.Builtin_Method_Cache;

   function Intersection (Self : Godot.AABB; With_Value : Godot.AABB) return Godot.AABB is
      With_Value_Argument : aliased constant Godot.AABB := With_Value;
      Result : aliased Godot.AABB;
   begin
      Runtime.Call_Builtin (AABB_Intersection_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB, "intersection", 1271470306,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Intersection;

   AABB_Merge_Method : Runtime.Builtin_Method_Cache;

   function Merge (Self : Godot.AABB; With_Value : Godot.AABB) return Godot.AABB is
      With_Value_Argument : aliased constant Godot.AABB := With_Value;
      Result : aliased Godot.AABB;
   begin
      Runtime.Call_Builtin (AABB_Merge_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB, "merge", 1271470306, Self'Address,
         [With_Value_Argument'Address], Result'Address);
      return Result;
   end Merge;

   AABB_Expand_Method : Runtime.Builtin_Method_Cache;

   function Expand (Self : Godot.AABB; To_Point : Godot.Vector3) return Godot.AABB is
      To_Point_Argument : aliased constant Godot.Vector3 := To_Point;
      Result : aliased Godot.AABB;
   begin
      Runtime.Call_Builtin (AABB_Expand_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB, "expand", 2851643018,
         Self'Address, [To_Point_Argument'Address], Result'Address);
      return Result;
   end Expand;

   AABB_Grow_Method : Runtime.Builtin_Method_Cache;

   function Grow (Self : Godot.AABB; By : Long_Float) return Godot.AABB is
      By_Argument : aliased constant Long_Float := By;
      Result : aliased Godot.AABB;
   begin
      Runtime.Call_Builtin (AABB_Grow_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB, "grow", 239217291, Self'Address,
         [By_Argument'Address], Result'Address);
      return Result;
   end Grow;

   AABB_Get_Support_Method : Runtime.Builtin_Method_Cache;

   function Get_Support (Self : Godot.AABB; Direction : Godot.Vector3) return Godot.Vector3 is
      Direction_Argument : aliased constant Godot.Vector3 := Direction;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (AABB_Get_Support_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB, "get_support", 2923479887,
         Self'Address, [Direction_Argument'Address], Result'Address);
      return Result;
   end Get_Support;

   AABB_Get_Longest_Axis_Method : Runtime.Builtin_Method_Cache;

   function Get_Longest_Axis (Self : Godot.AABB) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (AABB_Get_Longest_Axis_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB, "get_longest_axis",
         1776574132, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Longest_Axis;

   AABB_Get_Longest_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Get_Longest_Axis_Index (Self : Godot.AABB) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (AABB_Get_Longest_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB,
         "get_longest_axis_index", 3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Longest_Axis_Index;

   AABB_Get_Longest_Axis_Size_Method : Runtime.Builtin_Method_Cache;

   function Get_Longest_Axis_Size (Self : Godot.AABB) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (AABB_Get_Longest_Axis_Size_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB,
         "get_longest_axis_size", 466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Longest_Axis_Size;

   AABB_Get_Shortest_Axis_Method : Runtime.Builtin_Method_Cache;

   function Get_Shortest_Axis (Self : Godot.AABB) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (AABB_Get_Shortest_Axis_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB, "get_shortest_axis",
         1776574132, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Shortest_Axis;

   AABB_Get_Shortest_Axis_Index_Method : Runtime.Builtin_Method_Cache;

   function Get_Shortest_Axis_Index (Self : Godot.AABB) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (AABB_Get_Shortest_Axis_Index_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB,
         "get_shortest_axis_index", 3173160232, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Shortest_Axis_Index;

   AABB_Get_Shortest_Axis_Size_Method : Runtime.Builtin_Method_Cache;

   function Get_Shortest_Axis_Size (Self : Godot.AABB) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (AABB_Get_Shortest_Axis_Size_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB,
         "get_shortest_axis_size", 466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Shortest_Axis_Size;

   AABB_Get_Endpoint_Method : Runtime.Builtin_Method_Cache;

   function Get_Endpoint (Self : Godot.AABB; Idx : Long_Long_Integer) return Godot.Vector3 is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (AABB_Get_Endpoint_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB, "get_endpoint", 1394941017,
         Self'Address, [Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Endpoint;

   AABB_Intersects_Segment_Method : Runtime.Builtin_Method_Cache;

   function Intersects_Segment
     (Self : Godot.AABB;
      From : Godot.Vector3;
      To   : Godot.Vector3) return Godot.Variant is
      From_Argument : aliased constant Godot.Vector3 := From;
      To_Argument : aliased constant Godot.Vector3 := To;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (AABB_Intersects_Segment_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB, "intersects_segment",
         2048133369, Self'Address, [From_Argument'Address, To_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Intersects_Segment;

   AABB_Intersects_Ray_Method : Runtime.Builtin_Method_Cache;

   function Intersects_Ray
     (Self : Godot.AABB;
      From : Godot.Vector3;
      Dir  : Godot.Vector3) return Godot.Variant is
      From_Argument : aliased constant Godot.Vector3 := From;
      Dir_Argument : aliased constant Godot.Vector3 := Dir;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (AABB_Intersects_Ray_Method, Thin.GDEXTENSION_VARIANT_TYPE_AABB, "intersects_ray",
         2048133369, Self'Address, [From_Argument'Address, Dir_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Intersects_Ray;

   AABB_MULTIPLY_Transform3D : Runtime.Operator_Cache;

   function "*" (Left : Godot.AABB; Right : Godot.Transform3D) return Godot.AABB is
      Left_Argument : aliased constant Godot.AABB := Left;
      Right_Argument : aliased constant Godot.Transform3D := Right;
      Result : aliased Godot.AABB;
   begin
      Runtime.Evaluate (AABB_MULTIPLY_Transform3D, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_AABB, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Basis_Constructor_2 : Runtime.Constructor_Cache;

   function To_Basis (From : Godot.Quaternion) return Godot.Basis is
      From_Argument : aliased constant Godot.Quaternion := From;
   begin
      return Result : Godot.Basis do
         Runtime.Construct (Basis_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, 2, Result'Address,
            [From_Argument'Address]);
      end return;
   end To_Basis;

   Basis_Constructor_3 : Runtime.Constructor_Cache;

   function To_Basis (Axis : Godot.Vector3; Angle : Long_Float) return Godot.Basis is
      Axis_Argument : aliased constant Godot.Vector3 := Axis;
      Angle_Argument : aliased constant Long_Float := Angle;
   begin
      return Result : Godot.Basis do
         Runtime.Construct (Basis_Constructor_3, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, 3, Result'Address,
            [Axis_Argument'Address, Angle_Argument'Address]);
      end return;
   end To_Basis;

   Basis_Inverse_Method : Runtime.Builtin_Method_Cache;

   function Inverse (Self : Godot.Basis) return Godot.Basis is
      Result : aliased Godot.Basis;
   begin
      Runtime.Call_Builtin (Basis_Inverse_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "inverse", 594669093,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Inverse;

   Basis_Transposed_Method : Runtime.Builtin_Method_Cache;

   function Transposed (Self : Godot.Basis) return Godot.Basis is
      Result : aliased Godot.Basis;
   begin
      Runtime.Call_Builtin (Basis_Transposed_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "transposed", 594669093,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Transposed;

   Basis_Orthonormalized_Method : Runtime.Builtin_Method_Cache;

   function Orthonormalized (Self : Godot.Basis) return Godot.Basis is
      Result : aliased Godot.Basis;
   begin
      Runtime.Call_Builtin (Basis_Orthonormalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "orthonormalized",
         594669093, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Orthonormalized;

   Basis_Determinant_Method : Runtime.Builtin_Method_Cache;

   function Determinant (Self : Godot.Basis) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Basis_Determinant_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "determinant", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Determinant;

   Basis_Rotated_Method : Runtime.Builtin_Method_Cache;

   function Rotated
     (Self  : Godot.Basis;
      Axis  : Godot.Vector3;
      Angle : Long_Float) return Godot.Basis is
      Axis_Argument : aliased constant Godot.Vector3 := Axis;
      Angle_Argument : aliased constant Long_Float := Angle;
      Result : aliased Godot.Basis;
   begin
      Runtime.Call_Builtin (Basis_Rotated_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "rotated", 1998708965,
         Self'Address, [Axis_Argument'Address, Angle_Argument'Address], Result'Address);
      return Result;
   end Rotated;

   Basis_Scaled_Method : Runtime.Builtin_Method_Cache;

   function Scaled (Self : Godot.Basis; Scale : Godot.Vector3) return Godot.Basis is
      Scale_Argument : aliased constant Godot.Vector3 := Scale;
      Result : aliased Godot.Basis;
   begin
      Runtime.Call_Builtin (Basis_Scaled_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "scaled", 3934786792,
         Self'Address, [Scale_Argument'Address], Result'Address);
      return Result;
   end Scaled;

   Basis_Scaled_Local_Method : Runtime.Builtin_Method_Cache;

   function Scaled_Local (Self : Godot.Basis; Scale : Godot.Vector3) return Godot.Basis is
      Scale_Argument : aliased constant Godot.Vector3 := Scale;
      Result : aliased Godot.Basis;
   begin
      Runtime.Call_Builtin (Basis_Scaled_Local_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "scaled_local",
         3934786792, Self'Address, [Scale_Argument'Address], Result'Address);
      return Result;
   end Scaled_Local;

   Basis_Get_Scale_Method : Runtime.Builtin_Method_Cache;

   function Get_Scale (Self : Godot.Basis) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Basis_Get_Scale_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "get_scale", 1776574132,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Scale;

   Basis_Get_Euler_Method : Runtime.Builtin_Method_Cache;

   function Get_Euler (Self : Godot.Basis; Order : Long_Long_Integer := 2) return Godot.Vector3 is
      Order_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Order);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (Basis_Get_Euler_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "get_euler", 1394941017,
         Self'Address, [Order_Argument'Address], Result'Address);
      return Result;
   end Get_Euler;

   Basis_Tdotx_Method : Runtime.Builtin_Method_Cache;

   function Tdotx (Self : Godot.Basis; With_Value : Godot.Vector3) return Long_Float is
      With_Value_Argument : aliased constant Godot.Vector3 := With_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Basis_Tdotx_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "tdotx", 1047977935,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Tdotx;

   Basis_Tdoty_Method : Runtime.Builtin_Method_Cache;

   function Tdoty (Self : Godot.Basis; With_Value : Godot.Vector3) return Long_Float is
      With_Value_Argument : aliased constant Godot.Vector3 := With_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Basis_Tdoty_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "tdoty", 1047977935,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Tdoty;

   Basis_Tdotz_Method : Runtime.Builtin_Method_Cache;

   function Tdotz (Self : Godot.Basis; With_Value : Godot.Vector3) return Long_Float is
      With_Value_Argument : aliased constant Godot.Vector3 := With_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Basis_Tdotz_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "tdotz", 1047977935,
         Self'Address, [With_Value_Argument'Address], Result'Address);
      return Result;
   end Tdotz;

   Basis_Slerp_Method : Runtime.Builtin_Method_Cache;

   function Slerp
     (Self   : Godot.Basis;
      To     : Godot.Basis;
      Weight : Long_Float) return Godot.Basis is
      To_Argument : aliased constant Godot.Basis := To;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Basis;
   begin
      Runtime.Call_Builtin (Basis_Slerp_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "slerp", 3118673011,
         Self'Address, [To_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Slerp;

   Basis_Is_Conformal_Method : Runtime.Builtin_Method_Cache;

   function Is_Conformal (Self : Godot.Basis) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Basis_Is_Conformal_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "is_conformal",
         3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Conformal;

   Basis_Is_Equal_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Equal_Approx (Self : Godot.Basis; B : Godot.Basis) return Boolean is
      B_Argument : aliased constant Godot.Basis := B;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Basis_Is_Equal_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "is_equal_approx",
         3165333982, Self'Address, [B_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Equal_Approx;

   Basis_Is_Finite_Method : Runtime.Builtin_Method_Cache;

   function Is_Finite (Self : Godot.Basis) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Basis_Is_Finite_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "is_finite", 3918633141,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Finite;

   Basis_Is_Orthonormal_Method : Runtime.Builtin_Method_Cache;

   function Is_Orthonormal (Self : Godot.Basis) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Basis_Is_Orthonormal_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "is_orthonormal",
         3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Orthonormal;

   Basis_Get_Rotation_Quaternion_Method : Runtime.Builtin_Method_Cache;

   function Get_Rotation_Quaternion (Self : Godot.Basis) return Godot.Quaternion is
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call_Builtin (Basis_Get_Rotation_Quaternion_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS,
         "get_rotation_quaternion", 4274879941, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Rotation_Quaternion;

   Basis_Looking_At_Method : Runtime.Builtin_Method_Cache;

   function Looking_At
     (Target          : Godot.Vector3;
      Up              : Godot.Vector3 := Godot.Vector3'(0.0, 1.0, 0.0);
      Use_Model_Front : Boolean := False) return Godot.Basis is
      Target_Argument : aliased constant Godot.Vector3 := Target;
      Up_Argument : aliased constant Godot.Vector3 := Up;
      Use_Model_Front_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Model_Front);
      Result : aliased Godot.Basis;
   begin
      Runtime.Call_Builtin (Basis_Looking_At_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "looking_at", 3728732505,
         System.Null_Address, [Target_Argument'Address, Up_Argument'Address, Use_Model_Front_Argument'Address],
         Result'Address);
      return Result;
   end Looking_At;

   Basis_From_Scale_Method : Runtime.Builtin_Method_Cache;

   function From_Scale (Scale : Godot.Vector3) return Godot.Basis is
      Scale_Argument : aliased constant Godot.Vector3 := Scale;
      Result : aliased Godot.Basis;
   begin
      Runtime.Call_Builtin (Basis_From_Scale_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "from_scale", 3703240166,
         System.Null_Address, [Scale_Argument'Address], Result'Address);
      return Result;
   end From_Scale;

   Basis_From_Euler_Method : Runtime.Builtin_Method_Cache;

   function From_Euler (Euler : Godot.Vector3; Order : Long_Long_Integer := 2) return Godot.Basis is
      Euler_Argument : aliased constant Godot.Vector3 := Euler;
      Order_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Order);
      Result : aliased Godot.Basis;
   begin
      Runtime.Call_Builtin (Basis_From_Euler_Method, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, "from_euler", 2802321791,
         System.Null_Address, [Euler_Argument'Address, Order_Argument'Address], Result'Address);
      return Result;
   end From_Euler;

   Basis_MULTIPLY_int : Runtime.Operator_Cache;

   function "*" (Left : Godot.Basis; Right : Long_Long_Integer) return Godot.Basis is
      Left_Argument : aliased constant Godot.Basis := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Basis;
   begin
      Runtime.Evaluate (Basis_MULTIPLY_int, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY, Thin.GDEXTENSION_VARIANT_TYPE_BASIS,
         Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Basis_DIVIDE_int : Runtime.Operator_Cache;

   function "/" (Left : Godot.Basis; Right : Long_Long_Integer) return Godot.Basis is
      Left_Argument : aliased constant Godot.Basis := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Basis;
   begin
      Runtime.Evaluate (Basis_DIVIDE_int, Thin.GDEXTENSION_VARIANT_OP_DIVIDE, Thin.GDEXTENSION_VARIANT_TYPE_BASIS,
         Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Basis_MULTIPLY_float : Runtime.Operator_Cache;

   function "*" (Left : Godot.Basis; Right : Long_Float) return Godot.Basis is
      Left_Argument : aliased constant Godot.Basis := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Basis;
   begin
      Runtime.Evaluate (Basis_MULTIPLY_float, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_BASIS, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Basis_DIVIDE_float : Runtime.Operator_Cache;

   function "/" (Left : Godot.Basis; Right : Long_Float) return Godot.Basis is
      Left_Argument : aliased constant Godot.Basis := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Basis;
   begin
      Runtime.Evaluate (Basis_DIVIDE_float, Thin.GDEXTENSION_VARIANT_OP_DIVIDE, Thin.GDEXTENSION_VARIANT_TYPE_BASIS,
         Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Basis_MULTIPLY_Vector3 : Runtime.Operator_Cache;

   function "*" (Left : Godot.Basis; Right : Godot.Vector3) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Basis := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Basis_MULTIPLY_Vector3, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_BASIS, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Basis_MULTIPLY_Basis : Runtime.Operator_Cache;

   function "*" (Left : Godot.Basis; Right : Godot.Basis) return Godot.Basis is
      Left_Argument : aliased constant Godot.Basis := Left;
      Right_Argument : aliased constant Godot.Basis := Right;
      Result : aliased Godot.Basis;
   begin
      Runtime.Evaluate (Basis_MULTIPLY_Basis, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_BASIS, Thin.GDEXTENSION_VARIANT_TYPE_BASIS, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Transform3D_Constructor_3 : Runtime.Constructor_Cache;

   function To_Transform3D
     (X_Axis : Godot.Vector3;
      Y_Axis : Godot.Vector3;
      Z_Axis : Godot.Vector3;
      Origin : Godot.Vector3) return Godot.Transform3D is
      X_Axis_Argument : aliased constant Godot.Vector3 := X_Axis;
      Y_Axis_Argument : aliased constant Godot.Vector3 := Y_Axis;
      Z_Axis_Argument : aliased constant Godot.Vector3 := Z_Axis;
      Origin_Argument : aliased constant Godot.Vector3 := Origin;
   begin
      return Result : Godot.Transform3D do
         Runtime.Construct (Transform3D_Constructor_3, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, 3, Result'Address,
            [X_Axis_Argument'Address, Y_Axis_Argument'Address, Z_Axis_Argument'Address, Origin_Argument'Address]);
      end return;
   end To_Transform3D;

   Transform3D_Constructor_4 : Runtime.Constructor_Cache;

   function To_Transform3D (From : Godot.Projection) return Godot.Transform3D is
      From_Argument : aliased constant Godot.Projection := From;
   begin
      return Result : Godot.Transform3D do
         Runtime.Construct (Transform3D_Constructor_4, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, 4, Result'Address,
            [From_Argument'Address]);
      end return;
   end To_Transform3D;

   Transform3D_Inverse_Method : Runtime.Builtin_Method_Cache;

   function Inverse (Self : Godot.Transform3D) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call_Builtin (Transform3D_Inverse_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, "inverse",
         3816817146, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Inverse;

   Transform3D_Affine_Inverse_Method : Runtime.Builtin_Method_Cache;

   function Affine_Inverse (Self : Godot.Transform3D) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call_Builtin (Transform3D_Affine_Inverse_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D,
         "affine_inverse", 3816817146, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Affine_Inverse;

   Transform3D_Orthonormalized_Method : Runtime.Builtin_Method_Cache;

   function Orthonormalized (Self : Godot.Transform3D) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call_Builtin (Transform3D_Orthonormalized_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D,
         "orthonormalized", 3816817146, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Orthonormalized;

   Transform3D_Rotated_Method : Runtime.Builtin_Method_Cache;

   function Rotated
     (Self  : Godot.Transform3D;
      Axis  : Godot.Vector3;
      Angle : Long_Float) return Godot.Transform3D is
      Axis_Argument : aliased constant Godot.Vector3 := Axis;
      Angle_Argument : aliased constant Long_Float := Angle;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call_Builtin (Transform3D_Rotated_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, "rotated",
         1563203923, Self'Address, [Axis_Argument'Address, Angle_Argument'Address], Result'Address);
      return Result;
   end Rotated;

   Transform3D_Rotated_Local_Method : Runtime.Builtin_Method_Cache;

   function Rotated_Local
     (Self  : Godot.Transform3D;
      Axis  : Godot.Vector3;
      Angle : Long_Float) return Godot.Transform3D is
      Axis_Argument : aliased constant Godot.Vector3 := Axis;
      Angle_Argument : aliased constant Long_Float := Angle;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call_Builtin (Transform3D_Rotated_Local_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D,
         "rotated_local", 1563203923, Self'Address, [Axis_Argument'Address, Angle_Argument'Address], Result'Address);
      return Result;
   end Rotated_Local;

   Transform3D_Scaled_Method : Runtime.Builtin_Method_Cache;

   function Scaled (Self : Godot.Transform3D; Scale : Godot.Vector3) return Godot.Transform3D is
      Scale_Argument : aliased constant Godot.Vector3 := Scale;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call_Builtin (Transform3D_Scaled_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, "scaled",
         1405596198, Self'Address, [Scale_Argument'Address], Result'Address);
      return Result;
   end Scaled;

   Transform3D_Scaled_Local_Method : Runtime.Builtin_Method_Cache;

   function Scaled_Local (Self : Godot.Transform3D; Scale : Godot.Vector3) return Godot.Transform3D is
      Scale_Argument : aliased constant Godot.Vector3 := Scale;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call_Builtin (Transform3D_Scaled_Local_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D,
         "scaled_local", 1405596198, Self'Address, [Scale_Argument'Address], Result'Address);
      return Result;
   end Scaled_Local;

   Transform3D_Translated_Method : Runtime.Builtin_Method_Cache;

   function Translated (Self : Godot.Transform3D; Offset : Godot.Vector3) return Godot.Transform3D is
      Offset_Argument : aliased constant Godot.Vector3 := Offset;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call_Builtin (Transform3D_Translated_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, "translated",
         1405596198, Self'Address, [Offset_Argument'Address], Result'Address);
      return Result;
   end Translated;

   Transform3D_Translated_Local_Method : Runtime.Builtin_Method_Cache;

   function Translated_Local (Self : Godot.Transform3D; Offset : Godot.Vector3) return Godot.Transform3D is
      Offset_Argument : aliased constant Godot.Vector3 := Offset;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call_Builtin (Transform3D_Translated_Local_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D,
         "translated_local", 1405596198, Self'Address, [Offset_Argument'Address], Result'Address);
      return Result;
   end Translated_Local;

   Transform3D_Looking_At_Method : Runtime.Builtin_Method_Cache;

   function Looking_At
     (Self            : Godot.Transform3D;
      Target          : Godot.Vector3;
      Up              : Godot.Vector3 := Godot.Vector3'(0.0, 1.0, 0.0);
      Use_Model_Front : Boolean := False) return Godot.Transform3D is
      Target_Argument : aliased constant Godot.Vector3 := Target;
      Up_Argument : aliased constant Godot.Vector3 := Up;
      Use_Model_Front_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Model_Front);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call_Builtin (Transform3D_Looking_At_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, "looking_at",
         90889270, Self'Address, [Target_Argument'Address, Up_Argument'Address, Use_Model_Front_Argument'Address],
         Result'Address);
      return Result;
   end Looking_At;

   Transform3D_Interpolate_With_Method : Runtime.Builtin_Method_Cache;

   function Interpolate_With
     (Self   : Godot.Transform3D;
      Xform  : Godot.Transform3D;
      Weight : Long_Float) return Godot.Transform3D is
      Xform_Argument : aliased constant Godot.Transform3D := Xform;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call_Builtin (Transform3D_Interpolate_With_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D,
         "interpolate_with", 1786453358, Self'Address, [Xform_Argument'Address, Weight_Argument'Address],
         Result'Address);
      return Result;
   end Interpolate_With;

   Transform3D_Is_Equal_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Equal_Approx (Self : Godot.Transform3D; Xform : Godot.Transform3D) return Boolean is
      Xform_Argument : aliased constant Godot.Transform3D := Xform;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Transform3D_Is_Equal_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D,
         "is_equal_approx", 696001652, Self'Address, [Xform_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Equal_Approx;

   Transform3D_Is_Finite_Method : Runtime.Builtin_Method_Cache;

   function Is_Finite (Self : Godot.Transform3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Transform3D_Is_Finite_Method, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, "is_finite",
         3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Finite;

   Transform3D_MULTIPLY_int : Runtime.Operator_Cache;

   function "*" (Left : Godot.Transform3D; Right : Long_Long_Integer) return Godot.Transform3D is
      Left_Argument : aliased constant Godot.Transform3D := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Evaluate (Transform3D_MULTIPLY_int, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Transform3D_DIVIDE_int : Runtime.Operator_Cache;

   function "/" (Left : Godot.Transform3D; Right : Long_Long_Integer) return Godot.Transform3D is
      Left_Argument : aliased constant Godot.Transform3D := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Evaluate (Transform3D_DIVIDE_int, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Transform3D_MULTIPLY_float : Runtime.Operator_Cache;

   function "*" (Left : Godot.Transform3D; Right : Long_Float) return Godot.Transform3D is
      Left_Argument : aliased constant Godot.Transform3D := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Evaluate (Transform3D_MULTIPLY_float, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Transform3D_DIVIDE_float : Runtime.Operator_Cache;

   function "/" (Left : Godot.Transform3D; Right : Long_Float) return Godot.Transform3D is
      Left_Argument : aliased constant Godot.Transform3D := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Evaluate (Transform3D_DIVIDE_float, Thin.GDEXTENSION_VARIANT_OP_DIVIDE,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Transform3D_MULTIPLY_Vector3 : Runtime.Operator_Cache;

   function "*" (Left : Godot.Transform3D; Right : Godot.Vector3) return Godot.Vector3 is
      Left_Argument : aliased constant Godot.Transform3D := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (Transform3D_MULTIPLY_Vector3, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Transform3D_MULTIPLY_Plane : Runtime.Operator_Cache;

   function "*" (Left : Godot.Transform3D; Right : Godot.Plane) return Godot.Plane is
      Left_Argument : aliased constant Godot.Transform3D := Left;
      Right_Argument : aliased constant Godot.Plane := Right;
      Result : aliased Godot.Plane;
   begin
      Runtime.Evaluate (Transform3D_MULTIPLY_Plane, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, Thin.GDEXTENSION_VARIANT_TYPE_PLANE, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Transform3D_MULTIPLY_AABB : Runtime.Operator_Cache;

   function "*" (Left : Godot.Transform3D; Right : Godot.AABB) return Godot.AABB is
      Left_Argument : aliased constant Godot.Transform3D := Left;
      Right_Argument : aliased constant Godot.AABB := Right;
      Result : aliased Godot.AABB;
   begin
      Runtime.Evaluate (Transform3D_MULTIPLY_AABB, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, Thin.GDEXTENSION_VARIANT_TYPE_AABB, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Transform3D_MULTIPLY_Transform3D : Runtime.Operator_Cache;

   function "*" (Left : Godot.Transform3D; Right : Godot.Transform3D) return Godot.Transform3D is
      Left_Argument : aliased constant Godot.Transform3D := Left;
      Right_Argument : aliased constant Godot.Transform3D := Right;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Evaluate (Transform3D_MULTIPLY_Transform3D, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Transform3D_MULTIPLY_PackedVector3Array : Runtime.Operator_Cache;

   function "*" (Left : Godot.Transform3D; Right : Godot.PackedVector3Array) return Godot.PackedVector3Array is
      Left_Argument : aliased constant Godot.Transform3D := Left;
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Evaluate (Transform3D_MULTIPLY_PackedVector3Array, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY,
         Left_Argument'Address, Right.Value.Native'Address, Result.Value.Native'Address);
      return Result;
   end "*";

   Projection_Constructor_2 : Runtime.Constructor_Cache;

   function To_Projection (From : Godot.Transform3D) return Godot.Projection is
      From_Argument : aliased constant Godot.Transform3D := From;
   begin
      return Result : Godot.Projection do
         Runtime.Construct (Projection_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION, 2, Result'Address,
            [From_Argument'Address]);
      end return;
   end To_Projection;

   Projection_Create_Depth_Correction_Method : Runtime.Builtin_Method_Cache;

   function Create_Depth_Correction (Flip_Y : Boolean) return Godot.Projection is
      Flip_Y_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Flip_Y);
      Result : aliased Godot.Projection;
   begin
      Runtime.Call_Builtin (Projection_Create_Depth_Correction_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION,
         "create_depth_correction", 1228516048, System.Null_Address, [Flip_Y_Argument'Address], Result'Address);
      return Result;
   end Create_Depth_Correction;

   Projection_Create_Light_Atlas_Rect_Method : Runtime.Builtin_Method_Cache;

   function Create_Light_Atlas_Rect (Rect : Godot.Rect2) return Godot.Projection is
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
      Result : aliased Godot.Projection;
   begin
      Runtime.Call_Builtin (Projection_Create_Light_Atlas_Rect_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION,
         "create_light_atlas_rect", 2654950662, System.Null_Address, [Rect_Argument'Address], Result'Address);
      return Result;
   end Create_Light_Atlas_Rect;

   Projection_Create_Perspective_Method : Runtime.Builtin_Method_Cache;

   function Create_Perspective
     (Fovy     : Long_Float;
      Aspect   : Long_Float;
      Z_Near   : Long_Float;
      Z_Far    : Long_Float;
      Flip_Fov : Boolean := False) return Godot.Projection is
      Fovy_Argument : aliased constant Long_Float := Fovy;
      Aspect_Argument : aliased constant Long_Float := Aspect;
      Z_Near_Argument : aliased constant Long_Float := Z_Near;
      Z_Far_Argument : aliased constant Long_Float := Z_Far;
      Flip_Fov_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Flip_Fov);
      Result : aliased Godot.Projection;
   begin
      Runtime.Call_Builtin (Projection_Create_Perspective_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION,
         "create_perspective", 390915442, System.Null_Address, [Fovy_Argument'Address, Aspect_Argument'Address,
         Z_Near_Argument'Address, Z_Far_Argument'Address, Flip_Fov_Argument'Address], Result'Address);
      return Result;
   end Create_Perspective;

   Projection_Create_Perspective_Hmd_Method : Runtime.Builtin_Method_Cache;

   function Create_Perspective_Hmd
     (Fovy             : Long_Float;
      Aspect           : Long_Float;
      Z_Near           : Long_Float;
      Z_Far            : Long_Float;
      Flip_Fov         : Boolean;
      Eye              : Long_Long_Integer;
      Intraocular_Dist : Long_Float;
      Convergence_Dist : Long_Float) return Godot.Projection is
      Fovy_Argument : aliased constant Long_Float := Fovy;
      Aspect_Argument : aliased constant Long_Float := Aspect;
      Z_Near_Argument : aliased constant Long_Float := Z_Near;
      Z_Far_Argument : aliased constant Long_Float := Z_Far;
      Flip_Fov_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Flip_Fov);
      Eye_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Eye);
      Intraocular_Dist_Argument : aliased constant Long_Float := Intraocular_Dist;
      Convergence_Dist_Argument : aliased constant Long_Float := Convergence_Dist;
      Result : aliased Godot.Projection;
   begin
      Runtime.Call_Builtin (Projection_Create_Perspective_Hmd_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION,
         "create_perspective_hmd", 2857674800, System.Null_Address, [Fovy_Argument'Address, Aspect_Argument'Address,
         Z_Near_Argument'Address, Z_Far_Argument'Address, Flip_Fov_Argument'Address, Eye_Argument'Address,
         Intraocular_Dist_Argument'Address, Convergence_Dist_Argument'Address], Result'Address);
      return Result;
   end Create_Perspective_Hmd;

   Projection_Create_For_Hmd_Method : Runtime.Builtin_Method_Cache;

   function Create_For_Hmd
     (Eye              : Long_Long_Integer;
      Aspect           : Long_Float;
      Intraocular_Dist : Long_Float;
      Display_Width    : Long_Float;
      Display_To_Lens  : Long_Float;
      Oversample       : Long_Float;
      Z_Near           : Long_Float;
      Z_Far            : Long_Float) return Godot.Projection is
      Eye_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Eye);
      Aspect_Argument : aliased constant Long_Float := Aspect;
      Intraocular_Dist_Argument : aliased constant Long_Float := Intraocular_Dist;
      Display_Width_Argument : aliased constant Long_Float := Display_Width;
      Display_To_Lens_Argument : aliased constant Long_Float := Display_To_Lens;
      Oversample_Argument : aliased constant Long_Float := Oversample;
      Z_Near_Argument : aliased constant Long_Float := Z_Near;
      Z_Far_Argument : aliased constant Long_Float := Z_Far;
      Result : aliased Godot.Projection;
   begin
      Runtime.Call_Builtin (Projection_Create_For_Hmd_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION,
         "create_for_hmd", 4184144994, System.Null_Address, [Eye_Argument'Address, Aspect_Argument'Address,
         Intraocular_Dist_Argument'Address, Display_Width_Argument'Address, Display_To_Lens_Argument'Address,
         Oversample_Argument'Address, Z_Near_Argument'Address, Z_Far_Argument'Address], Result'Address);
      return Result;
   end Create_For_Hmd;

   Projection_Create_Orthogonal_Method : Runtime.Builtin_Method_Cache;

   function Create_Orthogonal
     (Left   : Long_Float;
      Right  : Long_Float;
      Bottom : Long_Float;
      Top    : Long_Float;
      Z_Near : Long_Float;
      Z_Far  : Long_Float) return Godot.Projection is
      Left_Argument : aliased constant Long_Float := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Bottom_Argument : aliased constant Long_Float := Bottom;
      Top_Argument : aliased constant Long_Float := Top;
      Z_Near_Argument : aliased constant Long_Float := Z_Near;
      Z_Far_Argument : aliased constant Long_Float := Z_Far;
      Result : aliased Godot.Projection;
   begin
      Runtime.Call_Builtin (Projection_Create_Orthogonal_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION,
         "create_orthogonal", 3707929169, System.Null_Address, [Left_Argument'Address, Right_Argument'Address,
         Bottom_Argument'Address, Top_Argument'Address, Z_Near_Argument'Address, Z_Far_Argument'Address],
         Result'Address);
      return Result;
   end Create_Orthogonal;

   Projection_Create_Orthogonal_Aspect_Method : Runtime.Builtin_Method_Cache;

   function Create_Orthogonal_Aspect
     (Size     : Long_Float;
      Aspect   : Long_Float;
      Z_Near   : Long_Float;
      Z_Far    : Long_Float;
      Flip_Fov : Boolean := False) return Godot.Projection is
      Size_Argument : aliased constant Long_Float := Size;
      Aspect_Argument : aliased constant Long_Float := Aspect;
      Z_Near_Argument : aliased constant Long_Float := Z_Near;
      Z_Far_Argument : aliased constant Long_Float := Z_Far;
      Flip_Fov_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Flip_Fov);
      Result : aliased Godot.Projection;
   begin
      Runtime.Call_Builtin (Projection_Create_Orthogonal_Aspect_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION,
         "create_orthogonal_aspect", 390915442, System.Null_Address, [Size_Argument'Address, Aspect_Argument'Address,
         Z_Near_Argument'Address, Z_Far_Argument'Address, Flip_Fov_Argument'Address], Result'Address);
      return Result;
   end Create_Orthogonal_Aspect;

   Projection_Create_Frustum_Method : Runtime.Builtin_Method_Cache;

   function Create_Frustum
     (Left   : Long_Float;
      Right  : Long_Float;
      Bottom : Long_Float;
      Top    : Long_Float;
      Z_Near : Long_Float;
      Z_Far  : Long_Float) return Godot.Projection is
      Left_Argument : aliased constant Long_Float := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Bottom_Argument : aliased constant Long_Float := Bottom;
      Top_Argument : aliased constant Long_Float := Top;
      Z_Near_Argument : aliased constant Long_Float := Z_Near;
      Z_Far_Argument : aliased constant Long_Float := Z_Far;
      Result : aliased Godot.Projection;
   begin
      Runtime.Call_Builtin (Projection_Create_Frustum_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION,
         "create_frustum", 3707929169, System.Null_Address, [Left_Argument'Address, Right_Argument'Address,
         Bottom_Argument'Address, Top_Argument'Address, Z_Near_Argument'Address, Z_Far_Argument'Address],
         Result'Address);
      return Result;
   end Create_Frustum;

   Projection_Create_Frustum_Aspect_Method : Runtime.Builtin_Method_Cache;

   function Create_Frustum_Aspect
     (Size     : Long_Float;
      Aspect   : Long_Float;
      Offset   : Godot.Vector2;
      Z_Near   : Long_Float;
      Z_Far    : Long_Float;
      Flip_Fov : Boolean := False) return Godot.Projection is
      Size_Argument : aliased constant Long_Float := Size;
      Aspect_Argument : aliased constant Long_Float := Aspect;
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
      Z_Near_Argument : aliased constant Long_Float := Z_Near;
      Z_Far_Argument : aliased constant Long_Float := Z_Far;
      Flip_Fov_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Flip_Fov);
      Result : aliased Godot.Projection;
   begin
      Runtime.Call_Builtin (Projection_Create_Frustum_Aspect_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION,
         "create_frustum_aspect", 1535076251, System.Null_Address, [Size_Argument'Address, Aspect_Argument'Address,
         Offset_Argument'Address, Z_Near_Argument'Address, Z_Far_Argument'Address, Flip_Fov_Argument'Address],
         Result'Address);
      return Result;
   end Create_Frustum_Aspect;

   Projection_Create_Fit_Aabb_Method : Runtime.Builtin_Method_Cache;

   function Create_Fit_Aabb (Aabb_Value : Godot.AABB) return Godot.Projection is
      Aabb_Value_Argument : aliased constant Godot.AABB := Aabb_Value;
      Result : aliased Godot.Projection;
   begin
      Runtime.Call_Builtin (Projection_Create_Fit_Aabb_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION,
         "create_fit_aabb", 2264694907, System.Null_Address, [Aabb_Value_Argument'Address], Result'Address);
      return Result;
   end Create_Fit_Aabb;

   Projection_Determinant_Method : Runtime.Builtin_Method_Cache;

   function Determinant (Self : Godot.Projection) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Projection_Determinant_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION, "determinant",
         466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Determinant;

   Projection_Perspective_Znear_Adjusted_Method : Runtime.Builtin_Method_Cache;

   function Perspective_Znear_Adjusted (Self : Godot.Projection; New_Znear : Long_Float) return Godot.Projection is
      New_Znear_Argument : aliased constant Long_Float := New_Znear;
      Result : aliased Godot.Projection;
   begin
      Runtime.Call_Builtin (Projection_Perspective_Znear_Adjusted_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION,
         "perspective_znear_adjusted", 3584785443, Self'Address, [New_Znear_Argument'Address], Result'Address);
      return Result;
   end Perspective_Znear_Adjusted;

   Projection_Get_Projection_Plane_Method : Runtime.Builtin_Method_Cache;

   function Get_Projection_Plane (Self : Godot.Projection; Plane_Value : Long_Long_Integer) return Godot.Plane is
      Plane_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Plane_Value);
      Result : aliased Godot.Plane;
   begin
      Runtime.Call_Builtin (Projection_Get_Projection_Plane_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION,
         "get_projection_plane", 1551184160, Self'Address, [Plane_Value_Argument'Address], Result'Address);
      return Result;
   end Get_Projection_Plane;

   Projection_Flipped_Y_Method : Runtime.Builtin_Method_Cache;

   function Flipped_Y (Self : Godot.Projection) return Godot.Projection is
      Result : aliased Godot.Projection;
   begin
      Runtime.Call_Builtin (Projection_Flipped_Y_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION, "flipped_y",
         4212530932, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Flipped_Y;

   Projection_Jitter_Offseted_Method : Runtime.Builtin_Method_Cache;

   function Jitter_Offseted (Self : Godot.Projection; Offset : Godot.Vector2) return Godot.Projection is
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
      Result : aliased Godot.Projection;
   begin
      Runtime.Call_Builtin (Projection_Jitter_Offseted_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION,
         "jitter_offseted", 2448438599, Self'Address, [Offset_Argument'Address], Result'Address);
      return Result;
   end Jitter_Offseted;

   Projection_Get_Fovy_Method : Runtime.Builtin_Method_Cache;

   function Get_Fovy (Fovx : Long_Float; Aspect : Long_Float) return Long_Float is
      Fovx_Argument : aliased constant Long_Float := Fovx;
      Aspect_Argument : aliased constant Long_Float := Aspect;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Projection_Get_Fovy_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION, "get_fovy",
         3514207532, System.Null_Address, [Fovx_Argument'Address, Aspect_Argument'Address], Result'Address);
      return Result;
   end Get_Fovy;

   Projection_Get_Z_Far_Method : Runtime.Builtin_Method_Cache;

   function Get_Z_Far (Self : Godot.Projection) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Projection_Get_Z_Far_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION, "get_z_far",
         466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Z_Far;

   Projection_Get_Z_Near_Method : Runtime.Builtin_Method_Cache;

   function Get_Z_Near (Self : Godot.Projection) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Projection_Get_Z_Near_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION, "get_z_near",
         466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Z_Near;

   Projection_Get_Aspect_Method : Runtime.Builtin_Method_Cache;

   function Get_Aspect (Self : Godot.Projection) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Projection_Get_Aspect_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION, "get_aspect",
         466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Aspect;

   Projection_Get_Fov_Method : Runtime.Builtin_Method_Cache;

   function Get_Fov (Self : Godot.Projection) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Projection_Get_Fov_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION, "get_fov", 466405837,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Fov;

   Projection_Is_Orthogonal_Method : Runtime.Builtin_Method_Cache;

   function Is_Orthogonal (Self : Godot.Projection) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Projection_Is_Orthogonal_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION,
         "is_orthogonal", 3918633141, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Orthogonal;

   Projection_Get_Viewport_Half_Extents_Method : Runtime.Builtin_Method_Cache;

   function Get_Viewport_Half_Extents (Self : Godot.Projection) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Projection_Get_Viewport_Half_Extents_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION,
         "get_viewport_half_extents", 2428350749, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Viewport_Half_Extents;

   Projection_Get_Far_Plane_Half_Extents_Method : Runtime.Builtin_Method_Cache;

   function Get_Far_Plane_Half_Extents (Self : Godot.Projection) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (Projection_Get_Far_Plane_Half_Extents_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION,
         "get_far_plane_half_extents", 2428350749, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Far_Plane_Half_Extents;

   Projection_Inverse_Method : Runtime.Builtin_Method_Cache;

   function Inverse (Self : Godot.Projection) return Godot.Projection is
      Result : aliased Godot.Projection;
   begin
      Runtime.Call_Builtin (Projection_Inverse_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION, "inverse",
         4212530932, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Inverse;

   Projection_Get_Pixels_Per_Meter_Method : Runtime.Builtin_Method_Cache;

   function Get_Pixels_Per_Meter
     (Self            : Godot.Projection;
      For_Pixel_Width : Long_Long_Integer) return Long_Long_Integer is
      For_Pixel_Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (For_Pixel_Width);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Projection_Get_Pixels_Per_Meter_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION,
         "get_pixels_per_meter", 4103005248, Self'Address, [For_Pixel_Width_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Get_Pixels_Per_Meter;

   Projection_Get_Lod_Multiplier_Method : Runtime.Builtin_Method_Cache;

   function Get_Lod_Multiplier (Self : Godot.Projection) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Projection_Get_Lod_Multiplier_Method, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION,
         "get_lod_multiplier", 466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Lod_Multiplier;

   Projection_MULTIPLY_Vector4 : Runtime.Operator_Cache;

   function "*" (Left : Godot.Projection; Right : Godot.Vector4) return Godot.Vector4 is
      Left_Argument : aliased constant Godot.Projection := Left;
      Right_Argument : aliased constant Godot.Vector4 := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (Projection_MULTIPLY_Vector4, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Projection_MULTIPLY_Projection : Runtime.Operator_Cache;

   function "*" (Left : Godot.Projection; Right : Godot.Projection) return Godot.Projection is
      Left_Argument : aliased constant Godot.Projection := Left;
      Right_Argument : aliased constant Godot.Projection := Right;
      Result : aliased Godot.Projection;
   begin
      Runtime.Evaluate (Projection_MULTIPLY_Projection, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION, Thin.GDEXTENSION_VARIANT_TYPE_PROJECTION, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Color_Constructor_2 : Runtime.Constructor_Cache;

   function To_Color (From : Godot.Color; Alpha : Long_Float) return Godot.Color is
      From_Argument : aliased constant Godot.Color := From;
      Alpha_Argument : aliased constant Long_Float := Alpha;
   begin
      return Result : Godot.Color do
         Runtime.Construct (Color_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, 2, Result'Address,
            [From_Argument'Address, Alpha_Argument'Address]);
      end return;
   end To_Color;

   Color_Constructor_3 : Runtime.Constructor_Cache;

   function To_Color
     (R : Long_Float;
      G : Long_Float;
      B : Long_Float) return Godot.Color is
      R_Argument : aliased constant Long_Float := R;
      G_Argument : aliased constant Long_Float := G;
      B_Argument : aliased constant Long_Float := B;
   begin
      return Result : Godot.Color do
         Runtime.Construct (Color_Constructor_3, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, 3, Result'Address,
            [R_Argument'Address, G_Argument'Address, B_Argument'Address]);
      end return;
   end To_Color;

   Color_Constructor_5 : Runtime.Constructor_Cache;

   function To_Color (Code : Godot.GString) return Godot.Color is
   begin
      return Result : Godot.Color do
         Runtime.Construct (Color_Constructor_5, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, 5, Result'Address,
            [Code.Value.Native'Address]);
      end return;
   end To_Color;

   Color_Constructor_6 : Runtime.Constructor_Cache;

   function To_Color (Code : Godot.GString; Alpha : Long_Float) return Godot.Color is
      Alpha_Argument : aliased constant Long_Float := Alpha;
   begin
      return Result : Godot.Color do
         Runtime.Construct (Color_Constructor_6, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, 6, Result'Address,
            [Code.Value.Native'Address, Alpha_Argument'Address]);
      end return;
   end To_Color;

   Color_To_Argb_32_Method : Runtime.Builtin_Method_Cache;

   function To_Argb_32 (Self : Godot.Color) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Color_To_Argb_32_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "to_argb32", 3173160232,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end To_Argb_32;

   Color_To_Abgr_32_Method : Runtime.Builtin_Method_Cache;

   function To_Abgr_32 (Self : Godot.Color) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Color_To_Abgr_32_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "to_abgr32", 3173160232,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end To_Abgr_32;

   Color_To_Rgba_32_Method : Runtime.Builtin_Method_Cache;

   function To_Rgba_32 (Self : Godot.Color) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Color_To_Rgba_32_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "to_rgba32", 3173160232,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end To_Rgba_32;

   Color_To_Argb_64_Method : Runtime.Builtin_Method_Cache;

   function To_Argb_64 (Self : Godot.Color) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Color_To_Argb_64_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "to_argb64", 3173160232,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end To_Argb_64;

   Color_To_Abgr_64_Method : Runtime.Builtin_Method_Cache;

   function To_Abgr_64 (Self : Godot.Color) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Color_To_Abgr_64_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "to_abgr64", 3173160232,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end To_Abgr_64;

   Color_To_Rgba_64_Method : Runtime.Builtin_Method_Cache;

   function To_Rgba_64 (Self : Godot.Color) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Color_To_Rgba_64_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "to_rgba64", 3173160232,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end To_Rgba_64;

   Color_To_Html_Method : Runtime.Builtin_Method_Cache;

   function To_Html (Self : Godot.Color; With_Alpha : Boolean := True) return Godot.GString is
      With_Alpha_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (With_Alpha);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (Color_To_Html_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "to_html", 3429816538,
         Self'Address, [With_Alpha_Argument'Address], Result.Value.Native'Address);
      return Result;
   end To_Html;

   Color_Clamp_Method : Runtime.Builtin_Method_Cache;

   function Clamp
     (Self : Godot.Color;
      Min  : Godot.Color := Godot.Color'(0.0, 0.0, 0.0, 0.0);
      Max  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0)) return Godot.Color is
      Min_Argument : aliased constant Godot.Color := Min;
      Max_Argument : aliased constant Godot.Color := Max;
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_Clamp_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "clamp", 105651410, Self'Address,
         [Min_Argument'Address, Max_Argument'Address], Result'Address);
      return Result;
   end Clamp;

   Color_Inverted_Method : Runtime.Builtin_Method_Cache;

   function Inverted (Self : Godot.Color) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_Inverted_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "inverted", 3334027602,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Inverted;

   Color_Lerp_Method : Runtime.Builtin_Method_Cache;

   function Lerp
     (Self   : Godot.Color;
      To     : Godot.Color;
      Weight : Long_Float) return Godot.Color is
      To_Argument : aliased constant Godot.Color := To;
      Weight_Argument : aliased constant Long_Float := Weight;
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_Lerp_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "lerp", 402949615, Self'Address,
         [To_Argument'Address, Weight_Argument'Address], Result'Address);
      return Result;
   end Lerp;

   Color_Lightened_Method : Runtime.Builtin_Method_Cache;

   function Lightened (Self : Godot.Color; Amount : Long_Float) return Godot.Color is
      Amount_Argument : aliased constant Long_Float := Amount;
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_Lightened_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "lightened", 1466039168,
         Self'Address, [Amount_Argument'Address], Result'Address);
      return Result;
   end Lightened;

   Color_Darkened_Method : Runtime.Builtin_Method_Cache;

   function Darkened (Self : Godot.Color; Amount : Long_Float) return Godot.Color is
      Amount_Argument : aliased constant Long_Float := Amount;
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_Darkened_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "darkened", 1466039168,
         Self'Address, [Amount_Argument'Address], Result'Address);
      return Result;
   end Darkened;

   Color_Blend_Method : Runtime.Builtin_Method_Cache;

   function Blend (Self : Godot.Color; Over : Godot.Color) return Godot.Color is
      Over_Argument : aliased constant Godot.Color := Over;
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_Blend_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "blend", 3803690977,
         Self'Address, [Over_Argument'Address], Result'Address);
      return Result;
   end Blend;

   Color_Get_Luminance_Method : Runtime.Builtin_Method_Cache;

   function Get_Luminance (Self : Godot.Color) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (Color_Get_Luminance_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "get_luminance",
         466405837, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Luminance;

   Color_Srgb_To_Linear_Method : Runtime.Builtin_Method_Cache;

   function Srgb_To_Linear (Self : Godot.Color) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_Srgb_To_Linear_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "srgb_to_linear",
         3334027602, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Srgb_To_Linear;

   Color_Linear_To_Srgb_Method : Runtime.Builtin_Method_Cache;

   function Linear_To_Srgb (Self : Godot.Color) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_Linear_To_Srgb_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "linear_to_srgb",
         3334027602, Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Linear_To_Srgb;

   Color_Is_Equal_Approx_Method : Runtime.Builtin_Method_Cache;

   function Is_Equal_Approx (Self : Godot.Color; To : Godot.Color) return Boolean is
      To_Argument : aliased constant Godot.Color := To;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Color_Is_Equal_Approx_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "is_equal_approx",
         3167426256, Self'Address, [To_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Equal_Approx;

   Color_Hex_Method : Runtime.Builtin_Method_Cache;

   function Hex (Hex_Value : Long_Long_Integer) return Godot.Color is
      Hex_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Hex_Value);
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_Hex_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "hex", 351421375,
         System.Null_Address, [Hex_Value_Argument'Address], Result'Address);
      return Result;
   end Hex;

   Color_Hex_64_Method : Runtime.Builtin_Method_Cache;

   function Hex_64 (Hex : Long_Long_Integer) return Godot.Color is
      Hex_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Hex);
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_Hex_64_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "hex64", 351421375,
         System.Null_Address, [Hex_Argument'Address], Result'Address);
      return Result;
   end Hex_64;

   Color_Html_Method : Runtime.Builtin_Method_Cache;

   function Html (Rgba : Godot.GString) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_Html_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "html", 2500054655,
         System.Null_Address, [Rgba.Value.Native'Address], Result'Address);
      return Result;
   end Html;

   Color_Html_Is_Valid_Method : Runtime.Builtin_Method_Cache;

   function Html_Is_Valid (Color : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Color_Html_Is_Valid_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "html_is_valid",
         2942997125, System.Null_Address, [Color.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Html_Is_Valid;

   Color_From_String_Method : Runtime.Builtin_Method_Cache;

   function From_String (Str : Godot.GString; Default : Godot.Color) return Godot.Color is
      Default_Argument : aliased constant Godot.Color := Default;
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_From_String_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "from_string", 3755044230,
         System.Null_Address, [Str.Value.Native'Address, Default_Argument'Address], Result'Address);
      return Result;
   end From_String;

   Color_From_Hsv_Method : Runtime.Builtin_Method_Cache;

   function From_Hsv
     (H     : Long_Float;
      S     : Long_Float;
      V     : Long_Float;
      Alpha : Long_Float := 1.0) return Godot.Color is
      H_Argument : aliased constant Long_Float := H;
      S_Argument : aliased constant Long_Float := S;
      V_Argument : aliased constant Long_Float := V;
      Alpha_Argument : aliased constant Long_Float := Alpha;
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_From_Hsv_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "from_hsv", 1573799446,
         System.Null_Address, [H_Argument'Address, S_Argument'Address, V_Argument'Address, Alpha_Argument'Address],
         Result'Address);
      return Result;
   end From_Hsv;

   Color_From_Ok_Hsl_Method : Runtime.Builtin_Method_Cache;

   function From_Ok_Hsl
     (H     : Long_Float;
      S     : Long_Float;
      L     : Long_Float;
      Alpha : Long_Float := 1.0) return Godot.Color is
      H_Argument : aliased constant Long_Float := H;
      S_Argument : aliased constant Long_Float := S;
      L_Argument : aliased constant Long_Float := L;
      Alpha_Argument : aliased constant Long_Float := Alpha;
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_From_Ok_Hsl_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "from_ok_hsl", 1573799446,
         System.Null_Address, [H_Argument'Address, S_Argument'Address, L_Argument'Address, Alpha_Argument'Address],
         Result'Address);
      return Result;
   end From_Ok_Hsl;

   Color_From_Rgbe_9995_Method : Runtime.Builtin_Method_Cache;

   function From_Rgbe_9995 (Rgbe : Long_Long_Integer) return Godot.Color is
      Rgbe_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Rgbe);
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_From_Rgbe_9995_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "from_rgbe9995",
         351421375, System.Null_Address, [Rgbe_Argument'Address], Result'Address);
      return Result;
   end From_Rgbe_9995;

   Color_From_Rgba_8_Method : Runtime.Builtin_Method_Cache;

   function From_Rgba_8
     (R_8 : Long_Long_Integer;
      G_8 : Long_Long_Integer;
      B_8 : Long_Long_Integer;
      A_8 : Long_Long_Integer := 255) return Godot.Color is
      R_8_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (R_8);
      G_8_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (G_8);
      B_8_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (B_8);
      A_8_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (A_8);
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (Color_From_Rgba_8_Method, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, "from_rgba8", 3072934735,
         System.Null_Address, [R_8_Argument'Address, G_8_Argument'Address, B_8_Argument'Address,
         A_8_Argument'Address], Result'Address);
      return Result;
   end From_Rgba_8;

   Color_NEGATE_Unary : Runtime.Operator_Cache;

   function "-" (Left : Godot.Color) return Godot.Color is
      Left_Argument : aliased constant Godot.Color := Left;
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (Color_NEGATE_Unary, Thin.GDEXTENSION_VARIANT_OP_NEGATE, Thin.GDEXTENSION_VARIANT_TYPE_COLOR,
         Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address, System.Null_Address, Result'Address);
      return Result;
   end "-";

   Color_POSITIVE_Unary : Runtime.Operator_Cache;

   function "+" (Left : Godot.Color) return Godot.Color is
      Left_Argument : aliased constant Godot.Color := Left;
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (Color_POSITIVE_Unary, Thin.GDEXTENSION_VARIANT_OP_POSITIVE,
         Thin.GDEXTENSION_VARIANT_TYPE_COLOR, Thin.GDEXTENSION_VARIANT_TYPE_NIL, Left_Argument'Address,
         System.Null_Address, Result'Address);
      return Result;
   end "+";

   Color_MULTIPLY_int : Runtime.Operator_Cache;

   function "*" (Left : Godot.Color; Right : Long_Long_Integer) return Godot.Color is
      Left_Argument : aliased constant Godot.Color := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (Color_MULTIPLY_int, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY, Thin.GDEXTENSION_VARIANT_TYPE_COLOR,
         Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Color_DIVIDE_int : Runtime.Operator_Cache;

   function "/" (Left : Godot.Color; Right : Long_Long_Integer) return Godot.Color is
      Left_Argument : aliased constant Godot.Color := Left;
      Right_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Right);
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (Color_DIVIDE_int, Thin.GDEXTENSION_VARIANT_OP_DIVIDE, Thin.GDEXTENSION_VARIANT_TYPE_COLOR,
         Thin.GDEXTENSION_VARIANT_TYPE_INT, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Color_MULTIPLY_float : Runtime.Operator_Cache;

   function "*" (Left : Godot.Color; Right : Long_Float) return Godot.Color is
      Left_Argument : aliased constant Godot.Color := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (Color_MULTIPLY_float, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_COLOR, Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Color_DIVIDE_float : Runtime.Operator_Cache;

   function "/" (Left : Godot.Color; Right : Long_Float) return Godot.Color is
      Left_Argument : aliased constant Godot.Color := Left;
      Right_Argument : aliased constant Long_Float := Right;
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (Color_DIVIDE_float, Thin.GDEXTENSION_VARIANT_OP_DIVIDE, Thin.GDEXTENSION_VARIANT_TYPE_COLOR,
         Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   Color_ADD_Color : Runtime.Operator_Cache;

   function "+" (Left : Godot.Color; Right : Godot.Color) return Godot.Color is
      Left_Argument : aliased constant Godot.Color := Left;
      Right_Argument : aliased constant Godot.Color := Right;
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (Color_ADD_Color, Thin.GDEXTENSION_VARIANT_OP_ADD, Thin.GDEXTENSION_VARIANT_TYPE_COLOR,
         Thin.GDEXTENSION_VARIANT_TYPE_COLOR, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "+";

   Color_SUBTRACT_Color : Runtime.Operator_Cache;

   function "-" (Left : Godot.Color; Right : Godot.Color) return Godot.Color is
      Left_Argument : aliased constant Godot.Color := Left;
      Right_Argument : aliased constant Godot.Color := Right;
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (Color_SUBTRACT_Color, Thin.GDEXTENSION_VARIANT_OP_SUBTRACT,
         Thin.GDEXTENSION_VARIANT_TYPE_COLOR, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "-";

   Color_MULTIPLY_Color : Runtime.Operator_Cache;

   function "*" (Left : Godot.Color; Right : Godot.Color) return Godot.Color is
      Left_Argument : aliased constant Godot.Color := Left;
      Right_Argument : aliased constant Godot.Color := Right;
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (Color_MULTIPLY_Color, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_COLOR, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   Color_DIVIDE_Color : Runtime.Operator_Cache;

   function "/" (Left : Godot.Color; Right : Godot.Color) return Godot.Color is
      Left_Argument : aliased constant Godot.Color := Left;
      Right_Argument : aliased constant Godot.Color := Right;
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (Color_DIVIDE_Color, Thin.GDEXTENSION_VARIANT_OP_DIVIDE, Thin.GDEXTENSION_VARIANT_TYPE_COLOR,
         Thin.GDEXTENSION_VARIANT_TYPE_COLOR, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "/";

   StringName_Constructor_2 : Runtime.Constructor_Cache;

   function To_StringName (From : Godot.GString) return Godot.StringName is
   begin
      return Result : Godot.StringName do
         Runtime.Destroy (StringName_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (StringName_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, 2,
            Result.Value.Native'Address, [From.Value.Native'Address]);
      end return;
   end To_StringName;

   StringName_Casecmp_To_Method : Runtime.Builtin_Method_Cache;

   function Casecmp_To (Self : Godot.StringName; To : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (StringName_Casecmp_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "casecmp_to",
         2920860731, Self.Value.Native'Address, [To.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Casecmp_To;

   StringName_Nocasecmp_To_Method : Runtime.Builtin_Method_Cache;

   function Nocasecmp_To (Self : Godot.StringName; To : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (StringName_Nocasecmp_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "nocasecmp_to",
         2920860731, Self.Value.Native'Address, [To.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Nocasecmp_To;

   StringName_Naturalcasecmp_To_Method : Runtime.Builtin_Method_Cache;

   function Naturalcasecmp_To (Self : Godot.StringName; To : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (StringName_Naturalcasecmp_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "naturalcasecmp_to", 2920860731, Self.Value.Native'Address, [To.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Naturalcasecmp_To;

   StringName_Naturalnocasecmp_To_Method : Runtime.Builtin_Method_Cache;

   function Naturalnocasecmp_To (Self : Godot.StringName; To : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (StringName_Naturalnocasecmp_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "naturalnocasecmp_to", 2920860731, Self.Value.Native'Address, [To.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Naturalnocasecmp_To;

   StringName_Filecasecmp_To_Method : Runtime.Builtin_Method_Cache;

   function Filecasecmp_To (Self : Godot.StringName; To : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (StringName_Filecasecmp_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "filecasecmp_to", 2920860731, Self.Value.Native'Address, [To.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Filecasecmp_To;

   StringName_Filenocasecmp_To_Method : Runtime.Builtin_Method_Cache;

   function Filenocasecmp_To (Self : Godot.StringName; To : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (StringName_Filenocasecmp_To_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "filenocasecmp_to", 2920860731, Self.Value.Native'Address, [To.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Filenocasecmp_To;

   StringName_Length_Method : Runtime.Builtin_Method_Cache;

   function Length (Self : Godot.StringName) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (StringName_Length_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "length", 3173160232,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Length;

   StringName_Substr_Method : Runtime.Builtin_Method_Cache;

   function Substr
     (Self : Godot.StringName;
      From : Long_Long_Integer;
      Len  : Long_Long_Integer := -1) return Godot.GString is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Len_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Len);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Substr_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "substr", 787537301,
         Self.Value.Native'Address, [From_Argument'Address, Len_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Substr;

   StringName_Get_Slice_Method : Runtime.Builtin_Method_Cache;

   function Get_Slice
     (Self      : Godot.StringName;
      Delimiter : Godot.GString;
      Slice     : Long_Long_Integer) return Godot.GString is
      Slice_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Slice);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Get_Slice_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "get_slice",
         3535100402, Self.Value.Native'Address, [Delimiter.Value.Native'Address, Slice_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Slice;

   StringName_Get_Slicec_Method : Runtime.Builtin_Method_Cache;

   function Get_Slicec
     (Self      : Godot.StringName;
      Delimiter : Long_Long_Integer;
      Slice     : Long_Long_Integer) return Godot.GString is
      Delimiter_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Delimiter);
      Slice_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Slice);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Get_Slicec_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "get_slicec",
         787537301, Self.Value.Native'Address, [Delimiter_Argument'Address, Slice_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Slicec;

   StringName_Get_Slice_Count_Method : Runtime.Builtin_Method_Cache;

   function Get_Slice_Count (Self : Godot.StringName; Delimiter : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (StringName_Get_Slice_Count_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "get_slice_count", 2920860731, Self.Value.Native'Address, [Delimiter.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Get_Slice_Count;

   StringName_Find_Method : Runtime.Builtin_Method_Cache;

   function Find
     (Self : Godot.StringName;
      What : Godot.GString;
      From : Long_Long_Integer := 0) return Long_Long_Integer is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (StringName_Find_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "find", 1760645412,
         Self.Value.Native'Address, [What.Value.Native'Address, From_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Find;

   StringName_Findn_Method : Runtime.Builtin_Method_Cache;

   function Findn
     (Self : Godot.StringName;
      What : Godot.GString;
      From : Long_Long_Integer := 0) return Long_Long_Integer is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (StringName_Findn_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "findn", 1760645412,
         Self.Value.Native'Address, [What.Value.Native'Address, From_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Findn;

   StringName_Count_Method : Runtime.Builtin_Method_Cache;

   function Count
     (Self : Godot.StringName;
      What : Godot.GString;
      From : Long_Long_Integer := 0;
      To   : Long_Long_Integer := 0) return Long_Long_Integer is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      To_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (StringName_Count_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "count", 2343087891,
         Self.Value.Native'Address, [What.Value.Native'Address, From_Argument'Address, To_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Count;

   StringName_Countn_Method : Runtime.Builtin_Method_Cache;

   function Countn
     (Self : Godot.StringName;
      What : Godot.GString;
      From : Long_Long_Integer := 0;
      To   : Long_Long_Integer := 0) return Long_Long_Integer is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      To_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (StringName_Countn_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "countn", 2343087891,
         Self.Value.Native'Address, [What.Value.Native'Address, From_Argument'Address, To_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Countn;

   StringName_Rfind_Method : Runtime.Builtin_Method_Cache;

   function Rfind
     (Self : Godot.StringName;
      What : Godot.GString;
      From : Long_Long_Integer := -1) return Long_Long_Integer is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (StringName_Rfind_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "rfind", 1760645412,
         Self.Value.Native'Address, [What.Value.Native'Address, From_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Rfind;

   StringName_Rfindn_Method : Runtime.Builtin_Method_Cache;

   function Rfindn
     (Self : Godot.StringName;
      What : Godot.GString;
      From : Long_Long_Integer := -1) return Long_Long_Integer is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (StringName_Rfindn_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "rfindn", 1760645412,
         Self.Value.Native'Address, [What.Value.Native'Address, From_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Rfindn;

   StringName_Match_Method : Runtime.Builtin_Method_Cache;

   function Match (Self : Godot.StringName; Expr : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (StringName_Match_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "match", 2566493496,
         Self.Value.Native'Address, [Expr.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Match;

   StringName_Matchn_Method : Runtime.Builtin_Method_Cache;

   function Matchn (Self : Godot.StringName; Expr : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (StringName_Matchn_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "matchn", 2566493496,
         Self.Value.Native'Address, [Expr.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Matchn;

   StringName_Begins_With_Method : Runtime.Builtin_Method_Cache;

   function Begins_With (Self : Godot.StringName; Text : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (StringName_Begins_With_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "begins_with",
         2566493496, Self.Value.Native'Address, [Text.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Begins_With;

   StringName_Ends_With_Method : Runtime.Builtin_Method_Cache;

   function Ends_With (Self : Godot.StringName; Text : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (StringName_Ends_With_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "ends_with",
         2566493496, Self.Value.Native'Address, [Text.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Ends_With;

   StringName_Is_Subsequence_Of_Method : Runtime.Builtin_Method_Cache;

   function Is_Subsequence_Of (Self : Godot.StringName; Text : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (StringName_Is_Subsequence_Of_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "is_subsequence_of", 2566493496, Self.Value.Native'Address, [Text.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Subsequence_Of;

   StringName_Is_Subsequence_Ofn_Method : Runtime.Builtin_Method_Cache;

   function Is_Subsequence_Ofn (Self : Godot.StringName; Text : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (StringName_Is_Subsequence_Ofn_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "is_subsequence_ofn", 2566493496, Self.Value.Native'Address, [Text.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Subsequence_Ofn;

   StringName_Bigrams_Method : Runtime.Builtin_Method_Cache;

   function Bigrams (Self : Godot.StringName) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call_Builtin (StringName_Bigrams_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "bigrams",
         747180633, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Bigrams;

   StringName_Similarity_Method : Runtime.Builtin_Method_Cache;

   function Similarity (Self : Godot.StringName; Text : Godot.GString) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (StringName_Similarity_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "similarity",
         2697460964, Self.Value.Native'Address, [Text.Value.Native'Address], Result'Address);
      return Result;
   end Similarity;

   StringName_Format_Method : Runtime.Builtin_Method_Cache;

   function Format
     (Self        : Godot.StringName;
      Values      : Godot.Variant;
      Placeholder : Godot.GString := +"{_}") return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Format_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "format", 3212199029,
         Self.Value.Native'Address, [Values.Value.Native'Address, Placeholder.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Format;

   StringName_Replace_Method : Runtime.Builtin_Method_Cache;

   function Replace
     (Self    : Godot.StringName;
      What    : Godot.GString;
      Forwhat : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Replace_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "replace",
         1340436205, Self.Value.Native'Address, [What.Value.Native'Address, Forwhat.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Replace;

   StringName_Replacen_Method : Runtime.Builtin_Method_Cache;

   function Replacen
     (Self    : Godot.StringName;
      What    : Godot.GString;
      Forwhat : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Replacen_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "replacen",
         1340436205, Self.Value.Native'Address, [What.Value.Native'Address, Forwhat.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Replacen;

   StringName_Replace_Char_Method : Runtime.Builtin_Method_Cache;

   function Replace_Char
     (Self       : Godot.StringName;
      Key        : Long_Long_Integer;
      With_Value : Long_Long_Integer) return Godot.GString is
      Key_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key);
      With_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (With_Value);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Replace_Char_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "replace_char",
         787537301, Self.Value.Native'Address, [Key_Argument'Address, With_Value_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Replace_Char;

   StringName_Replace_Chars_Method : Runtime.Builtin_Method_Cache;

   function Replace_Chars
     (Self       : Godot.StringName;
      Keys       : Godot.GString;
      With_Value : Long_Long_Integer) return Godot.GString is
      With_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (With_Value);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Replace_Chars_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "replace_chars", 3535100402, Self.Value.Native'Address, [Keys.Value.Native'Address,
         With_Value_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Replace_Chars;

   StringName_Remove_Char_Method : Runtime.Builtin_Method_Cache;

   function Remove_Char (Self : Godot.StringName; What : Long_Long_Integer) return Godot.GString is
      What_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (What);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Remove_Char_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "remove_char",
         2162347432, Self.Value.Native'Address, [What_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Remove_Char;

   StringName_Remove_Chars_Method : Runtime.Builtin_Method_Cache;

   function Remove_Chars (Self : Godot.StringName; Chars : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Remove_Chars_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "remove_chars",
         3134094431, Self.Value.Native'Address, [Chars.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Remove_Chars;

   StringName_Repeat_Method : Runtime.Builtin_Method_Cache;

   function Repeat (Self : Godot.StringName; Count : Long_Long_Integer) return Godot.GString is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Repeat_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "repeat", 2162347432,
         Self.Value.Native'Address, [Count_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Repeat;

   StringName_Reverse_Value_Method : Runtime.Builtin_Method_Cache;

   function Reverse_Value (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Reverse_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "reverse",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Reverse_Value;

   StringName_Insert_Method : Runtime.Builtin_Method_Cache;

   function Insert
     (Self     : Godot.StringName;
      Position : Long_Long_Integer;
      What     : Godot.GString) return Godot.GString is
      Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Position);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Insert_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "insert", 248737229,
         Self.Value.Native'Address, [Position_Argument'Address, What.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Insert;

   StringName_Erase_Method : Runtime.Builtin_Method_Cache;

   function Erase
     (Self     : Godot.StringName;
      Position : Long_Long_Integer;
      Chars    : Long_Long_Integer := 1) return Godot.GString is
      Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Position);
      Chars_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Chars);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Erase_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "erase", 787537301,
         Self.Value.Native'Address, [Position_Argument'Address, Chars_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Erase;

   StringName_Capitalize_Method : Runtime.Builtin_Method_Cache;

   function Capitalize (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Capitalize_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "capitalize",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Capitalize;

   StringName_To_Camel_Case_Method : Runtime.Builtin_Method_Cache;

   function To_Camel_Case (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_To_Camel_Case_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "to_camel_case", 3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Camel_Case;

   StringName_To_Pascal_Case_Method : Runtime.Builtin_Method_Cache;

   function To_Pascal_Case (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_To_Pascal_Case_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "to_pascal_case", 3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Pascal_Case;

   StringName_To_Snake_Case_Method : Runtime.Builtin_Method_Cache;

   function To_Snake_Case (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_To_Snake_Case_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "to_snake_case", 3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Snake_Case;

   StringName_To_Kebab_Case_Method : Runtime.Builtin_Method_Cache;

   function To_Kebab_Case (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_To_Kebab_Case_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "to_kebab_case", 3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Kebab_Case;

   StringName_Split_Method : Runtime.Builtin_Method_Cache;

   function Split
     (Self        : Godot.StringName;
      Delimiter   : Godot.GString := +"";
      Allow_Empty : Boolean := True;
      Maxsplit    : Long_Long_Integer := 0) return Godot.PackedStringArray is
      Allow_Empty_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Empty);
      Maxsplit_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Maxsplit);
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call_Builtin (StringName_Split_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "split", 1252735785,
         Self.Value.Native'Address, [Delimiter.Value.Native'Address, Allow_Empty_Argument'Address,
         Maxsplit_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Split;

   StringName_Rsplit_Method : Runtime.Builtin_Method_Cache;

   function Rsplit
     (Self        : Godot.StringName;
      Delimiter   : Godot.GString := +"";
      Allow_Empty : Boolean := True;
      Maxsplit    : Long_Long_Integer := 0) return Godot.PackedStringArray is
      Allow_Empty_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Empty);
      Maxsplit_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Maxsplit);
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call_Builtin (StringName_Rsplit_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "rsplit", 1252735785,
         Self.Value.Native'Address, [Delimiter.Value.Native'Address, Allow_Empty_Argument'Address,
         Maxsplit_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Rsplit;

   StringName_Split_Floats_Method : Runtime.Builtin_Method_Cache;

   function Split_Floats
     (Self        : Godot.StringName;
      Delimiter   : Godot.GString;
      Allow_Empty : Boolean := True) return Godot.PackedFloat64Array is
      Allow_Empty_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Empty);
      Result : aliased Godot.PackedFloat64Array;
   begin
      Runtime.Call_Builtin (StringName_Split_Floats_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "split_floats",
         2092079095, Self.Value.Native'Address, [Delimiter.Value.Native'Address, Allow_Empty_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Split_Floats;

   StringName_Join_Method : Runtime.Builtin_Method_Cache;

   function Join (Self : Godot.StringName; Parts : Godot.PackedStringArray) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Join_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "join", 3595973238,
         Self.Value.Native'Address, [Parts.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Join;

   StringName_To_Upper_Method : Runtime.Builtin_Method_Cache;

   function To_Upper (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_To_Upper_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "to_upper",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Upper;

   StringName_To_Lower_Method : Runtime.Builtin_Method_Cache;

   function To_Lower (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_To_Lower_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "to_lower",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Lower;

   StringName_Left_Method : Runtime.Builtin_Method_Cache;

   function Left (Self : Godot.StringName; Length : Long_Long_Integer) return Godot.GString is
      Length_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Length);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Left_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "left", 2162347432,
         Self.Value.Native'Address, [Length_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Left;

   StringName_Right_Method : Runtime.Builtin_Method_Cache;

   function Right (Self : Godot.StringName; Length : Long_Long_Integer) return Godot.GString is
      Length_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Length);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Right_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "right", 2162347432,
         Self.Value.Native'Address, [Length_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Right;

   StringName_Strip_Edges_Method : Runtime.Builtin_Method_Cache;

   function Strip_Edges
     (Self  : Godot.StringName;
      Left  : Boolean := True;
      Right : Boolean := True) return Godot.GString is
      Left_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Left);
      Right_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Right);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Strip_Edges_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "strip_edges",
         907855311, Self.Value.Native'Address, [Left_Argument'Address, Right_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Strip_Edges;

   StringName_Strip_Escapes_Method : Runtime.Builtin_Method_Cache;

   function Strip_Escapes (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Strip_Escapes_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "strip_escapes", 3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Strip_Escapes;

   StringName_Lstrip_Method : Runtime.Builtin_Method_Cache;

   function Lstrip (Self : Godot.StringName; Chars : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Lstrip_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "lstrip", 3134094431,
         Self.Value.Native'Address, [Chars.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Lstrip;

   StringName_Rstrip_Method : Runtime.Builtin_Method_Cache;

   function Rstrip (Self : Godot.StringName; Chars : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Rstrip_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "rstrip", 3134094431,
         Self.Value.Native'Address, [Chars.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Rstrip;

   StringName_Get_Extension_Method : Runtime.Builtin_Method_Cache;

   function Get_Extension (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Get_Extension_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "get_extension", 3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Extension;

   StringName_Get_Basename_Method : Runtime.Builtin_Method_Cache;

   function Get_Basename (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Get_Basename_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "get_basename",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Basename;

   StringName_Path_Join_Method : Runtime.Builtin_Method_Cache;

   function Path_Join (Self : Godot.StringName; Path : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Path_Join_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "path_join",
         3134094431, Self.Value.Native'Address, [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Path_Join;

   StringName_Unicode_At_Method : Runtime.Builtin_Method_Cache;

   function Unicode_At (Self : Godot.StringName; At_Value : Long_Long_Integer) return Long_Long_Integer is
      At_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (At_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (StringName_Unicode_At_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "unicode_at",
         4103005248, Self.Value.Native'Address, [At_Value_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Unicode_At;

   StringName_Indent_Method : Runtime.Builtin_Method_Cache;

   function Indent (Self : Godot.StringName; Prefix : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Indent_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "indent", 3134094431,
         Self.Value.Native'Address, [Prefix.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Indent;

   StringName_Dedent_Method : Runtime.Builtin_Method_Cache;

   function Dedent (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Dedent_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "dedent", 3942272618,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Dedent;

   StringName_Md_5_Text_Method : Runtime.Builtin_Method_Cache;

   function Md_5_Text (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Md_5_Text_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "md5_text",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Md_5_Text;

   StringName_Sha_1_Text_Method : Runtime.Builtin_Method_Cache;

   function Sha_1_Text (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Sha_1_Text_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "sha1_text",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Sha_1_Text;

   StringName_Sha_256_Text_Method : Runtime.Builtin_Method_Cache;

   function Sha_256_Text (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Sha_256_Text_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "sha256_text",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Sha_256_Text;

   StringName_Md_5_Buffer_Method : Runtime.Builtin_Method_Cache;

   function Md_5_Buffer (Self : Godot.StringName) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (StringName_Md_5_Buffer_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "md5_buffer",
         247621236, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Md_5_Buffer;

   StringName_Sha_1_Buffer_Method : Runtime.Builtin_Method_Cache;

   function Sha_1_Buffer (Self : Godot.StringName) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (StringName_Sha_1_Buffer_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "sha1_buffer",
         247621236, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Sha_1_Buffer;

   StringName_Sha_256_Buffer_Method : Runtime.Builtin_Method_Cache;

   function Sha_256_Buffer (Self : Godot.StringName) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (StringName_Sha_256_Buffer_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "sha256_buffer", 247621236, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Sha_256_Buffer;

   StringName_Is_Empty_Method : Runtime.Builtin_Method_Cache;

   function Is_Empty (Self : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (StringName_Is_Empty_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "is_empty",
         3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Empty;

   StringName_Contains_Method : Runtime.Builtin_Method_Cache;

   function Contains (Self : Godot.StringName; What : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (StringName_Contains_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "contains",
         2566493496, Self.Value.Native'Address, [What.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Contains;

   StringName_Containsn_Method : Runtime.Builtin_Method_Cache;

   function Containsn (Self : Godot.StringName; What : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (StringName_Containsn_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "containsn",
         2566493496, Self.Value.Native'Address, [What.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Containsn;

   StringName_Is_Absolute_Path_Method : Runtime.Builtin_Method_Cache;

   function Is_Absolute_Path (Self : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (StringName_Is_Absolute_Path_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "is_absolute_path", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Absolute_Path;

   StringName_Is_Relative_Path_Method : Runtime.Builtin_Method_Cache;

   function Is_Relative_Path (Self : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (StringName_Is_Relative_Path_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "is_relative_path", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Relative_Path;

   StringName_Simplify_Path_Method : Runtime.Builtin_Method_Cache;

   function Simplify_Path (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Simplify_Path_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "simplify_path", 3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Simplify_Path;

   StringName_Get_Base_Dir_Method : Runtime.Builtin_Method_Cache;

   function Get_Base_Dir (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Get_Base_Dir_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "get_base_dir",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Base_Dir;

   StringName_Get_File_Method : Runtime.Builtin_Method_Cache;

   function Get_File (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Get_File_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "get_file",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_File;

   StringName_Xml_Escape_Method : Runtime.Builtin_Method_Cache;

   function Xml_Escape (Self : Godot.StringName; Escape_Quotes : Boolean := False) return Godot.GString is
      Escape_Quotes_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Escape_Quotes);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Xml_Escape_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "xml_escape",
         3429816538, Self.Value.Native'Address, [Escape_Quotes_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Xml_Escape;

   StringName_Xml_Unescape_Method : Runtime.Builtin_Method_Cache;

   function Xml_Unescape (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Xml_Unescape_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "xml_unescape",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Xml_Unescape;

   StringName_Uri_Encode_Method : Runtime.Builtin_Method_Cache;

   function Uri_Encode (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Uri_Encode_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "uri_encode",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Uri_Encode;

   StringName_Uri_Decode_Method : Runtime.Builtin_Method_Cache;

   function Uri_Decode (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Uri_Decode_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "uri_decode",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Uri_Decode;

   StringName_Uri_File_Decode_Method : Runtime.Builtin_Method_Cache;

   function Uri_File_Decode (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Uri_File_Decode_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "uri_file_decode", 3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Uri_File_Decode;

   StringName_C_Escape_Method : Runtime.Builtin_Method_Cache;

   function C_Escape (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_C_Escape_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "c_escape",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end C_Escape;

   StringName_C_Unescape_Method : Runtime.Builtin_Method_Cache;

   function C_Unescape (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_C_Unescape_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "c_unescape",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end C_Unescape;

   StringName_Json_Escape_Method : Runtime.Builtin_Method_Cache;

   function Json_Escape (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Json_Escape_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "json_escape",
         3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Json_Escape;

   StringName_Validate_Node_Name_Method : Runtime.Builtin_Method_Cache;

   function Validate_Node_Name (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Validate_Node_Name_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "validate_node_name", 3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Validate_Node_Name;

   StringName_Validate_Filename_Method : Runtime.Builtin_Method_Cache;

   function Validate_Filename (Self : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Validate_Filename_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "validate_filename", 3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Validate_Filename;

   StringName_Is_Valid_Ascii_Identifier_Method : Runtime.Builtin_Method_Cache;

   function Is_Valid_Ascii_Identifier (Self : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (StringName_Is_Valid_Ascii_Identifier_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "is_valid_ascii_identifier", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Valid_Ascii_Identifier;

   StringName_Is_Valid_Unicode_Identifier_Method : Runtime.Builtin_Method_Cache;

   function Is_Valid_Unicode_Identifier (Self : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (StringName_Is_Valid_Unicode_Identifier_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "is_valid_unicode_identifier", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Valid_Unicode_Identifier;

   StringName_Is_Valid_Identifier_Method : Runtime.Builtin_Method_Cache;

   function Is_Valid_Identifier (Self : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (StringName_Is_Valid_Identifier_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "is_valid_identifier", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Valid_Identifier;

   StringName_Is_Valid_Int_Method : Runtime.Builtin_Method_Cache;

   function Is_Valid_Int (Self : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (StringName_Is_Valid_Int_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "is_valid_int",
         3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Valid_Int;

   StringName_Is_Valid_Float_Method : Runtime.Builtin_Method_Cache;

   function Is_Valid_Float (Self : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (StringName_Is_Valid_Float_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "is_valid_float", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Valid_Float;

   StringName_Is_Valid_Hex_Number_Method : Runtime.Builtin_Method_Cache;

   function Is_Valid_Hex_Number (Self : Godot.StringName; With_Prefix : Boolean := False) return Boolean is
      With_Prefix_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (With_Prefix);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (StringName_Is_Valid_Hex_Number_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "is_valid_hex_number", 593672999, Self.Value.Native'Address, [With_Prefix_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Valid_Hex_Number;

   StringName_Is_Valid_Html_Color_Method : Runtime.Builtin_Method_Cache;

   function Is_Valid_Html_Color (Self : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (StringName_Is_Valid_Html_Color_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "is_valid_html_color", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Valid_Html_Color;

   StringName_Is_Valid_Ip_Address_Method : Runtime.Builtin_Method_Cache;

   function Is_Valid_Ip_Address (Self : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (StringName_Is_Valid_Ip_Address_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "is_valid_ip_address", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Valid_Ip_Address;

   StringName_Is_Valid_Filename_Method : Runtime.Builtin_Method_Cache;

   function Is_Valid_Filename (Self : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (StringName_Is_Valid_Filename_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "is_valid_filename", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Valid_Filename;

   StringName_To_Int_Method : Runtime.Builtin_Method_Cache;

   function To_Int (Self : Godot.StringName) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (StringName_To_Int_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "to_int", 3173160232,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end To_Int;

   StringName_To_Float_Method : Runtime.Builtin_Method_Cache;

   function To_Float (Self : Godot.StringName) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (StringName_To_Float_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "to_float",
         466405837, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end To_Float;

   StringName_Hex_To_Int_Method : Runtime.Builtin_Method_Cache;

   function Hex_To_Int (Self : Godot.StringName) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (StringName_Hex_To_Int_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "hex_to_int",
         3173160232, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Hex_To_Int;

   StringName_Bin_To_Int_Method : Runtime.Builtin_Method_Cache;

   function Bin_To_Int (Self : Godot.StringName) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (StringName_Bin_To_Int_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "bin_to_int",
         3173160232, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Bin_To_Int;

   StringName_Lpad_Method : Runtime.Builtin_Method_Cache;

   function Lpad
     (Self       : Godot.StringName;
      Min_Length : Long_Long_Integer;
      Character  : Godot.GString := +" ") return Godot.GString is
      Min_Length_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Min_Length);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Lpad_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "lpad", 248737229,
         Self.Value.Native'Address, [Min_Length_Argument'Address, Character.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Lpad;

   StringName_Rpad_Method : Runtime.Builtin_Method_Cache;

   function Rpad
     (Self       : Godot.StringName;
      Min_Length : Long_Long_Integer;
      Character  : Godot.GString := +" ") return Godot.GString is
      Min_Length_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Min_Length);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Rpad_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "rpad", 248737229,
         Self.Value.Native'Address, [Min_Length_Argument'Address, Character.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Rpad;

   StringName_Pad_Decimals_Method : Runtime.Builtin_Method_Cache;

   function Pad_Decimals (Self : Godot.StringName; Digits_Value : Long_Long_Integer) return Godot.GString is
      Digits_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Digits_Value);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Pad_Decimals_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "pad_decimals",
         2162347432, Self.Value.Native'Address, [Digits_Value_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Pad_Decimals;

   StringName_Pad_Zeros_Method : Runtime.Builtin_Method_Cache;

   function Pad_Zeros (Self : Godot.StringName; Digits_Value : Long_Long_Integer) return Godot.GString is
      Digits_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Digits_Value);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Pad_Zeros_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "pad_zeros",
         2162347432, Self.Value.Native'Address, [Digits_Value_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Pad_Zeros;

   StringName_Trim_Prefix_Method : Runtime.Builtin_Method_Cache;

   function Trim_Prefix (Self : Godot.StringName; Prefix : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Trim_Prefix_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "trim_prefix",
         3134094431, Self.Value.Native'Address, [Prefix.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Trim_Prefix;

   StringName_Trim_Suffix_Method : Runtime.Builtin_Method_Cache;

   function Trim_Suffix (Self : Godot.StringName; Suffix : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (StringName_Trim_Suffix_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "trim_suffix",
         3134094431, Self.Value.Native'Address, [Suffix.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Trim_Suffix;

   StringName_To_Ascii_Buffer_Method : Runtime.Builtin_Method_Cache;

   function To_Ascii_Buffer (Self : Godot.StringName) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (StringName_To_Ascii_Buffer_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "to_ascii_buffer", 247621236, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Ascii_Buffer;

   StringName_To_Utf_8_Buffer_Method : Runtime.Builtin_Method_Cache;

   function To_Utf_8_Buffer (Self : Godot.StringName) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (StringName_To_Utf_8_Buffer_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "to_utf8_buffer", 247621236, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Utf_8_Buffer;

   StringName_To_Utf_16_Buffer_Method : Runtime.Builtin_Method_Cache;

   function To_Utf_16_Buffer (Self : Godot.StringName) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (StringName_To_Utf_16_Buffer_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "to_utf16_buffer", 247621236, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Utf_16_Buffer;

   StringName_To_Utf_32_Buffer_Method : Runtime.Builtin_Method_Cache;

   function To_Utf_32_Buffer (Self : Godot.StringName) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (StringName_To_Utf_32_Buffer_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "to_utf32_buffer", 247621236, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Utf_32_Buffer;

   StringName_To_Wchar_Buffer_Method : Runtime.Builtin_Method_Cache;

   function To_Wchar_Buffer (Self : Godot.StringName) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (StringName_To_Wchar_Buffer_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "to_wchar_buffer", 247621236, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Wchar_Buffer;

   StringName_To_Multibyte_Char_Buffer_Method : Runtime.Builtin_Method_Cache;

   function To_Multibyte_Char_Buffer
     (Self     : Godot.StringName;
      Encoding : Godot.GString := +"") return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (StringName_To_Multibyte_Char_Buffer_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         "to_multibyte_char_buffer", 3055765187, Self.Value.Native'Address, [Encoding.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end To_Multibyte_Char_Buffer;

   StringName_Hex_Decode_Method : Runtime.Builtin_Method_Cache;

   function Hex_Decode (Self : Godot.StringName) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (StringName_Hex_Decode_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "hex_decode",
         247621236, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Hex_Decode;

   StringName_Hash_Method : Runtime.Builtin_Method_Cache;

   function Hash (Self : Godot.StringName) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (StringName_Hash_Method, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, "hash", 3173160232,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Hash;

   StringName_ADD_GString : Runtime.Operator_Cache;

   function "+" (Left : Godot.StringName; Right : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Evaluate (StringName_ADD_GString, Thin.GDEXTENSION_VARIANT_OP_ADD,
         Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, Thin.GDEXTENSION_VARIANT_TYPE_STRING, Left.Value.Native'Address,
         Right.Value.Native'Address, Result.Value.Native'Address);
      return Result;
   end "+";

   StringName_EQUAL_StringName : Runtime.Operator_Cache;

   function "=" (Left : Godot.StringName; Right : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (StringName_EQUAL_StringName, Thin.GDEXTENSION_VARIANT_OP_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         Left.Value.Native'Address, Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "=";

   StringName_LESS_StringName : Runtime.Operator_Cache;

   function "<" (Left : Godot.StringName; Right : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (StringName_LESS_StringName, Thin.GDEXTENSION_VARIANT_OP_LESS,
         Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         Left.Value.Native'Address, Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "<";

   StringName_LESS_EQUAL_StringName : Runtime.Operator_Cache;

   function "<=" (Left : Godot.StringName; Right : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (StringName_LESS_EQUAL_StringName, Thin.GDEXTENSION_VARIANT_OP_LESS_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         Left.Value.Native'Address, Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "<=";

   StringName_GREATER_StringName : Runtime.Operator_Cache;

   function ">" (Left : Godot.StringName; Right : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (StringName_GREATER_StringName, Thin.GDEXTENSION_VARIANT_OP_GREATER,
         Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         Left.Value.Native'Address, Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end ">";

   StringName_GREATER_EQUAL_StringName : Runtime.Operator_Cache;

   function ">=" (Left : Godot.StringName; Right : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (StringName_GREATER_EQUAL_StringName, Thin.GDEXTENSION_VARIANT_OP_GREATER_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         Left.Value.Native'Address, Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end ">=";

   StringName_ADD_StringName : Runtime.Operator_Cache;

   function "+" (Left : Godot.StringName; Right : Godot.StringName) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Evaluate (StringName_ADD_StringName, Thin.GDEXTENSION_VARIANT_OP_ADD,
         Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME, Thin.GDEXTENSION_VARIANT_TYPE_STRING_NAME,
         Left.Value.Native'Address, Right.Value.Native'Address, Result.Value.Native'Address);
      return Result;
   end "+";

   NodePath_Constructor_2 : Runtime.Constructor_Cache;

   function To_NodePath (From : Godot.GString) return Godot.NodePath is
   begin
      return Result : Godot.NodePath do
         Runtime.Destroy (NodePath_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (NodePath_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_NODE_PATH, 2,
            Result.Value.Native'Address, [From.Value.Native'Address]);
      end return;
   end To_NodePath;

   NodePath_Is_Absolute_Method : Runtime.Builtin_Method_Cache;

   function Is_Absolute (Self : Godot.NodePath) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (NodePath_Is_Absolute_Method, Thin.GDEXTENSION_VARIANT_TYPE_NODE_PATH, "is_absolute",
         3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Absolute;

   NodePath_Get_Name_Count_Method : Runtime.Builtin_Method_Cache;

   function Get_Name_Count (Self : Godot.NodePath) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (NodePath_Get_Name_Count_Method, Thin.GDEXTENSION_VARIANT_TYPE_NODE_PATH, "get_name_count",
         3173160232, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Name_Count;

   NodePath_Get_Name_Method : Runtime.Builtin_Method_Cache;

   function Get_Name (Self : Godot.NodePath; Idx : Long_Long_Integer) return Godot.StringName is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call_Builtin (NodePath_Get_Name_Method, Thin.GDEXTENSION_VARIANT_TYPE_NODE_PATH, "get_name", 2948586938,
         Self.Value.Native'Address, [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Name;

   NodePath_Get_Subname_Count_Method : Runtime.Builtin_Method_Cache;

   function Get_Subname_Count (Self : Godot.NodePath) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (NodePath_Get_Subname_Count_Method, Thin.GDEXTENSION_VARIANT_TYPE_NODE_PATH,
         "get_subname_count", 3173160232, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Subname_Count;

   NodePath_Hash_Method : Runtime.Builtin_Method_Cache;

   function Hash (Self : Godot.NodePath) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (NodePath_Hash_Method, Thin.GDEXTENSION_VARIANT_TYPE_NODE_PATH, "hash", 3173160232,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Hash;

   NodePath_Get_Subname_Method : Runtime.Builtin_Method_Cache;

   function Get_Subname (Self : Godot.NodePath; Idx : Long_Long_Integer) return Godot.StringName is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call_Builtin (NodePath_Get_Subname_Method, Thin.GDEXTENSION_VARIANT_TYPE_NODE_PATH, "get_subname",
         2948586938, Self.Value.Native'Address, [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Subname;

   NodePath_Get_Concatenated_Names_Method : Runtime.Builtin_Method_Cache;

   function Get_Concatenated_Names (Self : Godot.NodePath) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call_Builtin (NodePath_Get_Concatenated_Names_Method, Thin.GDEXTENSION_VARIANT_TYPE_NODE_PATH,
         "get_concatenated_names", 1825232092, Self.Value.Native'Address, Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Concatenated_Names;

   NodePath_Get_Concatenated_Subnames_Method : Runtime.Builtin_Method_Cache;

   function Get_Concatenated_Subnames (Self : Godot.NodePath) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call_Builtin (NodePath_Get_Concatenated_Subnames_Method, Thin.GDEXTENSION_VARIANT_TYPE_NODE_PATH,
         "get_concatenated_subnames", 1825232092, Self.Value.Native'Address, Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Concatenated_Subnames;

   NodePath_Slice_Method : Runtime.Builtin_Method_Cache;

   function Slice
     (Self        : Godot.NodePath;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.NodePath is
      Begin_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Begin_Value);
      End_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (End_Value);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call_Builtin (NodePath_Slice_Method, Thin.GDEXTENSION_VARIANT_TYPE_NODE_PATH, "slice", 421628484,
         Self.Value.Native'Address, [Begin_Value_Argument'Address, End_Value_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Slice;

   NodePath_Get_As_Property_Path_Method : Runtime.Builtin_Method_Cache;

   function Get_As_Property_Path (Self : Godot.NodePath) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call_Builtin (NodePath_Get_As_Property_Path_Method, Thin.GDEXTENSION_VARIANT_TYPE_NODE_PATH,
         "get_as_property_path", 1598598043, Self.Value.Native'Address, Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_As_Property_Path;

   NodePath_Is_Empty_Method : Runtime.Builtin_Method_Cache;

   function Is_Empty (Self : Godot.NodePath) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (NodePath_Is_Empty_Method, Thin.GDEXTENSION_VARIANT_TYPE_NODE_PATH, "is_empty", 3918633141,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Empty;

   NodePath_EQUAL_NodePath : Runtime.Operator_Cache;

   function "=" (Left : Godot.NodePath; Right : Godot.NodePath) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (NodePath_EQUAL_NodePath, Thin.GDEXTENSION_VARIANT_OP_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_NODE_PATH, Thin.GDEXTENSION_VARIANT_TYPE_NODE_PATH, Left.Value.Native'Address,
         Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "=";

   RID_Is_Valid_Method : Runtime.Builtin_Method_Cache;

   function Is_Valid (Self : Godot.RID) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (RID_Is_Valid_Method, Thin.GDEXTENSION_VARIANT_TYPE_RID, "is_valid", 3918633141,
         Self'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Valid;

   RID_Get_Id_Method : Runtime.Builtin_Method_Cache;

   function Get_Id (Self : Godot.RID) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (RID_Get_Id_Method, Thin.GDEXTENSION_VARIANT_TYPE_RID, "get_id", 3173160232, Self'Address,
         Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Id;

   RID_LESS_RID : Runtime.Operator_Cache;

   function "<" (Left : Godot.RID; Right : Godot.RID) return Boolean is
      Left_Argument : aliased constant Godot.RID := Left;
      Right_Argument : aliased constant Godot.RID := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (RID_LESS_RID, Thin.GDEXTENSION_VARIANT_OP_LESS, Thin.GDEXTENSION_VARIANT_TYPE_RID,
         Thin.GDEXTENSION_VARIANT_TYPE_RID, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<";

   RID_LESS_EQUAL_RID : Runtime.Operator_Cache;

   function "<=" (Left : Godot.RID; Right : Godot.RID) return Boolean is
      Left_Argument : aliased constant Godot.RID := Left;
      Right_Argument : aliased constant Godot.RID := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (RID_LESS_EQUAL_RID, Thin.GDEXTENSION_VARIANT_OP_LESS_EQUAL, Thin.GDEXTENSION_VARIANT_TYPE_RID,
         Thin.GDEXTENSION_VARIANT_TYPE_RID, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result /= 0;
   end "<=";

   RID_GREATER_RID : Runtime.Operator_Cache;

   function ">" (Left : Godot.RID; Right : Godot.RID) return Boolean is
      Left_Argument : aliased constant Godot.RID := Left;
      Right_Argument : aliased constant Godot.RID := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (RID_GREATER_RID, Thin.GDEXTENSION_VARIANT_OP_GREATER, Thin.GDEXTENSION_VARIANT_TYPE_RID,
         Thin.GDEXTENSION_VARIANT_TYPE_RID, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">";

   RID_GREATER_EQUAL_RID : Runtime.Operator_Cache;

   function ">=" (Left : Godot.RID; Right : Godot.RID) return Boolean is
      Left_Argument : aliased constant Godot.RID := Left;
      Right_Argument : aliased constant Godot.RID := Right;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (RID_GREATER_EQUAL_RID, Thin.GDEXTENSION_VARIANT_OP_GREATER_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_RID, Thin.GDEXTENSION_VARIANT_TYPE_RID, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result /= 0;
   end ">=";

   Callable_Constructor_2 : Runtime.Constructor_Cache;

   function To_Callable (Object : Godot.Wrapper'Class; Method : Godot.StringName) return Godot.Callable is
      Object_Argument : aliased constant System.Address := Godot.Handle (Object);
   begin
      return Result : Godot.Callable do
         Runtime.Destroy (Callable_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (Callable_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, 2,
            Result.Value.Native'Address, [Object_Argument'Address, Method.Value.Native'Address]);
      end return;
   end To_Callable;

   Callable_Create_Method : Runtime.Builtin_Method_Cache;

   function Create (Variant_Value : Godot.Variant; Method : Godot.StringName) return Godot.Callable is
      Result : aliased Godot.Callable;
   begin
      Runtime.Call_Builtin (Callable_Create_Method, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, "create", 1709381114,
         System.Null_Address, [Variant_Value.Value.Native'Address, Method.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Create;

   Callable_Callv_Method : Runtime.Builtin_Method_Cache;

   function Callv (Self : Godot.Callable; Arguments : Godot.GArray) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (Callable_Callv_Method, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, "callv", 413578926,
         Self.Value.Native'Address, [Arguments.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Callv;

   Callable_Is_Null_Method : Runtime.Builtin_Method_Cache;

   function Is_Null (Self : Godot.Callable) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Callable_Is_Null_Method, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, "is_null", 3918633141,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Null;

   Callable_Is_Custom_Method : Runtime.Builtin_Method_Cache;

   function Is_Custom (Self : Godot.Callable) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Callable_Is_Custom_Method, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, "is_custom",
         3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Custom;

   Callable_Is_Standard_Method : Runtime.Builtin_Method_Cache;

   function Is_Standard (Self : Godot.Callable) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Callable_Is_Standard_Method, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, "is_standard",
         3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Standard;

   Callable_Is_Valid_Method : Runtime.Builtin_Method_Cache;

   function Is_Valid (Self : Godot.Callable) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Callable_Is_Valid_Method, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, "is_valid", 3918633141,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Valid;

   Callable_Get_Object_Method : Runtime.Builtin_Method_Cache;

   function Get_Object (Self : Godot.Callable) return Godot.Wrapper'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call_Builtin (Callable_Get_Object_Method, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, "get_object",
         4008621732, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.Wrap (Result, Godot.Object.Object'Tag, Owned => False);
   end Get_Object;

   Callable_Get_Object_Id_Method : Runtime.Builtin_Method_Cache;

   function Get_Object_Id (Self : Godot.Callable) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Callable_Get_Object_Id_Method, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, "get_object_id",
         3173160232, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Object_Id;

   Callable_Get_Method_Method : Runtime.Builtin_Method_Cache;

   function Get_Method (Self : Godot.Callable) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call_Builtin (Callable_Get_Method_Method, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, "get_method",
         1825232092, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Method;

   Callable_Get_Argument_Count_Method : Runtime.Builtin_Method_Cache;

   function Get_Argument_Count (Self : Godot.Callable) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Callable_Get_Argument_Count_Method, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE,
         "get_argument_count", 3173160232, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Argument_Count;

   Callable_Get_Bound_Arguments_Count_Method : Runtime.Builtin_Method_Cache;

   function Get_Bound_Arguments_Count (Self : Godot.Callable) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Callable_Get_Bound_Arguments_Count_Method, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE,
         "get_bound_arguments_count", 3173160232, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Bound_Arguments_Count;

   Callable_Get_Bound_Arguments_Method : Runtime.Builtin_Method_Cache;

   function Get_Bound_Arguments (Self : Godot.Callable) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call_Builtin (Callable_Get_Bound_Arguments_Method, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE,
         "get_bound_arguments", 4144163970, Self.Value.Native'Address, Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Bound_Arguments;

   Callable_Get_Unbound_Arguments_Count_Method : Runtime.Builtin_Method_Cache;

   function Get_Unbound_Arguments_Count (Self : Godot.Callable) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Callable_Get_Unbound_Arguments_Count_Method, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE,
         "get_unbound_arguments_count", 3173160232, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Unbound_Arguments_Count;

   Callable_Hash_Method : Runtime.Builtin_Method_Cache;

   function Hash (Self : Godot.Callable) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Callable_Hash_Method, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, "hash", 3173160232,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Hash;

   Callable_Bindv_Method : Runtime.Builtin_Method_Cache;

   function Bindv (Self : in out Godot.Callable; Arguments : Godot.GArray) return Godot.Callable is
      Result : aliased Godot.Callable;
   begin
      Runtime.Call_Builtin (Callable_Bindv_Method, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, "bindv", 3564560322,
         Self.Value.Native'Address, [Arguments.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Bindv;

   Callable_Unbind_Method : Runtime.Builtin_Method_Cache;

   function Unbind (Self : Godot.Callable; Argcount : Long_Long_Integer) return Godot.Callable is
      Argcount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Argcount);
      Result : aliased Godot.Callable;
   begin
      Runtime.Call_Builtin (Callable_Unbind_Method, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, "unbind", 755001590,
         Self.Value.Native'Address, [Argcount_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Unbind;

   Callable_Call_Method : Runtime.Builtin_Method_Cache;

   function Call (Self : Godot.Callable; Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Variant is
      Variants : Godot.Variant_Array renames Arguments;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (Callable_Call_Method, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, "call", 3643564216,
         Self.Value.Native'Address, Godot.Addresses (Variants), Result.Value.Native'Address);
      return Result;
   end Call;

   Callable_Call_Deferred_Method : Runtime.Builtin_Method_Cache;

   procedure Call_Deferred (Self : Godot.Callable; Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) is
      Variants : Godot.Variant_Array renames Arguments;
   begin
      Runtime.Call_Builtin (Callable_Call_Deferred_Method, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, "call_deferred",
         3286317445, Self.Value.Native'Address, Godot.Addresses (Variants), System.Null_Address);
   end Call_Deferred;

   Callable_Rpc_Method : Runtime.Builtin_Method_Cache;

   procedure Rpc (Self : Godot.Callable; Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) is
      Variants : Godot.Variant_Array renames Arguments;
   begin
      Runtime.Call_Builtin (Callable_Rpc_Method, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, "rpc", 3286317445,
         Self.Value.Native'Address, Godot.Addresses (Variants), System.Null_Address);
   end Rpc;

   Callable_Rpc_Id_Method : Runtime.Builtin_Method_Cache;

   procedure Rpc_Id
     (Self      : Godot.Callable;
      Peer_Id   : Long_Long_Integer;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) is
      Variants : constant Godot.Variant_Array :=
        Godot.Variant_Array'[Godot.To_Variant (Long_Long_Integer (Interfaces.Integer_64 (Peer_Id)))] & Arguments;
   begin
      Runtime.Call_Builtin (Callable_Rpc_Id_Method, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, "rpc_id", 2270047679,
         Self.Value.Native'Address, Godot.Addresses (Variants), System.Null_Address);
   end Rpc_Id;

   Callable_Bind_Method : Runtime.Builtin_Method_Cache;

   function Bind (Self : Godot.Callable; Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) return Godot.Callable is
      Variants : Godot.Variant_Array renames Arguments;
      Result : aliased Godot.Callable;
   begin
      Runtime.Call_Builtin (Callable_Bind_Method, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, "bind", 3224143119,
         Self.Value.Native'Address, Godot.Addresses (Variants), Result.Value.Native'Address);
      return Result;
   end Bind;

   Callable_EQUAL_Callable : Runtime.Operator_Cache;

   function "=" (Left : Godot.Callable; Right : Godot.Callable) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Callable_EQUAL_Callable, Thin.GDEXTENSION_VARIANT_OP_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, Thin.GDEXTENSION_VARIANT_TYPE_CALLABLE, Left.Value.Native'Address,
         Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "=";

   Signal_Constructor_2 : Runtime.Constructor_Cache;

   function To_Signal (Object : Godot.Wrapper'Class; Signal : Godot.StringName) return Godot.Signal is
      Object_Argument : aliased constant System.Address := Godot.Handle (Object);
   begin
      return Result : Godot.Signal do
         Runtime.Destroy (Signal_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (Signal_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_SIGNAL, 2,
            Result.Value.Native'Address, [Object_Argument'Address, Signal.Value.Native'Address]);
      end return;
   end To_Signal;

   Signal_Is_Null_Method : Runtime.Builtin_Method_Cache;

   function Is_Null (Self : Godot.Signal) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Signal_Is_Null_Method, Thin.GDEXTENSION_VARIANT_TYPE_SIGNAL, "is_null", 3918633141,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Null;

   Signal_Get_Object_Method : Runtime.Builtin_Method_Cache;

   function Get_Object (Self : Godot.Signal) return Godot.Wrapper'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call_Builtin (Signal_Get_Object_Method, Thin.GDEXTENSION_VARIANT_TYPE_SIGNAL, "get_object", 4008621732,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.Wrap (Result, Godot.Object.Object'Tag, Owned => False);
   end Get_Object;

   Signal_Get_Object_Id_Method : Runtime.Builtin_Method_Cache;

   function Get_Object_Id (Self : Godot.Signal) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Signal_Get_Object_Id_Method, Thin.GDEXTENSION_VARIANT_TYPE_SIGNAL, "get_object_id",
         3173160232, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Object_Id;

   Signal_Get_Name_Method : Runtime.Builtin_Method_Cache;

   function Get_Name (Self : Godot.Signal) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call_Builtin (Signal_Get_Name_Method, Thin.GDEXTENSION_VARIANT_TYPE_SIGNAL, "get_name", 1825232092,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Name;

   Signal_Connect_Method : Runtime.Builtin_Method_Cache;

   function Connect
     (Self           : in out Godot.Signal;
      Callable_Value : Godot.Callable;
      Flags          : Long_Long_Integer := 0) return Long_Long_Integer is
      Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Flags);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Signal_Connect_Method, Thin.GDEXTENSION_VARIANT_TYPE_SIGNAL, "connect", 979702392,
         Self.Value.Native'Address, [Callable_Value.Value.Native'Address, Flags_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Connect;

   Signal_Disconnect_Method : Runtime.Builtin_Method_Cache;

   procedure Disconnect (Self : in out Godot.Signal; Callable_Value : Godot.Callable) is
   begin
      Runtime.Call_Builtin (Signal_Disconnect_Method, Thin.GDEXTENSION_VARIANT_TYPE_SIGNAL, "disconnect", 3470848906,
         Self.Value.Native'Address, [Callable_Value.Value.Native'Address], System.Null_Address);
   end Disconnect;

   Signal_Is_Connected_Method : Runtime.Builtin_Method_Cache;

   function Is_Connected (Self : Godot.Signal; Callable_Value : Godot.Callable) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Signal_Is_Connected_Method, Thin.GDEXTENSION_VARIANT_TYPE_SIGNAL, "is_connected",
         4129521963, Self.Value.Native'Address, [Callable_Value.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Connected;

   Signal_Get_Connections_Method : Runtime.Builtin_Method_Cache;

   function Get_Connections (Self : Godot.Signal) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call_Builtin (Signal_Get_Connections_Method, Thin.GDEXTENSION_VARIANT_TYPE_SIGNAL, "get_connections",
         4144163970, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Connections;

   Signal_Has_Connections_Method : Runtime.Builtin_Method_Cache;

   function Has_Connections (Self : Godot.Signal) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Signal_Has_Connections_Method, Thin.GDEXTENSION_VARIANT_TYPE_SIGNAL, "has_connections",
         3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Connections;

   Signal_Emit_Method : Runtime.Builtin_Method_Cache;

   procedure Emit (Self : Godot.Signal; Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) is
      Variants : Godot.Variant_Array renames Arguments;
   begin
      Runtime.Call_Builtin (Signal_Emit_Method, Thin.GDEXTENSION_VARIANT_TYPE_SIGNAL, "emit", 3286317445,
         Self.Value.Native'Address, Godot.Addresses (Variants), System.Null_Address);
   end Emit;

   Signal_EQUAL_Signal : Runtime.Operator_Cache;

   function "=" (Left : Godot.Signal; Right : Godot.Signal) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Signal_EQUAL_Signal, Thin.GDEXTENSION_VARIANT_OP_EQUAL, Thin.GDEXTENSION_VARIANT_TYPE_SIGNAL,
         Thin.GDEXTENSION_VARIANT_TYPE_SIGNAL, Left.Value.Native'Address, Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "=";

   Dictionary_Constructor_2 : Runtime.Constructor_Cache;

   function To_Dictionary
     (Base             : Godot.Dictionary;
      Key_Type         : Long_Long_Integer;
      Key_Class_Name   : Godot.StringName;
      Key_Script       : Godot.Variant;
      Value_Type       : Long_Long_Integer;
      Value_Class_Name : Godot.StringName;
      Value_Script     : Godot.Variant) return Godot.Dictionary is
      Key_Type_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Type);
      Value_Type_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value_Type);
   begin
      return Result : Godot.Dictionary do
         Runtime.Destroy (Dictionary_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (Dictionary_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, 2,
            Result.Value.Native'Address, [Base.Value.Native'Address, Key_Type_Argument'Address,
            Key_Class_Name.Value.Native'Address, Key_Script.Value.Native'Address, Value_Type_Argument'Address,
            Value_Class_Name.Value.Native'Address, Value_Script.Value.Native'Address]);
      end return;
   end To_Dictionary;

   Dictionary_Size_Method : Runtime.Builtin_Method_Cache;

   function Size (Self : Godot.Dictionary) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Dictionary_Size_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, "size", 3173160232,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Size;

   Dictionary_Is_Empty_Method : Runtime.Builtin_Method_Cache;

   function Is_Empty (Self : Godot.Dictionary) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Dictionary_Is_Empty_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, "is_empty",
         3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Empty;

   Dictionary_Clear_Method : Runtime.Builtin_Method_Cache;

   procedure Clear (Self : in out Godot.Dictionary) is
   begin
      Runtime.Call_Builtin (Dictionary_Clear_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, "clear", 3218959716,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Dictionary_Assign_Method : Runtime.Builtin_Method_Cache;

   procedure Assign (Self : in out Godot.Dictionary; Dictionary_Value : Godot.Dictionary) is
   begin
      Runtime.Call_Builtin (Dictionary_Assign_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, "assign", 3642266950,
         Self.Value.Native'Address, [Dictionary_Value.Value.Native'Address], System.Null_Address);
   end Assign;

   Dictionary_Sort_Method : Runtime.Builtin_Method_Cache;

   procedure Sort (Self : in out Godot.Dictionary) is
   begin
      Runtime.Call_Builtin (Dictionary_Sort_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, "sort", 3218959716,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Sort;

   Dictionary_Merge_Method : Runtime.Builtin_Method_Cache;

   procedure Merge
     (Self             : in out Godot.Dictionary;
      Dictionary_Value : Godot.Dictionary;
      Overwrite        : Boolean := False) is
      Overwrite_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Overwrite);
   begin
      Runtime.Call_Builtin (Dictionary_Merge_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, "merge", 2079548978,
         Self.Value.Native'Address, [Dictionary_Value.Value.Native'Address, Overwrite_Argument'Address],
         System.Null_Address);
   end Merge;

   Dictionary_Merged_Method : Runtime.Builtin_Method_Cache;

   function Merged
     (Self             : Godot.Dictionary;
      Dictionary_Value : Godot.Dictionary;
      Overwrite        : Boolean := False) return Godot.Dictionary is
      Overwrite_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Overwrite);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call_Builtin (Dictionary_Merged_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, "merged", 2271165639,
         Self.Value.Native'Address, [Dictionary_Value.Value.Native'Address, Overwrite_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Merged;

   Dictionary_Has_Method : Runtime.Builtin_Method_Cache;

   function Has (Self : Godot.Dictionary; Key : Godot.Variant) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Dictionary_Has_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, "has", 3680194679,
         Self.Value.Native'Address, [Key.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has;

   Dictionary_Has_All_Method : Runtime.Builtin_Method_Cache;

   function Has_All (Self : Godot.Dictionary; Keys : Godot.GArray) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Dictionary_Has_All_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, "has_all",
         2988181878, Self.Value.Native'Address, [Keys.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_All;

   Dictionary_Find_Key_Method : Runtime.Builtin_Method_Cache;

   function Find_Key (Self : Godot.Dictionary; Value : Godot.Variant) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (Dictionary_Find_Key_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, "find_key",
         1988825835, Self.Value.Native'Address, [Value.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Find_Key;

   Dictionary_Erase_Method : Runtime.Builtin_Method_Cache;

   function Erase (Self : in out Godot.Dictionary; Key : Godot.Variant) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Dictionary_Erase_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, "erase", 1776646889,
         Self.Value.Native'Address, [Key.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Erase;

   Dictionary_Hash_Method : Runtime.Builtin_Method_Cache;

   function Hash (Self : Godot.Dictionary) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Dictionary_Hash_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, "hash", 3173160232,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Hash;

   Dictionary_Keys_Method : Runtime.Builtin_Method_Cache;

   function Keys (Self : Godot.Dictionary) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call_Builtin (Dictionary_Keys_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, "keys", 4144163970,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Keys;

   Dictionary_Values_Method : Runtime.Builtin_Method_Cache;

   function Values (Self : Godot.Dictionary) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call_Builtin (Dictionary_Values_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, "values", 4144163970,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Values;

   Dictionary_Duplicate_Method : Runtime.Builtin_Method_Cache;

   function Duplicate (Self : Godot.Dictionary; Deep : Boolean := False) return Godot.Dictionary is
      Deep_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Deep);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call_Builtin (Dictionary_Duplicate_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, "duplicate",
         830099069, Self.Value.Native'Address, [Deep_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Duplicate;

   Dictionary_Duplicate_Deep_Method : Runtime.Builtin_Method_Cache;

   function Duplicate_Deep
     (Self                   : Godot.Dictionary;
      Deep_Subresources_Mode : Long_Long_Integer := 1) return Godot.Dictionary is
      Deep_Subresources_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Deep_Subresources_Mode);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call_Builtin (Dictionary_Duplicate_Deep_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY,
         "duplicate_deep", 2160600714, Self.Value.Native'Address, [Deep_Subresources_Mode_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Duplicate_Deep;

   Dictionary_Get_Method : Runtime.Builtin_Method_Cache;

   function Get
     (Self    : Godot.Dictionary;
      Key     : Godot.Variant;
      Default : Godot.Variant := Godot.NIL) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (Dictionary_Get_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, "get", 2205440559,
         Self.Value.Native'Address, [Key.Value.Native'Address, Default.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Get;

   Dictionary_Get_Or_Add_Method : Runtime.Builtin_Method_Cache;

   function Get_Or_Add
     (Self    : in out Godot.Dictionary;
      Key     : Godot.Variant;
      Default : Godot.Variant := Godot.NIL) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (Dictionary_Get_Or_Add_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, "get_or_add",
         1052551076, Self.Value.Native'Address, [Key.Value.Native'Address, Default.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Or_Add;

   Dictionary_Set_Method : Runtime.Builtin_Method_Cache;

   function Set
     (Self  : in out Godot.Dictionary;
      Key   : Godot.Variant;
      Value : Godot.Variant) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Dictionary_Set_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, "set", 2175348267,
         Self.Value.Native'Address, [Key.Value.Native'Address, Value.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Set;

   Dictionary_Is_Typed_Method : Runtime.Builtin_Method_Cache;

   function Is_Typed (Self : Godot.Dictionary) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Dictionary_Is_Typed_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, "is_typed",
         3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Typed;

   Dictionary_Is_Typed_Key_Method : Runtime.Builtin_Method_Cache;

   function Is_Typed_Key (Self : Godot.Dictionary) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Dictionary_Is_Typed_Key_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, "is_typed_key",
         3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Typed_Key;

   Dictionary_Is_Typed_Value_Method : Runtime.Builtin_Method_Cache;

   function Is_Typed_Value (Self : Godot.Dictionary) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Dictionary_Is_Typed_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY,
         "is_typed_value", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Typed_Value;

   Dictionary_Is_Same_Typed_Method : Runtime.Builtin_Method_Cache;

   function Is_Same_Typed (Self : Godot.Dictionary; Dictionary_Value : Godot.Dictionary) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Dictionary_Is_Same_Typed_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY,
         "is_same_typed", 3471775634, Self.Value.Native'Address, [Dictionary_Value.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Is_Same_Typed;

   Dictionary_Is_Same_Typed_Key_Method : Runtime.Builtin_Method_Cache;

   function Is_Same_Typed_Key (Self : Godot.Dictionary; Dictionary_Value : Godot.Dictionary) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Dictionary_Is_Same_Typed_Key_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY,
         "is_same_typed_key", 3471775634, Self.Value.Native'Address, [Dictionary_Value.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Is_Same_Typed_Key;

   Dictionary_Is_Same_Typed_Value_Method : Runtime.Builtin_Method_Cache;

   function Is_Same_Typed_Value (Self : Godot.Dictionary; Dictionary_Value : Godot.Dictionary) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Dictionary_Is_Same_Typed_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY,
         "is_same_typed_value", 3471775634, Self.Value.Native'Address, [Dictionary_Value.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Is_Same_Typed_Value;

   Dictionary_Get_Typed_Key_Builtin_Method : Runtime.Builtin_Method_Cache;

   function Get_Typed_Key_Builtin (Self : Godot.Dictionary) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Dictionary_Get_Typed_Key_Builtin_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY,
         "get_typed_key_builtin", 3173160232, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Typed_Key_Builtin;

   Dictionary_Get_Typed_Value_Builtin_Method : Runtime.Builtin_Method_Cache;

   function Get_Typed_Value_Builtin (Self : Godot.Dictionary) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (Dictionary_Get_Typed_Value_Builtin_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY,
         "get_typed_value_builtin", 3173160232, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Typed_Value_Builtin;

   Dictionary_Get_Typed_Key_Class_Name_Method : Runtime.Builtin_Method_Cache;

   function Get_Typed_Key_Class_Name (Self : Godot.Dictionary) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call_Builtin (Dictionary_Get_Typed_Key_Class_Name_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY,
         "get_typed_key_class_name", 1825232092, Self.Value.Native'Address, Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Typed_Key_Class_Name;

   Dictionary_Get_Typed_Value_Class_Name_Method : Runtime.Builtin_Method_Cache;

   function Get_Typed_Value_Class_Name (Self : Godot.Dictionary) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call_Builtin (Dictionary_Get_Typed_Value_Class_Name_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY,
         "get_typed_value_class_name", 1825232092, Self.Value.Native'Address, Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Typed_Value_Class_Name;

   Dictionary_Get_Typed_Key_Script_Method : Runtime.Builtin_Method_Cache;

   function Get_Typed_Key_Script (Self : Godot.Dictionary) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (Dictionary_Get_Typed_Key_Script_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY,
         "get_typed_key_script", 1460142086, Self.Value.Native'Address, Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Typed_Key_Script;

   Dictionary_Get_Typed_Value_Script_Method : Runtime.Builtin_Method_Cache;

   function Get_Typed_Value_Script (Self : Godot.Dictionary) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (Dictionary_Get_Typed_Value_Script_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY,
         "get_typed_value_script", 1460142086, Self.Value.Native'Address, Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Typed_Value_Script;

   Dictionary_Make_Read_Only_Method : Runtime.Builtin_Method_Cache;

   procedure Make_Read_Only (Self : in out Godot.Dictionary) is
   begin
      Runtime.Call_Builtin (Dictionary_Make_Read_Only_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY,
         "make_read_only", 3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Make_Read_Only;

   Dictionary_Is_Read_Only_Method : Runtime.Builtin_Method_Cache;

   function Is_Read_Only (Self : Godot.Dictionary) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Dictionary_Is_Read_Only_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, "is_read_only",
         3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Read_Only;

   Dictionary_Recursive_Equal_Method : Runtime.Builtin_Method_Cache;

   function Recursive_Equal
     (Self             : Godot.Dictionary;
      Dictionary_Value : Godot.Dictionary;
      Recursion_Count  : Long_Long_Integer) return Boolean is
      Recursion_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Recursion_Count);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (Dictionary_Recursive_Equal_Method, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY,
         "recursive_equal", 1404404751, Self.Value.Native'Address, [Dictionary_Value.Value.Native'Address,
         Recursion_Count_Argument'Address], Result'Address);
      return Result /= 0;
   end Recursive_Equal;

   Dictionary_EQUAL_Dictionary : Runtime.Operator_Cache;

   function "=" (Left : Godot.Dictionary; Right : Godot.Dictionary) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (Dictionary_EQUAL_Dictionary, Thin.GDEXTENSION_VARIANT_OP_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY, Thin.GDEXTENSION_VARIANT_TYPE_DICTIONARY,
         Left.Value.Native'Address, Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "=";

   GArray_Constructor_2 : Runtime.Constructor_Cache;

   function To_GArray
     (Base       : Godot.GArray;
      Type_Value : Long_Long_Integer;
      Class_Name : Godot.StringName;
      Script     : Godot.Variant) return Godot.GArray is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Type_Value);
   begin
      return Result : Godot.GArray do
         Runtime.Destroy (GArray_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (GArray_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, 2, Result.Value.Native'Address,
            [Base.Value.Native'Address, Type_Value_Argument'Address, Class_Name.Value.Native'Address,
            Script.Value.Native'Address]);
      end return;
   end To_GArray;

   GArray_Constructor_3 : Runtime.Constructor_Cache;

   function To_GArray (From : Godot.PackedByteArray) return Godot.GArray is
   begin
      return Result : Godot.GArray do
         Runtime.Destroy (GArray_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (GArray_Constructor_3, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, 3, Result.Value.Native'Address,
            [From.Value.Native'Address]);
      end return;
   end To_GArray;

   GArray_Constructor_4 : Runtime.Constructor_Cache;

   function To_GArray (From : Godot.PackedInt32Array) return Godot.GArray is
   begin
      return Result : Godot.GArray do
         Runtime.Destroy (GArray_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (GArray_Constructor_4, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, 4, Result.Value.Native'Address,
            [From.Value.Native'Address]);
      end return;
   end To_GArray;

   GArray_Constructor_5 : Runtime.Constructor_Cache;

   function To_GArray (From : Godot.PackedInt64Array) return Godot.GArray is
   begin
      return Result : Godot.GArray do
         Runtime.Destroy (GArray_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (GArray_Constructor_5, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, 5, Result.Value.Native'Address,
            [From.Value.Native'Address]);
      end return;
   end To_GArray;

   GArray_Constructor_6 : Runtime.Constructor_Cache;

   function To_GArray (From : Godot.PackedFloat32Array) return Godot.GArray is
   begin
      return Result : Godot.GArray do
         Runtime.Destroy (GArray_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (GArray_Constructor_6, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, 6, Result.Value.Native'Address,
            [From.Value.Native'Address]);
      end return;
   end To_GArray;

   GArray_Constructor_7 : Runtime.Constructor_Cache;

   function To_GArray (From : Godot.PackedFloat64Array) return Godot.GArray is
   begin
      return Result : Godot.GArray do
         Runtime.Destroy (GArray_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (GArray_Constructor_7, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, 7, Result.Value.Native'Address,
            [From.Value.Native'Address]);
      end return;
   end To_GArray;

   GArray_Constructor_8 : Runtime.Constructor_Cache;

   function To_GArray (From : Godot.PackedStringArray) return Godot.GArray is
   begin
      return Result : Godot.GArray do
         Runtime.Destroy (GArray_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (GArray_Constructor_8, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, 8, Result.Value.Native'Address,
            [From.Value.Native'Address]);
      end return;
   end To_GArray;

   GArray_Constructor_9 : Runtime.Constructor_Cache;

   function To_GArray (From : Godot.PackedVector2Array) return Godot.GArray is
   begin
      return Result : Godot.GArray do
         Runtime.Destroy (GArray_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (GArray_Constructor_9, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, 9, Result.Value.Native'Address,
            [From.Value.Native'Address]);
      end return;
   end To_GArray;

   GArray_Constructor_10 : Runtime.Constructor_Cache;

   function To_GArray (From : Godot.PackedVector3Array) return Godot.GArray is
   begin
      return Result : Godot.GArray do
         Runtime.Destroy (GArray_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (GArray_Constructor_10, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, 10,
            Result.Value.Native'Address, [From.Value.Native'Address]);
      end return;
   end To_GArray;

   GArray_Constructor_11 : Runtime.Constructor_Cache;

   function To_GArray (From : Godot.PackedColorArray) return Godot.GArray is
   begin
      return Result : Godot.GArray do
         Runtime.Destroy (GArray_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (GArray_Constructor_11, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, 11,
            Result.Value.Native'Address, [From.Value.Native'Address]);
      end return;
   end To_GArray;

   GArray_Constructor_12 : Runtime.Constructor_Cache;

   function To_GArray (From : Godot.PackedVector4Array) return Godot.GArray is
   begin
      return Result : Godot.GArray do
         Runtime.Destroy (GArray_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (GArray_Constructor_12, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, 12,
            Result.Value.Native'Address, [From.Value.Native'Address]);
      end return;
   end To_GArray;

   GArray_Size_Method : Runtime.Builtin_Method_Cache;

   function Size (Self : Godot.GArray) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GArray_Size_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "size", 3173160232,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Size;

   GArray_Is_Empty_Method : Runtime.Builtin_Method_Cache;

   function Is_Empty (Self : Godot.GArray) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GArray_Is_Empty_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "is_empty", 3918633141,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Empty;

   GArray_Clear_Method : Runtime.Builtin_Method_Cache;

   procedure Clear (Self : in out Godot.GArray) is
   begin
      Runtime.Call_Builtin (GArray_Clear_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "clear", 3218959716,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   GArray_Hash_Method : Runtime.Builtin_Method_Cache;

   function Hash (Self : Godot.GArray) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GArray_Hash_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "hash", 3173160232,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Hash;

   GArray_Assign_Method : Runtime.Builtin_Method_Cache;

   procedure Assign (Self : in out Godot.GArray; Array_Value : Godot.GArray) is
   begin
      Runtime.Call_Builtin (GArray_Assign_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "assign", 2307260970,
         Self.Value.Native'Address, [Array_Value.Value.Native'Address], System.Null_Address);
   end Assign;

   GArray_Get_Method : Runtime.Builtin_Method_Cache;

   function Get (Self : Godot.GArray; Index : Long_Long_Integer) return Godot.Variant is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (GArray_Get_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "get", 708700221,
         Self.Value.Native'Address, [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get;

   GArray_Set_Method : Runtime.Builtin_Method_Cache;

   procedure Set
     (Self  : in out Godot.GArray;
      Index : Long_Long_Integer;
      Value : Godot.Variant) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call_Builtin (GArray_Set_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "set", 3798478031,
         Self.Value.Native'Address, [Index_Argument'Address, Value.Value.Native'Address], System.Null_Address);
   end Set;

   GArray_Push_Back_Method : Runtime.Builtin_Method_Cache;

   procedure Push_Back (Self : in out Godot.GArray; Value : Godot.Variant) is
   begin
      Runtime.Call_Builtin (GArray_Push_Back_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "push_back", 3316032543,
         Self.Value.Native'Address, [Value.Value.Native'Address], System.Null_Address);
   end Push_Back;

   GArray_Push_Front_Method : Runtime.Builtin_Method_Cache;

   procedure Push_Front (Self : in out Godot.GArray; Value : Godot.Variant) is
   begin
      Runtime.Call_Builtin (GArray_Push_Front_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "push_front", 3316032543,
         Self.Value.Native'Address, [Value.Value.Native'Address], System.Null_Address);
   end Push_Front;

   GArray_Append_Method : Runtime.Builtin_Method_Cache;

   procedure Append (Self : in out Godot.GArray; Value : Godot.Variant) is
   begin
      Runtime.Call_Builtin (GArray_Append_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "append", 3316032543,
         Self.Value.Native'Address, [Value.Value.Native'Address], System.Null_Address);
   end Append;

   GArray_Append_Array_Method : Runtime.Builtin_Method_Cache;

   procedure Append_Array (Self : in out Godot.GArray; Array_Value : Godot.GArray) is
   begin
      Runtime.Call_Builtin (GArray_Append_Array_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "append_array",
         2307260970, Self.Value.Native'Address, [Array_Value.Value.Native'Address], System.Null_Address);
   end Append_Array;

   GArray_Resize_Method : Runtime.Builtin_Method_Cache;

   function Resize (Self : in out Godot.GArray; Size : Long_Long_Integer) return Long_Long_Integer is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GArray_Resize_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "resize", 848867239,
         Self.Value.Native'Address, [Size_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Resize;

   GArray_Insert_Method : Runtime.Builtin_Method_Cache;

   function Insert
     (Self     : in out Godot.GArray;
      Position : Long_Long_Integer;
      Value    : Godot.Variant) return Long_Long_Integer is
      Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Position);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GArray_Insert_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "insert", 3176316662,
         Self.Value.Native'Address, [Position_Argument'Address, Value.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Insert;

   GArray_Remove_At_Method : Runtime.Builtin_Method_Cache;

   procedure Remove_At (Self : in out Godot.GArray; Position : Long_Long_Integer) is
      Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Position);
   begin
      Runtime.Call_Builtin (GArray_Remove_At_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "remove_at", 2823966027,
         Self.Value.Native'Address, [Position_Argument'Address], System.Null_Address);
   end Remove_At;

   GArray_Fill_Method : Runtime.Builtin_Method_Cache;

   procedure Fill (Self : in out Godot.GArray; Value : Godot.Variant) is
   begin
      Runtime.Call_Builtin (GArray_Fill_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "fill", 3316032543,
         Self.Value.Native'Address, [Value.Value.Native'Address], System.Null_Address);
   end Fill;

   GArray_Erase_Method : Runtime.Builtin_Method_Cache;

   procedure Erase (Self : in out Godot.GArray; Value : Godot.Variant) is
   begin
      Runtime.Call_Builtin (GArray_Erase_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "erase", 3316032543,
         Self.Value.Native'Address, [Value.Value.Native'Address], System.Null_Address);
   end Erase;

   GArray_Front_Method : Runtime.Builtin_Method_Cache;

   function Front (Self : Godot.GArray) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (GArray_Front_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "front", 1460142086,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Front;

   GArray_Back_Method : Runtime.Builtin_Method_Cache;

   function Back (Self : Godot.GArray) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (GArray_Back_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "back", 1460142086,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Back;

   GArray_Pick_Random_Method : Runtime.Builtin_Method_Cache;

   function Pick_Random (Self : Godot.GArray) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (GArray_Pick_Random_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "pick_random", 1460142086,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Pick_Random;

   GArray_Find_Method : Runtime.Builtin_Method_Cache;

   function Find
     (Self : Godot.GArray;
      What : Godot.Variant;
      From : Long_Long_Integer := 0) return Long_Long_Integer is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GArray_Find_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "find", 2336346817,
         Self.Value.Native'Address, [What.Value.Native'Address, From_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Find;

   GArray_Find_Custom_Method : Runtime.Builtin_Method_Cache;

   function Find_Custom
     (Self           : Godot.GArray;
      Callable_Value : Godot.Callable;
      From           : Long_Long_Integer := 0) return Long_Long_Integer is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GArray_Find_Custom_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "find_custom", 2145562546,
         Self.Value.Native'Address, [Callable_Value.Value.Native'Address, From_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Find_Custom;

   GArray_Rfind_Method : Runtime.Builtin_Method_Cache;

   function Rfind
     (Self : Godot.GArray;
      What : Godot.Variant;
      From : Long_Long_Integer := -1) return Long_Long_Integer is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GArray_Rfind_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "rfind", 2336346817,
         Self.Value.Native'Address, [What.Value.Native'Address, From_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Rfind;

   GArray_Rfind_Custom_Method : Runtime.Builtin_Method_Cache;

   function Rfind_Custom
     (Self           : Godot.GArray;
      Callable_Value : Godot.Callable;
      From           : Long_Long_Integer := -1) return Long_Long_Integer is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GArray_Rfind_Custom_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "rfind_custom",
         2145562546, Self.Value.Native'Address, [Callable_Value.Value.Native'Address, From_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Rfind_Custom;

   GArray_Count_Method : Runtime.Builtin_Method_Cache;

   function Count (Self : Godot.GArray; Value : Godot.Variant) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GArray_Count_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "count", 1481661226,
         Self.Value.Native'Address, [Value.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Count;

   GArray_Has_Method : Runtime.Builtin_Method_Cache;

   function Has (Self : Godot.GArray; Value : Godot.Variant) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GArray_Has_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "has", 3680194679,
         Self.Value.Native'Address, [Value.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has;

   GArray_Pop_Back_Method : Runtime.Builtin_Method_Cache;

   function Pop_Back (Self : in out Godot.GArray) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (GArray_Pop_Back_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "pop_back", 1321915136,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Pop_Back;

   GArray_Pop_Front_Method : Runtime.Builtin_Method_Cache;

   function Pop_Front (Self : in out Godot.GArray) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (GArray_Pop_Front_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "pop_front", 1321915136,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Pop_Front;

   GArray_Pop_At_Method : Runtime.Builtin_Method_Cache;

   function Pop_At (Self : in out Godot.GArray; Position : Long_Long_Integer) return Godot.Variant is
      Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Position);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (GArray_Pop_At_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "pop_at", 3518259424,
         Self.Value.Native'Address, [Position_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Pop_At;

   GArray_Sort_Method : Runtime.Builtin_Method_Cache;

   procedure Sort (Self : in out Godot.GArray) is
   begin
      Runtime.Call_Builtin (GArray_Sort_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "sort", 3218959716,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Sort;

   GArray_Sort_Custom_Method : Runtime.Builtin_Method_Cache;

   procedure Sort_Custom (Self : in out Godot.GArray; Func : Godot.Callable) is
   begin
      Runtime.Call_Builtin (GArray_Sort_Custom_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "sort_custom", 3470848906,
         Self.Value.Native'Address, [Func.Value.Native'Address], System.Null_Address);
   end Sort_Custom;

   GArray_Shuffle_Method : Runtime.Builtin_Method_Cache;

   procedure Shuffle (Self : in out Godot.GArray) is
   begin
      Runtime.Call_Builtin (GArray_Shuffle_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "shuffle", 3218959716,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Shuffle;

   GArray_Bsearch_Method : Runtime.Builtin_Method_Cache;

   function Bsearch
     (Self   : Godot.GArray;
      Value  : Godot.Variant;
      Before : Boolean := True) return Long_Long_Integer is
      Before_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Before);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GArray_Bsearch_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "bsearch", 3372222236,
         Self.Value.Native'Address, [Value.Value.Native'Address, Before_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Bsearch;

   GArray_Bsearch_Custom_Method : Runtime.Builtin_Method_Cache;

   function Bsearch_Custom
     (Self   : Godot.GArray;
      Value  : Godot.Variant;
      Func   : Godot.Callable;
      Before : Boolean := True) return Long_Long_Integer is
      Before_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Before);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GArray_Bsearch_Custom_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "bsearch_custom",
         161317131, Self.Value.Native'Address, [Value.Value.Native'Address, Func.Value.Native'Address,
         Before_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Bsearch_Custom;

   GArray_Reverse_Value_Method : Runtime.Builtin_Method_Cache;

   procedure Reverse_Value (Self : in out Godot.GArray) is
   begin
      Runtime.Call_Builtin (GArray_Reverse_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "reverse", 3218959716,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reverse_Value;

   GArray_Duplicate_Method : Runtime.Builtin_Method_Cache;

   function Duplicate (Self : Godot.GArray; Deep : Boolean := False) return Godot.GArray is
      Deep_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Deep);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call_Builtin (GArray_Duplicate_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "duplicate", 636440122,
         Self.Value.Native'Address, [Deep_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Duplicate;

   GArray_Duplicate_Deep_Method : Runtime.Builtin_Method_Cache;

   function Duplicate_Deep (Self : Godot.GArray; Deep_Subresources_Mode : Long_Long_Integer := 1) return Godot.GArray is
      Deep_Subresources_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Deep_Subresources_Mode);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call_Builtin (GArray_Duplicate_Deep_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "duplicate_deep",
         1949240801, Self.Value.Native'Address, [Deep_Subresources_Mode_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Duplicate_Deep;

   GArray_Slice_Method : Runtime.Builtin_Method_Cache;

   function Slice
     (Self        : Godot.GArray;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647;
      Step        : Long_Long_Integer := 1;
      Deep        : Boolean := False) return Godot.GArray is
      Begin_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Begin_Value);
      End_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (End_Value);
      Step_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Step);
      Deep_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Deep);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call_Builtin (GArray_Slice_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "slice", 1393718243,
         Self.Value.Native'Address, [Begin_Value_Argument'Address, End_Value_Argument'Address, Step_Argument'Address,
         Deep_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Slice;

   GArray_Filter_Method : Runtime.Builtin_Method_Cache;

   function Filter (Self : Godot.GArray; Callable_Value : Godot.Callable) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call_Builtin (GArray_Filter_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "filter", 4075186556,
         Self.Value.Native'Address, [Callable_Value.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Filter;

   GArray_Map_Method : Runtime.Builtin_Method_Cache;

   function Map (Self : Godot.GArray; Callable_Value : Godot.Callable) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call_Builtin (GArray_Map_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "map", 4075186556,
         Self.Value.Native'Address, [Callable_Value.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Map;

   GArray_Reduce_Method : Runtime.Builtin_Method_Cache;

   function Reduce
     (Self           : Godot.GArray;
      Callable_Value : Godot.Callable;
      Accum          : Godot.Variant := Godot.NIL) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (GArray_Reduce_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "reduce", 4272450342,
         Self.Value.Native'Address, [Callable_Value.Value.Native'Address, Accum.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Reduce;

   GArray_Any_Method : Runtime.Builtin_Method_Cache;

   function Any (Self : Godot.GArray; Callable_Value : Godot.Callable) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GArray_Any_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "any", 4129521963,
         Self.Value.Native'Address, [Callable_Value.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Any;

   GArray_All_Value_Method : Runtime.Builtin_Method_Cache;

   function All_Value (Self : Godot.GArray; Callable_Value : Godot.Callable) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GArray_All_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "all", 4129521963,
         Self.Value.Native'Address, [Callable_Value.Value.Native'Address], Result'Address);
      return Result /= 0;
   end All_Value;

   GArray_Max_Method : Runtime.Builtin_Method_Cache;

   function Max (Self : Godot.GArray) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (GArray_Max_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "max", 1460142086,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Max;

   GArray_Min_Method : Runtime.Builtin_Method_Cache;

   function Min (Self : Godot.GArray) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (GArray_Min_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "min", 1460142086,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Min;

   GArray_Is_Typed_Method : Runtime.Builtin_Method_Cache;

   function Is_Typed (Self : Godot.GArray) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GArray_Is_Typed_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "is_typed", 3918633141,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Typed;

   GArray_Is_Same_Typed_Method : Runtime.Builtin_Method_Cache;

   function Is_Same_Typed (Self : Godot.GArray; Array_Value : Godot.GArray) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GArray_Is_Same_Typed_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "is_same_typed",
         2988181878, Self.Value.Native'Address, [Array_Value.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Same_Typed;

   GArray_Get_Typed_Builtin_Method : Runtime.Builtin_Method_Cache;

   function Get_Typed_Builtin (Self : Godot.GArray) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (GArray_Get_Typed_Builtin_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "get_typed_builtin",
         3173160232, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Typed_Builtin;

   GArray_Get_Typed_Class_Name_Method : Runtime.Builtin_Method_Cache;

   function Get_Typed_Class_Name (Self : Godot.GArray) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call_Builtin (GArray_Get_Typed_Class_Name_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY,
         "get_typed_class_name", 1825232092, Self.Value.Native'Address, Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Typed_Class_Name;

   GArray_Get_Typed_Script_Method : Runtime.Builtin_Method_Cache;

   function Get_Typed_Script (Self : Godot.GArray) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (GArray_Get_Typed_Script_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "get_typed_script",
         1460142086, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Typed_Script;

   GArray_Make_Read_Only_Method : Runtime.Builtin_Method_Cache;

   procedure Make_Read_Only (Self : in out Godot.GArray) is
   begin
      Runtime.Call_Builtin (GArray_Make_Read_Only_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "make_read_only",
         3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Make_Read_Only;

   GArray_Is_Read_Only_Method : Runtime.Builtin_Method_Cache;

   function Is_Read_Only (Self : Godot.GArray) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (GArray_Is_Read_Only_Method, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, "is_read_only",
         3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Read_Only;

   GArray_EQUAL_GArray : Runtime.Operator_Cache;

   function "=" (Left : Godot.GArray; Right : Godot.GArray) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (GArray_EQUAL_GArray, Thin.GDEXTENSION_VARIANT_OP_EQUAL, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY,
         Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, Left.Value.Native'Address, Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "=";

   GArray_LESS_GArray : Runtime.Operator_Cache;

   function "<" (Left : Godot.GArray; Right : Godot.GArray) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (GArray_LESS_GArray, Thin.GDEXTENSION_VARIANT_OP_LESS, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY,
         Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, Left.Value.Native'Address, Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "<";

   GArray_LESS_EQUAL_GArray : Runtime.Operator_Cache;

   function "<=" (Left : Godot.GArray; Right : Godot.GArray) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (GArray_LESS_EQUAL_GArray, Thin.GDEXTENSION_VARIANT_OP_LESS_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, Left.Value.Native'Address,
         Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "<=";

   GArray_GREATER_GArray : Runtime.Operator_Cache;

   function ">" (Left : Godot.GArray; Right : Godot.GArray) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (GArray_GREATER_GArray, Thin.GDEXTENSION_VARIANT_OP_GREATER,
         Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, Left.Value.Native'Address,
         Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end ">";

   GArray_GREATER_EQUAL_GArray : Runtime.Operator_Cache;

   function ">=" (Left : Godot.GArray; Right : Godot.GArray) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (GArray_GREATER_EQUAL_GArray, Thin.GDEXTENSION_VARIANT_OP_GREATER_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, Left.Value.Native'Address,
         Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end ">=";

   GArray_ADD_GArray : Runtime.Operator_Cache;

   function "+" (Left : Godot.GArray; Right : Godot.GArray) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Evaluate (GArray_ADD_GArray, Thin.GDEXTENSION_VARIANT_OP_ADD, Thin.GDEXTENSION_VARIANT_TYPE_ARRAY,
         Thin.GDEXTENSION_VARIANT_TYPE_ARRAY, Left.Value.Native'Address, Right.Value.Native'Address,
         Result.Value.Native'Address);
      return Result;
   end "+";

   PackedByteArray_Constructor_2 : Runtime.Constructor_Cache;

   function To_PackedByteArray (From : Godot.GArray) return Godot.PackedByteArray is
   begin
      return Result : Godot.PackedByteArray do
         Runtime.Destroy (PackedByteArray_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (PackedByteArray_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, 2,
            Result.Value.Native'Address, [From.Value.Native'Address]);
      end return;
   end To_PackedByteArray;

   PackedByteArray_Get_Method : Runtime.Builtin_Method_Cache;

   function Get (Self : Godot.PackedByteArray; Index : Long_Long_Integer) return Long_Long_Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Get_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, "get",
         4103005248, Self.Value.Native'Address, [Index_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Get;

   PackedByteArray_Set_Method : Runtime.Builtin_Method_Cache;

   procedure Set
     (Self  : in out Godot.PackedByteArray;
      Index : Long_Long_Integer;
      Value : Long_Long_Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call_Builtin (PackedByteArray_Set_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, "set",
         3638975848, Self.Value.Native'Address, [Index_Argument'Address, Value_Argument'Address], System.Null_Address);
   end Set;

   PackedByteArray_Size_Method : Runtime.Builtin_Method_Cache;

   function Size (Self : Godot.PackedByteArray) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Size_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, "size",
         3173160232, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Size;

   PackedByteArray_Is_Empty_Method : Runtime.Builtin_Method_Cache;

   function Is_Empty (Self : Godot.PackedByteArray) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Is_Empty_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "is_empty", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Empty;

   PackedByteArray_Push_Back_Method : Runtime.Builtin_Method_Cache;

   function Push_Back (Self : in out Godot.PackedByteArray; Value : Long_Long_Integer) return Boolean is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Push_Back_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "push_back", 694024632, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Push_Back;

   procedure Push_Back (Self : in out Godot.PackedByteArray; Value : Long_Long_Integer) is
      Failed : constant Boolean := Push_Back (Self => Self, Value => Value);
   begin
      if Failed then
         raise Godot_Error with "PackedByteArray.push_back: cannot allocate the array";
      end if;
   end Push_Back;

   PackedByteArray_Append_Method : Runtime.Builtin_Method_Cache;

   function Append (Self : in out Godot.PackedByteArray; Value : Long_Long_Integer) return Boolean is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Append_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, "append",
         694024632, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Append;

   procedure Append (Self : in out Godot.PackedByteArray; Value : Long_Long_Integer) is
      Failed : constant Boolean := Append (Self => Self, Value => Value);
   begin
      if Failed then
         raise Godot_Error with "PackedByteArray.append: cannot allocate the array";
      end if;
   end Append;

   PackedByteArray_Append_Array_Method : Runtime.Builtin_Method_Cache;

   procedure Append_Array (Self : in out Godot.PackedByteArray; Array_Value : Godot.PackedByteArray) is
   begin
      Runtime.Call_Builtin (PackedByteArray_Append_Array_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "append_array", 791097111, Self.Value.Native'Address, [Array_Value.Value.Native'Address], System.Null_Address);
   end Append_Array;

   PackedByteArray_Remove_At_Method : Runtime.Builtin_Method_Cache;

   procedure Remove_At (Self : in out Godot.PackedByteArray; Index : Long_Long_Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call_Builtin (PackedByteArray_Remove_At_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "remove_at", 2823966027, Self.Value.Native'Address, [Index_Argument'Address], System.Null_Address);
   end Remove_At;

   PackedByteArray_Insert_Method : Runtime.Builtin_Method_Cache;

   function Insert
     (Self     : in out Godot.PackedByteArray;
      At_Index : Long_Long_Integer;
      Value    : Long_Long_Integer) return Long_Long_Integer is
      At_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (At_Index);
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Insert_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, "insert",
         1487112728, Self.Value.Native'Address, [At_Index_Argument'Address, Value_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Insert;

   PackedByteArray_Fill_Method : Runtime.Builtin_Method_Cache;

   procedure Fill (Self : in out Godot.PackedByteArray; Value : Long_Long_Integer) is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call_Builtin (PackedByteArray_Fill_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, "fill",
         2823966027, Self.Value.Native'Address, [Value_Argument'Address], System.Null_Address);
   end Fill;

   PackedByteArray_Resize_Method : Runtime.Builtin_Method_Cache;

   function Resize (Self : in out Godot.PackedByteArray; New_Size : Long_Long_Integer) return Long_Long_Integer is
      New_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (New_Size);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Resize_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, "resize",
         848867239, Self.Value.Native'Address, [New_Size_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Resize;

   procedure Resize (Self : in out Godot.PackedByteArray; New_Size : Long_Long_Integer) is
      Failed : constant Long_Long_Integer := Resize (Self => Self, New_Size => New_Size);
   begin
      if Failed /= 0 then
         raise Godot_Error with "PackedByteArray.resize: cannot allocate the array";
      end if;
   end Resize;

   PackedByteArray_Clear_Method : Runtime.Builtin_Method_Cache;

   procedure Clear (Self : in out Godot.PackedByteArray) is
   begin
      Runtime.Call_Builtin (PackedByteArray_Clear_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, "clear",
         3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   PackedByteArray_Has_Method : Runtime.Builtin_Method_Cache;

   function Has (Self : Godot.PackedByteArray; Value : Long_Long_Integer) return Boolean is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Has_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, "has",
         931488181, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Has;

   PackedByteArray_Reverse_Value_Method : Runtime.Builtin_Method_Cache;

   procedure Reverse_Value (Self : in out Godot.PackedByteArray) is
   begin
      Runtime.Call_Builtin (PackedByteArray_Reverse_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "reverse", 3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reverse_Value;

   PackedByteArray_Slice_Method : Runtime.Builtin_Method_Cache;

   function Slice
     (Self        : Godot.PackedByteArray;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedByteArray is
      Begin_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Begin_Value);
      End_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (End_Value);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (PackedByteArray_Slice_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, "slice",
         2278869132, Self.Value.Native'Address, [Begin_Value_Argument'Address, End_Value_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Slice;

   PackedByteArray_Sort_Method : Runtime.Builtin_Method_Cache;

   procedure Sort (Self : in out Godot.PackedByteArray) is
   begin
      Runtime.Call_Builtin (PackedByteArray_Sort_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, "sort",
         3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Sort;

   PackedByteArray_Bsearch_Method : Runtime.Builtin_Method_Cache;

   function Bsearch
     (Self   : Godot.PackedByteArray;
      Value  : Long_Long_Integer;
      Before : Boolean := True) return Long_Long_Integer is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Before_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Before);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Bsearch_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "bsearch", 954237325, Self.Value.Native'Address, [Value_Argument'Address, Before_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Bsearch;

   PackedByteArray_Duplicate_Method : Runtime.Builtin_Method_Cache;

   function Duplicate (Self : Godot.PackedByteArray) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (PackedByteArray_Duplicate_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "duplicate", 247621236, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Duplicate;

   PackedByteArray_Find_Method : Runtime.Builtin_Method_Cache;

   function Find
     (Self  : Godot.PackedByteArray;
      Value : Long_Long_Integer;
      From  : Long_Long_Integer := 0) return Long_Long_Integer is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Find_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, "find",
         2984303840, Self.Value.Native'Address, [Value_Argument'Address, From_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Find;

   PackedByteArray_Rfind_Method : Runtime.Builtin_Method_Cache;

   function Rfind
     (Self  : Godot.PackedByteArray;
      Value : Long_Long_Integer;
      From  : Long_Long_Integer := -1) return Long_Long_Integer is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Rfind_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, "rfind",
         2984303840, Self.Value.Native'Address, [Value_Argument'Address, From_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Rfind;

   PackedByteArray_Count_Method : Runtime.Builtin_Method_Cache;

   function Count (Self : Godot.PackedByteArray; Value : Long_Long_Integer) return Long_Long_Integer is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Count_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, "count",
         4103005248, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Count;

   PackedByteArray_Erase_Method : Runtime.Builtin_Method_Cache;

   function Erase (Self : in out Godot.PackedByteArray; Value : Long_Long_Integer) return Boolean is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Erase_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, "erase",
         694024632, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Erase;

   PackedByteArray_Get_String_From_Ascii_Method : Runtime.Builtin_Method_Cache;

   function Get_String_From_Ascii (Self : Godot.PackedByteArray) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (PackedByteArray_Get_String_From_Ascii_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, "get_string_from_ascii", 3942272618,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_String_From_Ascii;

   PackedByteArray_Get_String_From_Utf_8_Method : Runtime.Builtin_Method_Cache;

   function Get_String_From_Utf_8 (Self : Godot.PackedByteArray) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (PackedByteArray_Get_String_From_Utf_8_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, "get_string_from_utf8", 3942272618,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_String_From_Utf_8;

   PackedByteArray_Get_String_From_Utf_16_Method : Runtime.Builtin_Method_Cache;

   function Get_String_From_Utf_16 (Self : Godot.PackedByteArray) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (PackedByteArray_Get_String_From_Utf_16_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, "get_string_from_utf16", 3942272618,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_String_From_Utf_16;

   PackedByteArray_Get_String_From_Utf_32_Method : Runtime.Builtin_Method_Cache;

   function Get_String_From_Utf_32 (Self : Godot.PackedByteArray) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (PackedByteArray_Get_String_From_Utf_32_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, "get_string_from_utf32", 3942272618,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_String_From_Utf_32;

   PackedByteArray_Get_String_From_Wchar_Method : Runtime.Builtin_Method_Cache;

   function Get_String_From_Wchar (Self : Godot.PackedByteArray) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (PackedByteArray_Get_String_From_Wchar_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, "get_string_from_wchar", 3942272618,
         Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_String_From_Wchar;

   PackedByteArray_Get_String_From_Multibyte_Char_Method : Runtime.Builtin_Method_Cache;

   function Get_String_From_Multibyte_Char
     (Self     : Godot.PackedByteArray;
      Encoding : Godot.GString := +"") return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (PackedByteArray_Get_String_From_Multibyte_Char_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, "get_string_from_multibyte_char", 3134094431,
         Self.Value.Native'Address, [Encoding.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_String_From_Multibyte_Char;

   PackedByteArray_Hex_Encode_Method : Runtime.Builtin_Method_Cache;

   function Hex_Encode (Self : Godot.PackedByteArray) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (PackedByteArray_Hex_Encode_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "hex_encode", 3942272618, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Hex_Encode;

   PackedByteArray_Compress_Method : Runtime.Builtin_Method_Cache;

   function Compress
     (Self             : Godot.PackedByteArray;
      Compression_Mode : Long_Long_Integer := 0) return Godot.PackedByteArray is
      Compression_Mode_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Compression_Mode);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (PackedByteArray_Compress_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "compress", 1845905913, Self.Value.Native'Address, [Compression_Mode_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Compress;

   PackedByteArray_Decompress_Method : Runtime.Builtin_Method_Cache;

   function Decompress
     (Self             : Godot.PackedByteArray;
      Buffer_Size      : Long_Long_Integer;
      Compression_Mode : Long_Long_Integer := 0) return Godot.PackedByteArray is
      Buffer_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Buffer_Size);
      Compression_Mode_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Compression_Mode);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (PackedByteArray_Decompress_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "decompress", 2278869132, Self.Value.Native'Address, [Buffer_Size_Argument'Address,
         Compression_Mode_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Decompress;

   PackedByteArray_Decompress_Dynamic_Method : Runtime.Builtin_Method_Cache;

   function Decompress_Dynamic
     (Self             : Godot.PackedByteArray;
      Max_Output_Size  : Long_Long_Integer;
      Compression_Mode : Long_Long_Integer := 0) return Godot.PackedByteArray is
      Max_Output_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Output_Size);
      Compression_Mode_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Compression_Mode);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (PackedByteArray_Decompress_Dynamic_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, "decompress_dynamic", 2278869132, Self.Value.Native'Address,
         [Max_Output_Size_Argument'Address, Compression_Mode_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Decompress_Dynamic;

   PackedByteArray_Decode_U_8_Method : Runtime.Builtin_Method_Cache;

   function Decode_U_8 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Decode_U_8_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "decode_u8", 4103005248, Self.Value.Native'Address, [Byte_Offset_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Decode_U_8;

   PackedByteArray_Decode_S_8_Method : Runtime.Builtin_Method_Cache;

   function Decode_S_8 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Decode_S_8_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "decode_s8", 4103005248, Self.Value.Native'Address, [Byte_Offset_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Decode_S_8;

   PackedByteArray_Decode_U_16_Method : Runtime.Builtin_Method_Cache;

   function Decode_U_16 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Decode_U_16_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "decode_u16", 4103005248, Self.Value.Native'Address, [Byte_Offset_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Decode_U_16;

   PackedByteArray_Decode_S_16_Method : Runtime.Builtin_Method_Cache;

   function Decode_S_16 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Decode_S_16_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "decode_s16", 4103005248, Self.Value.Native'Address, [Byte_Offset_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Decode_S_16;

   PackedByteArray_Decode_U_32_Method : Runtime.Builtin_Method_Cache;

   function Decode_U_32 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Decode_U_32_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "decode_u32", 4103005248, Self.Value.Native'Address, [Byte_Offset_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Decode_U_32;

   PackedByteArray_Decode_S_32_Method : Runtime.Builtin_Method_Cache;

   function Decode_S_32 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Decode_S_32_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "decode_s32", 4103005248, Self.Value.Native'Address, [Byte_Offset_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Decode_S_32;

   PackedByteArray_Decode_U_64_Method : Runtime.Builtin_Method_Cache;

   function Decode_U_64 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Decode_U_64_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "decode_u64", 4103005248, Self.Value.Native'Address, [Byte_Offset_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Decode_U_64;

   PackedByteArray_Decode_S_64_Method : Runtime.Builtin_Method_Cache;

   function Decode_S_64 (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Long_Integer is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Decode_S_64_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "decode_s64", 4103005248, Self.Value.Native'Address, [Byte_Offset_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Decode_S_64;

   PackedByteArray_Decode_Half_Method : Runtime.Builtin_Method_Cache;

   function Decode_Half (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Float is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Decode_Half_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "decode_half", 1401583798, Self.Value.Native'Address, [Byte_Offset_Argument'Address], Result'Address);
      return Result;
   end Decode_Half;

   PackedByteArray_Decode_Float_Method : Runtime.Builtin_Method_Cache;

   function Decode_Float (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Float is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Decode_Float_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "decode_float", 1401583798, Self.Value.Native'Address, [Byte_Offset_Argument'Address], Result'Address);
      return Result;
   end Decode_Float;

   PackedByteArray_Decode_Double_Method : Runtime.Builtin_Method_Cache;

   function Decode_Double (Self : Godot.PackedByteArray; Byte_Offset : Long_Long_Integer) return Long_Float is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Decode_Double_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "decode_double", 1401583798, Self.Value.Native'Address, [Byte_Offset_Argument'Address], Result'Address);
      return Result;
   end Decode_Double;

   PackedByteArray_Has_Encoded_Var_Method : Runtime.Builtin_Method_Cache;

   function Has_Encoded_Var
     (Self          : Godot.PackedByteArray;
      Byte_Offset   : Long_Long_Integer;
      Allow_Objects : Boolean := False) return Boolean is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Allow_Objects_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Objects);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Has_Encoded_Var_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "has_encoded_var", 2914632957, Self.Value.Native'Address, [Byte_Offset_Argument'Address,
         Allow_Objects_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Encoded_Var;

   PackedByteArray_Decode_Var_Method : Runtime.Builtin_Method_Cache;

   function Decode_Var
     (Self          : Godot.PackedByteArray;
      Byte_Offset   : Long_Long_Integer;
      Allow_Objects : Boolean := False) return Godot.Variant is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Allow_Objects_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Objects);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Builtin (PackedByteArray_Decode_Var_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "decode_var", 1740420038, Self.Value.Native'Address, [Byte_Offset_Argument'Address,
         Allow_Objects_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Decode_Var;

   PackedByteArray_Decode_Var_Size_Method : Runtime.Builtin_Method_Cache;

   function Decode_Var_Size
     (Self          : Godot.PackedByteArray;
      Byte_Offset   : Long_Long_Integer;
      Allow_Objects : Boolean := False) return Long_Long_Integer is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Allow_Objects_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Objects);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Decode_Var_Size_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "decode_var_size", 954237325, Self.Value.Native'Address, [Byte_Offset_Argument'Address,
         Allow_Objects_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Decode_Var_Size;

   PackedByteArray_To_Int_32_Array_Method : Runtime.Builtin_Method_Cache;

   function To_Int_32_Array (Self : Godot.PackedByteArray) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call_Builtin (PackedByteArray_To_Int_32_Array_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "to_int32_array", 3158844420, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Int_32_Array;

   PackedByteArray_To_Int_64_Array_Method : Runtime.Builtin_Method_Cache;

   function To_Int_64_Array (Self : Godot.PackedByteArray) return Godot.PackedInt64Array is
      Result : aliased Godot.PackedInt64Array;
   begin
      Runtime.Call_Builtin (PackedByteArray_To_Int_64_Array_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "to_int64_array", 1961294120, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Int_64_Array;

   PackedByteArray_To_Float_32_Array_Method : Runtime.Builtin_Method_Cache;

   function To_Float_32_Array (Self : Godot.PackedByteArray) return Godot.PackedFloat32Array is
      Result : aliased Godot.PackedFloat32Array;
   begin
      Runtime.Call_Builtin (PackedByteArray_To_Float_32_Array_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "to_float32_array", 3575107827, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Float_32_Array;

   PackedByteArray_To_Float_64_Array_Method : Runtime.Builtin_Method_Cache;

   function To_Float_64_Array (Self : Godot.PackedByteArray) return Godot.PackedFloat64Array is
      Result : aliased Godot.PackedFloat64Array;
   begin
      Runtime.Call_Builtin (PackedByteArray_To_Float_64_Array_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "to_float64_array", 1627308337, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Float_64_Array;

   PackedByteArray_To_Vector_2_Array_Method : Runtime.Builtin_Method_Cache;

   function To_Vector_2_Array (Self : Godot.PackedByteArray) return Godot.PackedVector2Array is
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call_Builtin (PackedByteArray_To_Vector_2_Array_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "to_vector2_array", 1660374357, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Vector_2_Array;

   PackedByteArray_To_Vector_3_Array_Method : Runtime.Builtin_Method_Cache;

   function To_Vector_3_Array (Self : Godot.PackedByteArray) return Godot.PackedVector3Array is
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call_Builtin (PackedByteArray_To_Vector_3_Array_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "to_vector3_array", 4171207452, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Vector_3_Array;

   PackedByteArray_To_Vector_4_Array_Method : Runtime.Builtin_Method_Cache;

   function To_Vector_4_Array (Self : Godot.PackedByteArray) return Godot.PackedVector4Array is
      Result : aliased Godot.PackedVector4Array;
   begin
      Runtime.Call_Builtin (PackedByteArray_To_Vector_4_Array_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "to_vector4_array", 146203628, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Vector_4_Array;

   PackedByteArray_To_Color_Array_Method : Runtime.Builtin_Method_Cache;

   function To_Color_Array (Self : Godot.PackedByteArray) return Godot.PackedColorArray is
      Result : aliased Godot.PackedColorArray;
   begin
      Runtime.Call_Builtin (PackedByteArray_To_Color_Array_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "to_color_array", 3072026941, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Color_Array;

   PackedByteArray_Bswap_16_Method : Runtime.Builtin_Method_Cache;

   procedure Bswap_16
     (Self   : in out Godot.PackedByteArray;
      Offset : Long_Long_Integer := 0;
      Count  : Long_Long_Integer := -1) is
      Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset);
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call_Builtin (PackedByteArray_Bswap_16_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "bswap16", 3638975848, Self.Value.Native'Address, [Offset_Argument'Address, Count_Argument'Address],
         System.Null_Address);
   end Bswap_16;

   PackedByteArray_Bswap_32_Method : Runtime.Builtin_Method_Cache;

   procedure Bswap_32
     (Self   : in out Godot.PackedByteArray;
      Offset : Long_Long_Integer := 0;
      Count  : Long_Long_Integer := -1) is
      Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset);
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call_Builtin (PackedByteArray_Bswap_32_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "bswap32", 3638975848, Self.Value.Native'Address, [Offset_Argument'Address, Count_Argument'Address],
         System.Null_Address);
   end Bswap_32;

   PackedByteArray_Bswap_64_Method : Runtime.Builtin_Method_Cache;

   procedure Bswap_64
     (Self   : in out Godot.PackedByteArray;
      Offset : Long_Long_Integer := 0;
      Count  : Long_Long_Integer := -1) is
      Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset);
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call_Builtin (PackedByteArray_Bswap_64_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "bswap64", 3638975848, Self.Value.Native'Address, [Offset_Argument'Address, Count_Argument'Address],
         System.Null_Address);
   end Bswap_64;

   PackedByteArray_Encode_U_8_Method : Runtime.Builtin_Method_Cache;

   procedure Encode_U_8
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer) is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call_Builtin (PackedByteArray_Encode_U_8_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "encode_u8", 3638975848, Self.Value.Native'Address, [Byte_Offset_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Encode_U_8;

   PackedByteArray_Encode_S_8_Method : Runtime.Builtin_Method_Cache;

   procedure Encode_S_8
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer) is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call_Builtin (PackedByteArray_Encode_S_8_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "encode_s8", 3638975848, Self.Value.Native'Address, [Byte_Offset_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Encode_S_8;

   PackedByteArray_Encode_U_16_Method : Runtime.Builtin_Method_Cache;

   procedure Encode_U_16
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer) is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call_Builtin (PackedByteArray_Encode_U_16_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "encode_u16", 3638975848, Self.Value.Native'Address, [Byte_Offset_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Encode_U_16;

   PackedByteArray_Encode_S_16_Method : Runtime.Builtin_Method_Cache;

   procedure Encode_S_16
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer) is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call_Builtin (PackedByteArray_Encode_S_16_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "encode_s16", 3638975848, Self.Value.Native'Address, [Byte_Offset_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Encode_S_16;

   PackedByteArray_Encode_U_32_Method : Runtime.Builtin_Method_Cache;

   procedure Encode_U_32
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer) is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call_Builtin (PackedByteArray_Encode_U_32_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "encode_u32", 3638975848, Self.Value.Native'Address, [Byte_Offset_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Encode_U_32;

   PackedByteArray_Encode_S_32_Method : Runtime.Builtin_Method_Cache;

   procedure Encode_S_32
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer) is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call_Builtin (PackedByteArray_Encode_S_32_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "encode_s32", 3638975848, Self.Value.Native'Address, [Byte_Offset_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Encode_S_32;

   PackedByteArray_Encode_U_64_Method : Runtime.Builtin_Method_Cache;

   procedure Encode_U_64
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer) is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call_Builtin (PackedByteArray_Encode_U_64_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "encode_u64", 3638975848, Self.Value.Native'Address, [Byte_Offset_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Encode_U_64;

   PackedByteArray_Encode_S_64_Method : Runtime.Builtin_Method_Cache;

   procedure Encode_S_64
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Long_Integer) is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call_Builtin (PackedByteArray_Encode_S_64_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "encode_s64", 3638975848, Self.Value.Native'Address, [Byte_Offset_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Encode_S_64;

   PackedByteArray_Encode_Half_Method : Runtime.Builtin_Method_Cache;

   procedure Encode_Half
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Float) is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Value_Argument : aliased constant Long_Float := Value;
   begin
      Runtime.Call_Builtin (PackedByteArray_Encode_Half_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "encode_half", 1113000516, Self.Value.Native'Address, [Byte_Offset_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Encode_Half;

   PackedByteArray_Encode_Float_Method : Runtime.Builtin_Method_Cache;

   procedure Encode_Float
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Float) is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Value_Argument : aliased constant Long_Float := Value;
   begin
      Runtime.Call_Builtin (PackedByteArray_Encode_Float_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "encode_float", 1113000516, Self.Value.Native'Address, [Byte_Offset_Argument'Address,
         Value_Argument'Address], System.Null_Address);
   end Encode_Float;

   PackedByteArray_Encode_Double_Method : Runtime.Builtin_Method_Cache;

   procedure Encode_Double
     (Self        : in out Godot.PackedByteArray;
      Byte_Offset : Long_Long_Integer;
      Value       : Long_Float) is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Value_Argument : aliased constant Long_Float := Value;
   begin
      Runtime.Call_Builtin (PackedByteArray_Encode_Double_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "encode_double", 1113000516, Self.Value.Native'Address, [Byte_Offset_Argument'Address,
         Value_Argument'Address], System.Null_Address);
   end Encode_Double;

   PackedByteArray_Encode_Var_Method : Runtime.Builtin_Method_Cache;

   function Encode_Var
     (Self          : in out Godot.PackedByteArray;
      Byte_Offset   : Long_Long_Integer;
      Value         : Godot.Variant;
      Allow_Objects : Boolean := False) return Long_Long_Integer is
      Byte_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Byte_Offset);
      Allow_Objects_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Objects);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedByteArray_Encode_Var_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         "encode_var", 2604460497, Self.Value.Native'Address, [Byte_Offset_Argument'Address,
         Value.Value.Native'Address, Allow_Objects_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Encode_Var;

   PackedByteArray_EQUAL_PackedByteArray : Runtime.Operator_Cache;

   function "=" (Left : Godot.PackedByteArray; Right : Godot.PackedByteArray) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (PackedByteArray_EQUAL_PackedByteArray, Thin.GDEXTENSION_VARIANT_OP_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         Left.Value.Native'Address, Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "=";

   PackedByteArray_ADD_PackedByteArray : Runtime.Operator_Cache;

   function "+" (Left : Godot.PackedByteArray; Right : Godot.PackedByteArray) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Evaluate (PackedByteArray_ADD_PackedByteArray, Thin.GDEXTENSION_VARIANT_OP_ADD,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_BYTE_ARRAY,
         Left.Value.Native'Address, Right.Value.Native'Address, Result.Value.Native'Address);
      return Result;
   end "+";

   PackedInt32Array_Constructor_2 : Runtime.Constructor_Cache;

   function To_PackedInt32Array (From : Godot.GArray) return Godot.PackedInt32Array is
   begin
      return Result : Godot.PackedInt32Array do
         Runtime.Destroy (PackedInt32Array_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (PackedInt32Array_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY, 2,
            Result.Value.Native'Address, [From.Value.Native'Address]);
      end return;
   end To_PackedInt32Array;

   PackedInt32Array_Get_Method : Runtime.Builtin_Method_Cache;

   function Get (Self : Godot.PackedInt32Array; Index : Long_Long_Integer) return Long_Long_Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedInt32Array_Get_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY, "get",
         4103005248, Self.Value.Native'Address, [Index_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Get;

   PackedInt32Array_Set_Method : Runtime.Builtin_Method_Cache;

   procedure Set
     (Self  : in out Godot.PackedInt32Array;
      Index : Long_Long_Integer;
      Value : Long_Long_Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call_Builtin (PackedInt32Array_Set_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY, "set",
         3638975848, Self.Value.Native'Address, [Index_Argument'Address, Value_Argument'Address], System.Null_Address);
   end Set;

   PackedInt32Array_Size_Method : Runtime.Builtin_Method_Cache;

   function Size (Self : Godot.PackedInt32Array) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedInt32Array_Size_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY, "size",
         3173160232, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Size;

   PackedInt32Array_Is_Empty_Method : Runtime.Builtin_Method_Cache;

   function Is_Empty (Self : Godot.PackedInt32Array) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedInt32Array_Is_Empty_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY,
         "is_empty", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Empty;

   PackedInt32Array_Push_Back_Method : Runtime.Builtin_Method_Cache;

   function Push_Back (Self : in out Godot.PackedInt32Array; Value : Long_Long_Integer) return Boolean is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedInt32Array_Push_Back_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY,
         "push_back", 694024632, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Push_Back;

   procedure Push_Back (Self : in out Godot.PackedInt32Array; Value : Long_Long_Integer) is
      Failed : constant Boolean := Push_Back (Self => Self, Value => Value);
   begin
      if Failed then
         raise Godot_Error with "PackedInt32Array.push_back: cannot allocate the array";
      end if;
   end Push_Back;

   PackedInt32Array_Append_Method : Runtime.Builtin_Method_Cache;

   function Append (Self : in out Godot.PackedInt32Array; Value : Long_Long_Integer) return Boolean is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedInt32Array_Append_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY,
         "append", 694024632, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Append;

   procedure Append (Self : in out Godot.PackedInt32Array; Value : Long_Long_Integer) is
      Failed : constant Boolean := Append (Self => Self, Value => Value);
   begin
      if Failed then
         raise Godot_Error with "PackedInt32Array.append: cannot allocate the array";
      end if;
   end Append;

   PackedInt32Array_Append_Array_Method : Runtime.Builtin_Method_Cache;

   procedure Append_Array (Self : in out Godot.PackedInt32Array; Array_Value : Godot.PackedInt32Array) is
   begin
      Runtime.Call_Builtin (PackedInt32Array_Append_Array_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY,
         "append_array", 1087733270, Self.Value.Native'Address, [Array_Value.Value.Native'Address],
         System.Null_Address);
   end Append_Array;

   PackedInt32Array_Remove_At_Method : Runtime.Builtin_Method_Cache;

   procedure Remove_At (Self : in out Godot.PackedInt32Array; Index : Long_Long_Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call_Builtin (PackedInt32Array_Remove_At_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY,
         "remove_at", 2823966027, Self.Value.Native'Address, [Index_Argument'Address], System.Null_Address);
   end Remove_At;

   PackedInt32Array_Insert_Method : Runtime.Builtin_Method_Cache;

   function Insert
     (Self     : in out Godot.PackedInt32Array;
      At_Index : Long_Long_Integer;
      Value    : Long_Long_Integer) return Long_Long_Integer is
      At_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (At_Index);
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedInt32Array_Insert_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY,
         "insert", 1487112728, Self.Value.Native'Address, [At_Index_Argument'Address, Value_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Insert;

   PackedInt32Array_Fill_Method : Runtime.Builtin_Method_Cache;

   procedure Fill (Self : in out Godot.PackedInt32Array; Value : Long_Long_Integer) is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call_Builtin (PackedInt32Array_Fill_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY, "fill",
         2823966027, Self.Value.Native'Address, [Value_Argument'Address], System.Null_Address);
   end Fill;

   PackedInt32Array_Resize_Method : Runtime.Builtin_Method_Cache;

   function Resize (Self : in out Godot.PackedInt32Array; New_Size : Long_Long_Integer) return Long_Long_Integer is
      New_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (New_Size);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedInt32Array_Resize_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY,
         "resize", 848867239, Self.Value.Native'Address, [New_Size_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Resize;

   procedure Resize (Self : in out Godot.PackedInt32Array; New_Size : Long_Long_Integer) is
      Failed : constant Long_Long_Integer := Resize (Self => Self, New_Size => New_Size);
   begin
      if Failed /= 0 then
         raise Godot_Error with "PackedInt32Array.resize: cannot allocate the array";
      end if;
   end Resize;

   PackedInt32Array_Clear_Method : Runtime.Builtin_Method_Cache;

   procedure Clear (Self : in out Godot.PackedInt32Array) is
   begin
      Runtime.Call_Builtin (PackedInt32Array_Clear_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY, "clear",
         3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   PackedInt32Array_Has_Method : Runtime.Builtin_Method_Cache;

   function Has (Self : Godot.PackedInt32Array; Value : Long_Long_Integer) return Boolean is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedInt32Array_Has_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY, "has",
         931488181, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Has;

   PackedInt32Array_Reverse_Value_Method : Runtime.Builtin_Method_Cache;

   procedure Reverse_Value (Self : in out Godot.PackedInt32Array) is
   begin
      Runtime.Call_Builtin (PackedInt32Array_Reverse_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY,
         "reverse", 3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reverse_Value;

   PackedInt32Array_Slice_Method : Runtime.Builtin_Method_Cache;

   function Slice
     (Self        : Godot.PackedInt32Array;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedInt32Array is
      Begin_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Begin_Value);
      End_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (End_Value);
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call_Builtin (PackedInt32Array_Slice_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY, "slice",
         1216021098, Self.Value.Native'Address, [Begin_Value_Argument'Address, End_Value_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Slice;

   PackedInt32Array_To_Byte_Array_Method : Runtime.Builtin_Method_Cache;

   function To_Byte_Array (Self : Godot.PackedInt32Array) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (PackedInt32Array_To_Byte_Array_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY,
         "to_byte_array", 247621236, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Byte_Array;

   PackedInt32Array_Sort_Method : Runtime.Builtin_Method_Cache;

   procedure Sort (Self : in out Godot.PackedInt32Array) is
   begin
      Runtime.Call_Builtin (PackedInt32Array_Sort_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY, "sort",
         3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Sort;

   PackedInt32Array_Bsearch_Method : Runtime.Builtin_Method_Cache;

   function Bsearch
     (Self   : Godot.PackedInt32Array;
      Value  : Long_Long_Integer;
      Before : Boolean := True) return Long_Long_Integer is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Before_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Before);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedInt32Array_Bsearch_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY,
         "bsearch", 954237325, Self.Value.Native'Address, [Value_Argument'Address, Before_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Bsearch;

   PackedInt32Array_Duplicate_Method : Runtime.Builtin_Method_Cache;

   function Duplicate (Self : Godot.PackedInt32Array) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call_Builtin (PackedInt32Array_Duplicate_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY,
         "duplicate", 3158844420, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Duplicate;

   PackedInt32Array_Find_Method : Runtime.Builtin_Method_Cache;

   function Find
     (Self  : Godot.PackedInt32Array;
      Value : Long_Long_Integer;
      From  : Long_Long_Integer := 0) return Long_Long_Integer is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedInt32Array_Find_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY, "find",
         2984303840, Self.Value.Native'Address, [Value_Argument'Address, From_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Find;

   PackedInt32Array_Rfind_Method : Runtime.Builtin_Method_Cache;

   function Rfind
     (Self  : Godot.PackedInt32Array;
      Value : Long_Long_Integer;
      From  : Long_Long_Integer := -1) return Long_Long_Integer is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedInt32Array_Rfind_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY, "rfind",
         2984303840, Self.Value.Native'Address, [Value_Argument'Address, From_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Rfind;

   PackedInt32Array_Count_Method : Runtime.Builtin_Method_Cache;

   function Count (Self : Godot.PackedInt32Array; Value : Long_Long_Integer) return Long_Long_Integer is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedInt32Array_Count_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY, "count",
         4103005248, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Count;

   PackedInt32Array_Erase_Method : Runtime.Builtin_Method_Cache;

   function Erase (Self : in out Godot.PackedInt32Array; Value : Long_Long_Integer) return Boolean is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedInt32Array_Erase_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY, "erase",
         694024632, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Erase;

   PackedInt32Array_EQUAL_PackedInt32Array : Runtime.Operator_Cache;

   function "=" (Left : Godot.PackedInt32Array; Right : Godot.PackedInt32Array) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (PackedInt32Array_EQUAL_PackedInt32Array, Thin.GDEXTENSION_VARIANT_OP_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY,
         Left.Value.Native'Address, Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "=";

   PackedInt32Array_ADD_PackedInt32Array : Runtime.Operator_Cache;

   function "+" (Left : Godot.PackedInt32Array; Right : Godot.PackedInt32Array) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Evaluate (PackedInt32Array_ADD_PackedInt32Array, Thin.GDEXTENSION_VARIANT_OP_ADD,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT32_ARRAY,
         Left.Value.Native'Address, Right.Value.Native'Address, Result.Value.Native'Address);
      return Result;
   end "+";

   PackedInt64Array_Constructor_2 : Runtime.Constructor_Cache;

   function To_PackedInt64Array (From : Godot.GArray) return Godot.PackedInt64Array is
   begin
      return Result : Godot.PackedInt64Array do
         Runtime.Destroy (PackedInt64Array_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (PackedInt64Array_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY, 2,
            Result.Value.Native'Address, [From.Value.Native'Address]);
      end return;
   end To_PackedInt64Array;

   PackedInt64Array_Get_Method : Runtime.Builtin_Method_Cache;

   function Get (Self : Godot.PackedInt64Array; Index : Long_Long_Integer) return Long_Long_Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedInt64Array_Get_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY, "get",
         4103005248, Self.Value.Native'Address, [Index_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Get;

   PackedInt64Array_Set_Method : Runtime.Builtin_Method_Cache;

   procedure Set
     (Self  : in out Godot.PackedInt64Array;
      Index : Long_Long_Integer;
      Value : Long_Long_Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call_Builtin (PackedInt64Array_Set_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY, "set",
         3638975848, Self.Value.Native'Address, [Index_Argument'Address, Value_Argument'Address], System.Null_Address);
   end Set;

   PackedInt64Array_Size_Method : Runtime.Builtin_Method_Cache;

   function Size (Self : Godot.PackedInt64Array) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedInt64Array_Size_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY, "size",
         3173160232, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Size;

   PackedInt64Array_Is_Empty_Method : Runtime.Builtin_Method_Cache;

   function Is_Empty (Self : Godot.PackedInt64Array) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedInt64Array_Is_Empty_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY,
         "is_empty", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Empty;

   PackedInt64Array_Push_Back_Method : Runtime.Builtin_Method_Cache;

   function Push_Back (Self : in out Godot.PackedInt64Array; Value : Long_Long_Integer) return Boolean is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedInt64Array_Push_Back_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY,
         "push_back", 694024632, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Push_Back;

   procedure Push_Back (Self : in out Godot.PackedInt64Array; Value : Long_Long_Integer) is
      Failed : constant Boolean := Push_Back (Self => Self, Value => Value);
   begin
      if Failed then
         raise Godot_Error with "PackedInt64Array.push_back: cannot allocate the array";
      end if;
   end Push_Back;

   PackedInt64Array_Append_Method : Runtime.Builtin_Method_Cache;

   function Append (Self : in out Godot.PackedInt64Array; Value : Long_Long_Integer) return Boolean is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedInt64Array_Append_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY,
         "append", 694024632, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Append;

   procedure Append (Self : in out Godot.PackedInt64Array; Value : Long_Long_Integer) is
      Failed : constant Boolean := Append (Self => Self, Value => Value);
   begin
      if Failed then
         raise Godot_Error with "PackedInt64Array.append: cannot allocate the array";
      end if;
   end Append;

   PackedInt64Array_Append_Array_Method : Runtime.Builtin_Method_Cache;

   procedure Append_Array (Self : in out Godot.PackedInt64Array; Array_Value : Godot.PackedInt64Array) is
   begin
      Runtime.Call_Builtin (PackedInt64Array_Append_Array_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY,
         "append_array", 2090311302, Self.Value.Native'Address, [Array_Value.Value.Native'Address],
         System.Null_Address);
   end Append_Array;

   PackedInt64Array_Remove_At_Method : Runtime.Builtin_Method_Cache;

   procedure Remove_At (Self : in out Godot.PackedInt64Array; Index : Long_Long_Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call_Builtin (PackedInt64Array_Remove_At_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY,
         "remove_at", 2823966027, Self.Value.Native'Address, [Index_Argument'Address], System.Null_Address);
   end Remove_At;

   PackedInt64Array_Insert_Method : Runtime.Builtin_Method_Cache;

   function Insert
     (Self     : in out Godot.PackedInt64Array;
      At_Index : Long_Long_Integer;
      Value    : Long_Long_Integer) return Long_Long_Integer is
      At_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (At_Index);
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedInt64Array_Insert_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY,
         "insert", 1487112728, Self.Value.Native'Address, [At_Index_Argument'Address, Value_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Insert;

   PackedInt64Array_Fill_Method : Runtime.Builtin_Method_Cache;

   procedure Fill (Self : in out Godot.PackedInt64Array; Value : Long_Long_Integer) is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call_Builtin (PackedInt64Array_Fill_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY, "fill",
         2823966027, Self.Value.Native'Address, [Value_Argument'Address], System.Null_Address);
   end Fill;

   PackedInt64Array_Resize_Method : Runtime.Builtin_Method_Cache;

   function Resize (Self : in out Godot.PackedInt64Array; New_Size : Long_Long_Integer) return Long_Long_Integer is
      New_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (New_Size);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedInt64Array_Resize_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY,
         "resize", 848867239, Self.Value.Native'Address, [New_Size_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Resize;

   procedure Resize (Self : in out Godot.PackedInt64Array; New_Size : Long_Long_Integer) is
      Failed : constant Long_Long_Integer := Resize (Self => Self, New_Size => New_Size);
   begin
      if Failed /= 0 then
         raise Godot_Error with "PackedInt64Array.resize: cannot allocate the array";
      end if;
   end Resize;

   PackedInt64Array_Clear_Method : Runtime.Builtin_Method_Cache;

   procedure Clear (Self : in out Godot.PackedInt64Array) is
   begin
      Runtime.Call_Builtin (PackedInt64Array_Clear_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY, "clear",
         3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   PackedInt64Array_Has_Method : Runtime.Builtin_Method_Cache;

   function Has (Self : Godot.PackedInt64Array; Value : Long_Long_Integer) return Boolean is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedInt64Array_Has_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY, "has",
         931488181, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Has;

   PackedInt64Array_Reverse_Value_Method : Runtime.Builtin_Method_Cache;

   procedure Reverse_Value (Self : in out Godot.PackedInt64Array) is
   begin
      Runtime.Call_Builtin (PackedInt64Array_Reverse_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY,
         "reverse", 3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reverse_Value;

   PackedInt64Array_Slice_Method : Runtime.Builtin_Method_Cache;

   function Slice
     (Self        : Godot.PackedInt64Array;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedInt64Array is
      Begin_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Begin_Value);
      End_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (End_Value);
      Result : aliased Godot.PackedInt64Array;
   begin
      Runtime.Call_Builtin (PackedInt64Array_Slice_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY, "slice",
         1726550804, Self.Value.Native'Address, [Begin_Value_Argument'Address, End_Value_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Slice;

   PackedInt64Array_To_Byte_Array_Method : Runtime.Builtin_Method_Cache;

   function To_Byte_Array (Self : Godot.PackedInt64Array) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (PackedInt64Array_To_Byte_Array_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY,
         "to_byte_array", 247621236, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Byte_Array;

   PackedInt64Array_Sort_Method : Runtime.Builtin_Method_Cache;

   procedure Sort (Self : in out Godot.PackedInt64Array) is
   begin
      Runtime.Call_Builtin (PackedInt64Array_Sort_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY, "sort",
         3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Sort;

   PackedInt64Array_Bsearch_Method : Runtime.Builtin_Method_Cache;

   function Bsearch
     (Self   : Godot.PackedInt64Array;
      Value  : Long_Long_Integer;
      Before : Boolean := True) return Long_Long_Integer is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Before_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Before);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedInt64Array_Bsearch_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY,
         "bsearch", 954237325, Self.Value.Native'Address, [Value_Argument'Address, Before_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Bsearch;

   PackedInt64Array_Duplicate_Method : Runtime.Builtin_Method_Cache;

   function Duplicate (Self : Godot.PackedInt64Array) return Godot.PackedInt64Array is
      Result : aliased Godot.PackedInt64Array;
   begin
      Runtime.Call_Builtin (PackedInt64Array_Duplicate_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY,
         "duplicate", 1961294120, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Duplicate;

   PackedInt64Array_Find_Method : Runtime.Builtin_Method_Cache;

   function Find
     (Self  : Godot.PackedInt64Array;
      Value : Long_Long_Integer;
      From  : Long_Long_Integer := 0) return Long_Long_Integer is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedInt64Array_Find_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY, "find",
         2984303840, Self.Value.Native'Address, [Value_Argument'Address, From_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Find;

   PackedInt64Array_Rfind_Method : Runtime.Builtin_Method_Cache;

   function Rfind
     (Self  : Godot.PackedInt64Array;
      Value : Long_Long_Integer;
      From  : Long_Long_Integer := -1) return Long_Long_Integer is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedInt64Array_Rfind_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY, "rfind",
         2984303840, Self.Value.Native'Address, [Value_Argument'Address, From_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Rfind;

   PackedInt64Array_Count_Method : Runtime.Builtin_Method_Cache;

   function Count (Self : Godot.PackedInt64Array; Value : Long_Long_Integer) return Long_Long_Integer is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedInt64Array_Count_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY, "count",
         4103005248, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Count;

   PackedInt64Array_Erase_Method : Runtime.Builtin_Method_Cache;

   function Erase (Self : in out Godot.PackedInt64Array; Value : Long_Long_Integer) return Boolean is
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedInt64Array_Erase_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY, "erase",
         694024632, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Erase;

   PackedInt64Array_EQUAL_PackedInt64Array : Runtime.Operator_Cache;

   function "=" (Left : Godot.PackedInt64Array; Right : Godot.PackedInt64Array) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (PackedInt64Array_EQUAL_PackedInt64Array, Thin.GDEXTENSION_VARIANT_OP_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY,
         Left.Value.Native'Address, Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "=";

   PackedInt64Array_ADD_PackedInt64Array : Runtime.Operator_Cache;

   function "+" (Left : Godot.PackedInt64Array; Right : Godot.PackedInt64Array) return Godot.PackedInt64Array is
      Result : aliased Godot.PackedInt64Array;
   begin
      Runtime.Evaluate (PackedInt64Array_ADD_PackedInt64Array, Thin.GDEXTENSION_VARIANT_OP_ADD,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_INT64_ARRAY,
         Left.Value.Native'Address, Right.Value.Native'Address, Result.Value.Native'Address);
      return Result;
   end "+";

   PackedFloat32Array_Constructor_2 : Runtime.Constructor_Cache;

   function To_PackedFloat32Array (From : Godot.GArray) return Godot.PackedFloat32Array is
   begin
      return Result : Godot.PackedFloat32Array do
         Runtime.Destroy (PackedFloat32Array_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (PackedFloat32Array_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY, 2,
            Result.Value.Native'Address, [From.Value.Native'Address]);
      end return;
   end To_PackedFloat32Array;

   PackedFloat32Array_Get_Method : Runtime.Builtin_Method_Cache;

   function Get (Self : Godot.PackedFloat32Array; Index : Long_Long_Integer) return Long_Float is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (PackedFloat32Array_Get_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY, "get",
         1401583798, Self.Value.Native'Address, [Index_Argument'Address], Result'Address);
      return Result;
   end Get;

   PackedFloat32Array_Set_Method : Runtime.Builtin_Method_Cache;

   procedure Set
     (Self  : in out Godot.PackedFloat32Array;
      Index : Long_Long_Integer;
      Value : Long_Float) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Value_Argument : aliased constant Long_Float := Value;
   begin
      Runtime.Call_Builtin (PackedFloat32Array_Set_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY, "set",
         1113000516, Self.Value.Native'Address, [Index_Argument'Address, Value_Argument'Address], System.Null_Address);
   end Set;

   PackedFloat32Array_Size_Method : Runtime.Builtin_Method_Cache;

   function Size (Self : Godot.PackedFloat32Array) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat32Array_Size_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY,
         "size", 3173160232, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Size;

   PackedFloat32Array_Is_Empty_Method : Runtime.Builtin_Method_Cache;

   function Is_Empty (Self : Godot.PackedFloat32Array) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat32Array_Is_Empty_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY,
         "is_empty", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Empty;

   PackedFloat32Array_Push_Back_Method : Runtime.Builtin_Method_Cache;

   function Push_Back (Self : in out Godot.PackedFloat32Array; Value : Long_Float) return Boolean is
      Value_Argument : aliased constant Long_Float := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat32Array_Push_Back_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY,
         "push_back", 4094791666, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Push_Back;

   procedure Push_Back (Self : in out Godot.PackedFloat32Array; Value : Long_Float) is
      Failed : constant Boolean := Push_Back (Self => Self, Value => Value);
   begin
      if Failed then
         raise Godot_Error with "PackedFloat32Array.push_back: cannot allocate the array";
      end if;
   end Push_Back;

   PackedFloat32Array_Append_Method : Runtime.Builtin_Method_Cache;

   function Append (Self : in out Godot.PackedFloat32Array; Value : Long_Float) return Boolean is
      Value_Argument : aliased constant Long_Float := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat32Array_Append_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY,
         "append", 4094791666, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Append;

   procedure Append (Self : in out Godot.PackedFloat32Array; Value : Long_Float) is
      Failed : constant Boolean := Append (Self => Self, Value => Value);
   begin
      if Failed then
         raise Godot_Error with "PackedFloat32Array.append: cannot allocate the array";
      end if;
   end Append;

   PackedFloat32Array_Append_Array_Method : Runtime.Builtin_Method_Cache;

   procedure Append_Array (Self : in out Godot.PackedFloat32Array; Array_Value : Godot.PackedFloat32Array) is
   begin
      Runtime.Call_Builtin (PackedFloat32Array_Append_Array_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY, "append_array", 2981316639, Self.Value.Native'Address,
         [Array_Value.Value.Native'Address], System.Null_Address);
   end Append_Array;

   PackedFloat32Array_Remove_At_Method : Runtime.Builtin_Method_Cache;

   procedure Remove_At (Self : in out Godot.PackedFloat32Array; Index : Long_Long_Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call_Builtin (PackedFloat32Array_Remove_At_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY,
         "remove_at", 2823966027, Self.Value.Native'Address, [Index_Argument'Address], System.Null_Address);
   end Remove_At;

   PackedFloat32Array_Insert_Method : Runtime.Builtin_Method_Cache;

   function Insert
     (Self     : in out Godot.PackedFloat32Array;
      At_Index : Long_Long_Integer;
      Value    : Long_Float) return Long_Long_Integer is
      At_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (At_Index);
      Value_Argument : aliased constant Long_Float := Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat32Array_Insert_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY,
         "insert", 1379903876, Self.Value.Native'Address, [At_Index_Argument'Address, Value_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Insert;

   PackedFloat32Array_Fill_Method : Runtime.Builtin_Method_Cache;

   procedure Fill (Self : in out Godot.PackedFloat32Array; Value : Long_Float) is
      Value_Argument : aliased constant Long_Float := Value;
   begin
      Runtime.Call_Builtin (PackedFloat32Array_Fill_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY,
         "fill", 833936903, Self.Value.Native'Address, [Value_Argument'Address], System.Null_Address);
   end Fill;

   PackedFloat32Array_Resize_Method : Runtime.Builtin_Method_Cache;

   function Resize (Self : in out Godot.PackedFloat32Array; New_Size : Long_Long_Integer) return Long_Long_Integer is
      New_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (New_Size);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat32Array_Resize_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY,
         "resize", 848867239, Self.Value.Native'Address, [New_Size_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Resize;

   procedure Resize (Self : in out Godot.PackedFloat32Array; New_Size : Long_Long_Integer) is
      Failed : constant Long_Long_Integer := Resize (Self => Self, New_Size => New_Size);
   begin
      if Failed /= 0 then
         raise Godot_Error with "PackedFloat32Array.resize: cannot allocate the array";
      end if;
   end Resize;

   PackedFloat32Array_Clear_Method : Runtime.Builtin_Method_Cache;

   procedure Clear (Self : in out Godot.PackedFloat32Array) is
   begin
      Runtime.Call_Builtin (PackedFloat32Array_Clear_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY,
         "clear", 3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   PackedFloat32Array_Has_Method : Runtime.Builtin_Method_Cache;

   function Has (Self : Godot.PackedFloat32Array; Value : Long_Float) return Boolean is
      Value_Argument : aliased constant Long_Float := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat32Array_Has_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY, "has",
         1296369134, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Has;

   PackedFloat32Array_Reverse_Value_Method : Runtime.Builtin_Method_Cache;

   procedure Reverse_Value (Self : in out Godot.PackedFloat32Array) is
   begin
      Runtime.Call_Builtin (PackedFloat32Array_Reverse_Value_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY, "reverse", 3218959716, Self.Value.Native'Address,
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reverse_Value;

   PackedFloat32Array_Slice_Method : Runtime.Builtin_Method_Cache;

   function Slice
     (Self        : Godot.PackedFloat32Array;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedFloat32Array is
      Begin_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Begin_Value);
      End_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (End_Value);
      Result : aliased Godot.PackedFloat32Array;
   begin
      Runtime.Call_Builtin (PackedFloat32Array_Slice_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY,
         "slice", 1418229160, Self.Value.Native'Address, [Begin_Value_Argument'Address, End_Value_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Slice;

   PackedFloat32Array_To_Byte_Array_Method : Runtime.Builtin_Method_Cache;

   function To_Byte_Array (Self : Godot.PackedFloat32Array) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (PackedFloat32Array_To_Byte_Array_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY, "to_byte_array", 247621236, Self.Value.Native'Address,
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Byte_Array;

   PackedFloat32Array_Sort_Method : Runtime.Builtin_Method_Cache;

   procedure Sort (Self : in out Godot.PackedFloat32Array) is
   begin
      Runtime.Call_Builtin (PackedFloat32Array_Sort_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY,
         "sort", 3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Sort;

   PackedFloat32Array_Bsearch_Method : Runtime.Builtin_Method_Cache;

   function Bsearch
     (Self   : Godot.PackedFloat32Array;
      Value  : Long_Float;
      Before : Boolean := True) return Long_Long_Integer is
      Value_Argument : aliased constant Long_Float := Value;
      Before_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Before);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat32Array_Bsearch_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY,
         "bsearch", 1175118842, Self.Value.Native'Address, [Value_Argument'Address, Before_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Bsearch;

   PackedFloat32Array_Duplicate_Method : Runtime.Builtin_Method_Cache;

   function Duplicate (Self : Godot.PackedFloat32Array) return Godot.PackedFloat32Array is
      Result : aliased Godot.PackedFloat32Array;
   begin
      Runtime.Call_Builtin (PackedFloat32Array_Duplicate_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY,
         "duplicate", 3575107827, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Duplicate;

   PackedFloat32Array_Find_Method : Runtime.Builtin_Method_Cache;

   function Find
     (Self  : Godot.PackedFloat32Array;
      Value : Long_Float;
      From  : Long_Long_Integer := 0) return Long_Long_Integer is
      Value_Argument : aliased constant Long_Float := Value;
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat32Array_Find_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY,
         "find", 1343150241, Self.Value.Native'Address, [Value_Argument'Address, From_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Find;

   PackedFloat32Array_Rfind_Method : Runtime.Builtin_Method_Cache;

   function Rfind
     (Self  : Godot.PackedFloat32Array;
      Value : Long_Float;
      From  : Long_Long_Integer := -1) return Long_Long_Integer is
      Value_Argument : aliased constant Long_Float := Value;
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat32Array_Rfind_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY,
         "rfind", 1343150241, Self.Value.Native'Address, [Value_Argument'Address, From_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Rfind;

   PackedFloat32Array_Count_Method : Runtime.Builtin_Method_Cache;

   function Count (Self : Godot.PackedFloat32Array; Value : Long_Float) return Long_Long_Integer is
      Value_Argument : aliased constant Long_Float := Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat32Array_Count_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY,
         "count", 2859915090, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Count;

   PackedFloat32Array_Erase_Method : Runtime.Builtin_Method_Cache;

   function Erase (Self : in out Godot.PackedFloat32Array; Value : Long_Float) return Boolean is
      Value_Argument : aliased constant Long_Float := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat32Array_Erase_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY,
         "erase", 4094791666, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Erase;

   PackedFloat32Array_EQUAL_PackedFloat32Array : Runtime.Operator_Cache;

   function "=" (Left : Godot.PackedFloat32Array; Right : Godot.PackedFloat32Array) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (PackedFloat32Array_EQUAL_PackedFloat32Array, Thin.GDEXTENSION_VARIANT_OP_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY,
         Left.Value.Native'Address, Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "=";

   PackedFloat32Array_ADD_PackedFloat32Array : Runtime.Operator_Cache;

   function "+" (Left : Godot.PackedFloat32Array; Right : Godot.PackedFloat32Array) return Godot.PackedFloat32Array is
      Result : aliased Godot.PackedFloat32Array;
   begin
      Runtime.Evaluate (PackedFloat32Array_ADD_PackedFloat32Array, Thin.GDEXTENSION_VARIANT_OP_ADD,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT32_ARRAY,
         Left.Value.Native'Address, Right.Value.Native'Address, Result.Value.Native'Address);
      return Result;
   end "+";

   PackedFloat64Array_Constructor_2 : Runtime.Constructor_Cache;

   function To_PackedFloat64Array (From : Godot.GArray) return Godot.PackedFloat64Array is
   begin
      return Result : Godot.PackedFloat64Array do
         Runtime.Destroy (PackedFloat64Array_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (PackedFloat64Array_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY, 2,
            Result.Value.Native'Address, [From.Value.Native'Address]);
      end return;
   end To_PackedFloat64Array;

   PackedFloat64Array_Get_Method : Runtime.Builtin_Method_Cache;

   function Get (Self : Godot.PackedFloat64Array; Index : Long_Long_Integer) return Long_Float is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call_Builtin (PackedFloat64Array_Get_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY, "get",
         1401583798, Self.Value.Native'Address, [Index_Argument'Address], Result'Address);
      return Result;
   end Get;

   PackedFloat64Array_Set_Method : Runtime.Builtin_Method_Cache;

   procedure Set
     (Self  : in out Godot.PackedFloat64Array;
      Index : Long_Long_Integer;
      Value : Long_Float) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Value_Argument : aliased constant Long_Float := Value;
   begin
      Runtime.Call_Builtin (PackedFloat64Array_Set_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY, "set",
         1113000516, Self.Value.Native'Address, [Index_Argument'Address, Value_Argument'Address], System.Null_Address);
   end Set;

   PackedFloat64Array_Size_Method : Runtime.Builtin_Method_Cache;

   function Size (Self : Godot.PackedFloat64Array) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat64Array_Size_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY,
         "size", 3173160232, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Size;

   PackedFloat64Array_Is_Empty_Method : Runtime.Builtin_Method_Cache;

   function Is_Empty (Self : Godot.PackedFloat64Array) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat64Array_Is_Empty_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY,
         "is_empty", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Empty;

   PackedFloat64Array_Push_Back_Method : Runtime.Builtin_Method_Cache;

   function Push_Back (Self : in out Godot.PackedFloat64Array; Value : Long_Float) return Boolean is
      Value_Argument : aliased constant Long_Float := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat64Array_Push_Back_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY,
         "push_back", 4094791666, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Push_Back;

   procedure Push_Back (Self : in out Godot.PackedFloat64Array; Value : Long_Float) is
      Failed : constant Boolean := Push_Back (Self => Self, Value => Value);
   begin
      if Failed then
         raise Godot_Error with "PackedFloat64Array.push_back: cannot allocate the array";
      end if;
   end Push_Back;

   PackedFloat64Array_Append_Method : Runtime.Builtin_Method_Cache;

   function Append (Self : in out Godot.PackedFloat64Array; Value : Long_Float) return Boolean is
      Value_Argument : aliased constant Long_Float := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat64Array_Append_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY,
         "append", 4094791666, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Append;

   procedure Append (Self : in out Godot.PackedFloat64Array; Value : Long_Float) is
      Failed : constant Boolean := Append (Self => Self, Value => Value);
   begin
      if Failed then
         raise Godot_Error with "PackedFloat64Array.append: cannot allocate the array";
      end if;
   end Append;

   PackedFloat64Array_Append_Array_Method : Runtime.Builtin_Method_Cache;

   procedure Append_Array (Self : in out Godot.PackedFloat64Array; Array_Value : Godot.PackedFloat64Array) is
   begin
      Runtime.Call_Builtin (PackedFloat64Array_Append_Array_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY, "append_array", 792078629, Self.Value.Native'Address,
         [Array_Value.Value.Native'Address], System.Null_Address);
   end Append_Array;

   PackedFloat64Array_Remove_At_Method : Runtime.Builtin_Method_Cache;

   procedure Remove_At (Self : in out Godot.PackedFloat64Array; Index : Long_Long_Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call_Builtin (PackedFloat64Array_Remove_At_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY,
         "remove_at", 2823966027, Self.Value.Native'Address, [Index_Argument'Address], System.Null_Address);
   end Remove_At;

   PackedFloat64Array_Insert_Method : Runtime.Builtin_Method_Cache;

   function Insert
     (Self     : in out Godot.PackedFloat64Array;
      At_Index : Long_Long_Integer;
      Value    : Long_Float) return Long_Long_Integer is
      At_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (At_Index);
      Value_Argument : aliased constant Long_Float := Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat64Array_Insert_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY,
         "insert", 1379903876, Self.Value.Native'Address, [At_Index_Argument'Address, Value_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Insert;

   PackedFloat64Array_Fill_Method : Runtime.Builtin_Method_Cache;

   procedure Fill (Self : in out Godot.PackedFloat64Array; Value : Long_Float) is
      Value_Argument : aliased constant Long_Float := Value;
   begin
      Runtime.Call_Builtin (PackedFloat64Array_Fill_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY,
         "fill", 833936903, Self.Value.Native'Address, [Value_Argument'Address], System.Null_Address);
   end Fill;

   PackedFloat64Array_Resize_Method : Runtime.Builtin_Method_Cache;

   function Resize (Self : in out Godot.PackedFloat64Array; New_Size : Long_Long_Integer) return Long_Long_Integer is
      New_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (New_Size);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat64Array_Resize_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY,
         "resize", 848867239, Self.Value.Native'Address, [New_Size_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Resize;

   procedure Resize (Self : in out Godot.PackedFloat64Array; New_Size : Long_Long_Integer) is
      Failed : constant Long_Long_Integer := Resize (Self => Self, New_Size => New_Size);
   begin
      if Failed /= 0 then
         raise Godot_Error with "PackedFloat64Array.resize: cannot allocate the array";
      end if;
   end Resize;

   PackedFloat64Array_Clear_Method : Runtime.Builtin_Method_Cache;

   procedure Clear (Self : in out Godot.PackedFloat64Array) is
   begin
      Runtime.Call_Builtin (PackedFloat64Array_Clear_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY,
         "clear", 3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   PackedFloat64Array_Has_Method : Runtime.Builtin_Method_Cache;

   function Has (Self : Godot.PackedFloat64Array; Value : Long_Float) return Boolean is
      Value_Argument : aliased constant Long_Float := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat64Array_Has_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY, "has",
         1296369134, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Has;

   PackedFloat64Array_Reverse_Value_Method : Runtime.Builtin_Method_Cache;

   procedure Reverse_Value (Self : in out Godot.PackedFloat64Array) is
   begin
      Runtime.Call_Builtin (PackedFloat64Array_Reverse_Value_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY, "reverse", 3218959716, Self.Value.Native'Address,
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reverse_Value;

   PackedFloat64Array_Slice_Method : Runtime.Builtin_Method_Cache;

   function Slice
     (Self        : Godot.PackedFloat64Array;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedFloat64Array is
      Begin_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Begin_Value);
      End_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (End_Value);
      Result : aliased Godot.PackedFloat64Array;
   begin
      Runtime.Call_Builtin (PackedFloat64Array_Slice_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY,
         "slice", 2192974324, Self.Value.Native'Address, [Begin_Value_Argument'Address, End_Value_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Slice;

   PackedFloat64Array_To_Byte_Array_Method : Runtime.Builtin_Method_Cache;

   function To_Byte_Array (Self : Godot.PackedFloat64Array) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (PackedFloat64Array_To_Byte_Array_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY, "to_byte_array", 247621236, Self.Value.Native'Address,
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Byte_Array;

   PackedFloat64Array_Sort_Method : Runtime.Builtin_Method_Cache;

   procedure Sort (Self : in out Godot.PackedFloat64Array) is
   begin
      Runtime.Call_Builtin (PackedFloat64Array_Sort_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY,
         "sort", 3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Sort;

   PackedFloat64Array_Bsearch_Method : Runtime.Builtin_Method_Cache;

   function Bsearch
     (Self   : Godot.PackedFloat64Array;
      Value  : Long_Float;
      Before : Boolean := True) return Long_Long_Integer is
      Value_Argument : aliased constant Long_Float := Value;
      Before_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Before);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat64Array_Bsearch_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY,
         "bsearch", 1175118842, Self.Value.Native'Address, [Value_Argument'Address, Before_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Bsearch;

   PackedFloat64Array_Duplicate_Method : Runtime.Builtin_Method_Cache;

   function Duplicate (Self : Godot.PackedFloat64Array) return Godot.PackedFloat64Array is
      Result : aliased Godot.PackedFloat64Array;
   begin
      Runtime.Call_Builtin (PackedFloat64Array_Duplicate_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY,
         "duplicate", 1627308337, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Duplicate;

   PackedFloat64Array_Find_Method : Runtime.Builtin_Method_Cache;

   function Find
     (Self  : Godot.PackedFloat64Array;
      Value : Long_Float;
      From  : Long_Long_Integer := 0) return Long_Long_Integer is
      Value_Argument : aliased constant Long_Float := Value;
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat64Array_Find_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY,
         "find", 1343150241, Self.Value.Native'Address, [Value_Argument'Address, From_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Find;

   PackedFloat64Array_Rfind_Method : Runtime.Builtin_Method_Cache;

   function Rfind
     (Self  : Godot.PackedFloat64Array;
      Value : Long_Float;
      From  : Long_Long_Integer := -1) return Long_Long_Integer is
      Value_Argument : aliased constant Long_Float := Value;
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat64Array_Rfind_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY,
         "rfind", 1343150241, Self.Value.Native'Address, [Value_Argument'Address, From_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Rfind;

   PackedFloat64Array_Count_Method : Runtime.Builtin_Method_Cache;

   function Count (Self : Godot.PackedFloat64Array; Value : Long_Float) return Long_Long_Integer is
      Value_Argument : aliased constant Long_Float := Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat64Array_Count_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY,
         "count", 2859915090, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Count;

   PackedFloat64Array_Erase_Method : Runtime.Builtin_Method_Cache;

   function Erase (Self : in out Godot.PackedFloat64Array; Value : Long_Float) return Boolean is
      Value_Argument : aliased constant Long_Float := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedFloat64Array_Erase_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY,
         "erase", 4094791666, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Erase;

   PackedFloat64Array_EQUAL_PackedFloat64Array : Runtime.Operator_Cache;

   function "=" (Left : Godot.PackedFloat64Array; Right : Godot.PackedFloat64Array) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (PackedFloat64Array_EQUAL_PackedFloat64Array, Thin.GDEXTENSION_VARIANT_OP_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY,
         Left.Value.Native'Address, Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "=";

   PackedFloat64Array_ADD_PackedFloat64Array : Runtime.Operator_Cache;

   function "+" (Left : Godot.PackedFloat64Array; Right : Godot.PackedFloat64Array) return Godot.PackedFloat64Array is
      Result : aliased Godot.PackedFloat64Array;
   begin
      Runtime.Evaluate (PackedFloat64Array_ADD_PackedFloat64Array, Thin.GDEXTENSION_VARIANT_OP_ADD,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_FLOAT64_ARRAY,
         Left.Value.Native'Address, Right.Value.Native'Address, Result.Value.Native'Address);
      return Result;
   end "+";

   PackedStringArray_Constructor_2 : Runtime.Constructor_Cache;

   function To_PackedStringArray (From : Godot.GArray) return Godot.PackedStringArray is
   begin
      return Result : Godot.PackedStringArray do
         Runtime.Destroy (PackedStringArray_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (PackedStringArray_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY, 2,
            Result.Value.Native'Address, [From.Value.Native'Address]);
      end return;
   end To_PackedStringArray;

   PackedStringArray_Get_Method : Runtime.Builtin_Method_Cache;

   function Get (Self : Godot.PackedStringArray; Index : Long_Long_Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call_Builtin (PackedStringArray_Get_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY, "get",
         2162347432, Self.Value.Native'Address, [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get;

   PackedStringArray_Set_Method : Runtime.Builtin_Method_Cache;

   procedure Set
     (Self  : in out Godot.PackedStringArray;
      Index : Long_Long_Integer;
      Value : Godot.GString) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call_Builtin (PackedStringArray_Set_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY, "set",
         725585539, Self.Value.Native'Address, [Index_Argument'Address, Value.Value.Native'Address],
         System.Null_Address);
   end Set;

   PackedStringArray_Size_Method : Runtime.Builtin_Method_Cache;

   function Size (Self : Godot.PackedStringArray) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedStringArray_Size_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY, "size",
         3173160232, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Size;

   PackedStringArray_Is_Empty_Method : Runtime.Builtin_Method_Cache;

   function Is_Empty (Self : Godot.PackedStringArray) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedStringArray_Is_Empty_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY,
         "is_empty", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Empty;

   PackedStringArray_Push_Back_Method : Runtime.Builtin_Method_Cache;

   function Push_Back (Self : in out Godot.PackedStringArray; Value : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedStringArray_Push_Back_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY,
         "push_back", 816187996, Self.Value.Native'Address, [Value.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Push_Back;

   procedure Push_Back (Self : in out Godot.PackedStringArray; Value : Godot.GString) is
      Failed : constant Boolean := Push_Back (Self => Self, Value => Value);
   begin
      if Failed then
         raise Godot_Error with "PackedStringArray.push_back: cannot allocate the array";
      end if;
   end Push_Back;

   PackedStringArray_Append_Method : Runtime.Builtin_Method_Cache;

   function Append (Self : in out Godot.PackedStringArray; Value : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedStringArray_Append_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY,
         "append", 816187996, Self.Value.Native'Address, [Value.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Append;

   procedure Append (Self : in out Godot.PackedStringArray; Value : Godot.GString) is
      Failed : constant Boolean := Append (Self => Self, Value => Value);
   begin
      if Failed then
         raise Godot_Error with "PackedStringArray.append: cannot allocate the array";
      end if;
   end Append;

   PackedStringArray_Append_Array_Method : Runtime.Builtin_Method_Cache;

   procedure Append_Array (Self : in out Godot.PackedStringArray; Array_Value : Godot.PackedStringArray) is
   begin
      Runtime.Call_Builtin (PackedStringArray_Append_Array_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY,
         "append_array", 1120103966, Self.Value.Native'Address, [Array_Value.Value.Native'Address],
         System.Null_Address);
   end Append_Array;

   PackedStringArray_Remove_At_Method : Runtime.Builtin_Method_Cache;

   procedure Remove_At (Self : in out Godot.PackedStringArray; Index : Long_Long_Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call_Builtin (PackedStringArray_Remove_At_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY,
         "remove_at", 2823966027, Self.Value.Native'Address, [Index_Argument'Address], System.Null_Address);
   end Remove_At;

   PackedStringArray_Insert_Method : Runtime.Builtin_Method_Cache;

   function Insert
     (Self     : in out Godot.PackedStringArray;
      At_Index : Long_Long_Integer;
      Value    : Godot.GString) return Long_Long_Integer is
      At_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (At_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedStringArray_Insert_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY,
         "insert", 2432393153, Self.Value.Native'Address, [At_Index_Argument'Address, Value.Value.Native'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Insert;

   PackedStringArray_Fill_Method : Runtime.Builtin_Method_Cache;

   procedure Fill (Self : in out Godot.PackedStringArray; Value : Godot.GString) is
   begin
      Runtime.Call_Builtin (PackedStringArray_Fill_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY, "fill",
         3174917410, Self.Value.Native'Address, [Value.Value.Native'Address], System.Null_Address);
   end Fill;

   PackedStringArray_Resize_Method : Runtime.Builtin_Method_Cache;

   function Resize (Self : in out Godot.PackedStringArray; New_Size : Long_Long_Integer) return Long_Long_Integer is
      New_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (New_Size);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedStringArray_Resize_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY,
         "resize", 848867239, Self.Value.Native'Address, [New_Size_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Resize;

   procedure Resize (Self : in out Godot.PackedStringArray; New_Size : Long_Long_Integer) is
      Failed : constant Long_Long_Integer := Resize (Self => Self, New_Size => New_Size);
   begin
      if Failed /= 0 then
         raise Godot_Error with "PackedStringArray.resize: cannot allocate the array";
      end if;
   end Resize;

   PackedStringArray_Clear_Method : Runtime.Builtin_Method_Cache;

   procedure Clear (Self : in out Godot.PackedStringArray) is
   begin
      Runtime.Call_Builtin (PackedStringArray_Clear_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY,
         "clear", 3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   PackedStringArray_Has_Method : Runtime.Builtin_Method_Cache;

   function Has (Self : Godot.PackedStringArray; Value : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedStringArray_Has_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY, "has",
         2566493496, Self.Value.Native'Address, [Value.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has;

   PackedStringArray_Reverse_Value_Method : Runtime.Builtin_Method_Cache;

   procedure Reverse_Value (Self : in out Godot.PackedStringArray) is
   begin
      Runtime.Call_Builtin (PackedStringArray_Reverse_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY,
         "reverse", 3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reverse_Value;

   PackedStringArray_Slice_Method : Runtime.Builtin_Method_Cache;

   function Slice
     (Self        : Godot.PackedStringArray;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedStringArray is
      Begin_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Begin_Value);
      End_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (End_Value);
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call_Builtin (PackedStringArray_Slice_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY,
         "slice", 2094601407, Self.Value.Native'Address, [Begin_Value_Argument'Address, End_Value_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Slice;

   PackedStringArray_To_Byte_Array_Method : Runtime.Builtin_Method_Cache;

   function To_Byte_Array (Self : Godot.PackedStringArray) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (PackedStringArray_To_Byte_Array_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY,
         "to_byte_array", 247621236, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Byte_Array;

   PackedStringArray_Sort_Method : Runtime.Builtin_Method_Cache;

   procedure Sort (Self : in out Godot.PackedStringArray) is
   begin
      Runtime.Call_Builtin (PackedStringArray_Sort_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY, "sort",
         3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Sort;

   PackedStringArray_Bsearch_Method : Runtime.Builtin_Method_Cache;

   function Bsearch
     (Self   : Godot.PackedStringArray;
      Value  : Godot.GString;
      Before : Boolean := True) return Long_Long_Integer is
      Before_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Before);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedStringArray_Bsearch_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY,
         "bsearch", 1171495151, Self.Value.Native'Address, [Value.Value.Native'Address, Before_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Bsearch;

   PackedStringArray_Duplicate_Method : Runtime.Builtin_Method_Cache;

   function Duplicate (Self : Godot.PackedStringArray) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call_Builtin (PackedStringArray_Duplicate_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY,
         "duplicate", 747180633, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Duplicate;

   PackedStringArray_Find_Method : Runtime.Builtin_Method_Cache;

   function Find
     (Self  : Godot.PackedStringArray;
      Value : Godot.GString;
      From  : Long_Long_Integer := 0) return Long_Long_Integer is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedStringArray_Find_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY, "find",
         1760645412, Self.Value.Native'Address, [Value.Value.Native'Address, From_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Find;

   PackedStringArray_Rfind_Method : Runtime.Builtin_Method_Cache;

   function Rfind
     (Self  : Godot.PackedStringArray;
      Value : Godot.GString;
      From  : Long_Long_Integer := -1) return Long_Long_Integer is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedStringArray_Rfind_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY,
         "rfind", 1760645412, Self.Value.Native'Address, [Value.Value.Native'Address, From_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Rfind;

   PackedStringArray_Count_Method : Runtime.Builtin_Method_Cache;

   function Count (Self : Godot.PackedStringArray; Value : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedStringArray_Count_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY,
         "count", 2920860731, Self.Value.Native'Address, [Value.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Count;

   PackedStringArray_Erase_Method : Runtime.Builtin_Method_Cache;

   function Erase (Self : in out Godot.PackedStringArray; Value : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedStringArray_Erase_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY,
         "erase", 816187996, Self.Value.Native'Address, [Value.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Erase;

   PackedStringArray_EQUAL_PackedStringArray : Runtime.Operator_Cache;

   function "=" (Left : Godot.PackedStringArray; Right : Godot.PackedStringArray) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (PackedStringArray_EQUAL_PackedStringArray, Thin.GDEXTENSION_VARIANT_OP_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY,
         Left.Value.Native'Address, Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "=";

   PackedStringArray_ADD_PackedStringArray : Runtime.Operator_Cache;

   function "+" (Left : Godot.PackedStringArray; Right : Godot.PackedStringArray) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Evaluate (PackedStringArray_ADD_PackedStringArray, Thin.GDEXTENSION_VARIANT_OP_ADD,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_STRING_ARRAY,
         Left.Value.Native'Address, Right.Value.Native'Address, Result.Value.Native'Address);
      return Result;
   end "+";

   PackedVector2Array_Constructor_2 : Runtime.Constructor_Cache;

   function To_PackedVector2Array (From : Godot.GArray) return Godot.PackedVector2Array is
   begin
      return Result : Godot.PackedVector2Array do
         Runtime.Destroy (PackedVector2Array_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (PackedVector2Array_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY, 2,
            Result.Value.Native'Address, [From.Value.Native'Address]);
      end return;
   end To_PackedVector2Array;

   PackedVector2Array_Get_Method : Runtime.Builtin_Method_Cache;

   function Get (Self : Godot.PackedVector2Array; Index : Long_Long_Integer) return Godot.Vector2 is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call_Builtin (PackedVector2Array_Get_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY, "get",
         2609058838, Self.Value.Native'Address, [Index_Argument'Address], Result'Address);
      return Result;
   end Get;

   PackedVector2Array_Set_Method : Runtime.Builtin_Method_Cache;

   procedure Set
     (Self  : in out Godot.PackedVector2Array;
      Index : Long_Long_Integer;
      Value : Godot.Vector2) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Value_Argument : aliased constant Godot.Vector2 := Value;
   begin
      Runtime.Call_Builtin (PackedVector2Array_Set_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY, "set",
         635767250, Self.Value.Native'Address, [Index_Argument'Address, Value_Argument'Address], System.Null_Address);
   end Set;

   PackedVector2Array_Size_Method : Runtime.Builtin_Method_Cache;

   function Size (Self : Godot.PackedVector2Array) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedVector2Array_Size_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY,
         "size", 3173160232, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Size;

   PackedVector2Array_Is_Empty_Method : Runtime.Builtin_Method_Cache;

   function Is_Empty (Self : Godot.PackedVector2Array) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedVector2Array_Is_Empty_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY,
         "is_empty", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Empty;

   PackedVector2Array_Push_Back_Method : Runtime.Builtin_Method_Cache;

   function Push_Back (Self : in out Godot.PackedVector2Array; Value : Godot.Vector2) return Boolean is
      Value_Argument : aliased constant Godot.Vector2 := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedVector2Array_Push_Back_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY,
         "push_back", 4188891560, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Push_Back;

   procedure Push_Back (Self : in out Godot.PackedVector2Array; Value : Godot.Vector2) is
      Failed : constant Boolean := Push_Back (Self => Self, Value => Value);
   begin
      if Failed then
         raise Godot_Error with "PackedVector2Array.push_back: cannot allocate the array";
      end if;
   end Push_Back;

   PackedVector2Array_Append_Method : Runtime.Builtin_Method_Cache;

   function Append (Self : in out Godot.PackedVector2Array; Value : Godot.Vector2) return Boolean is
      Value_Argument : aliased constant Godot.Vector2 := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedVector2Array_Append_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY,
         "append", 4188891560, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Append;

   procedure Append (Self : in out Godot.PackedVector2Array; Value : Godot.Vector2) is
      Failed : constant Boolean := Append (Self => Self, Value => Value);
   begin
      if Failed then
         raise Godot_Error with "PackedVector2Array.append: cannot allocate the array";
      end if;
   end Append;

   PackedVector2Array_Append_Array_Method : Runtime.Builtin_Method_Cache;

   procedure Append_Array (Self : in out Godot.PackedVector2Array; Array_Value : Godot.PackedVector2Array) is
   begin
      Runtime.Call_Builtin (PackedVector2Array_Append_Array_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY, "append_array", 3887534835, Self.Value.Native'Address,
         [Array_Value.Value.Native'Address], System.Null_Address);
   end Append_Array;

   PackedVector2Array_Remove_At_Method : Runtime.Builtin_Method_Cache;

   procedure Remove_At (Self : in out Godot.PackedVector2Array; Index : Long_Long_Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call_Builtin (PackedVector2Array_Remove_At_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY,
         "remove_at", 2823966027, Self.Value.Native'Address, [Index_Argument'Address], System.Null_Address);
   end Remove_At;

   PackedVector2Array_Insert_Method : Runtime.Builtin_Method_Cache;

   function Insert
     (Self     : in out Godot.PackedVector2Array;
      At_Index : Long_Long_Integer;
      Value    : Godot.Vector2) return Long_Long_Integer is
      At_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (At_Index);
      Value_Argument : aliased constant Godot.Vector2 := Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedVector2Array_Insert_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY,
         "insert", 2225629369, Self.Value.Native'Address, [At_Index_Argument'Address, Value_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Insert;

   PackedVector2Array_Fill_Method : Runtime.Builtin_Method_Cache;

   procedure Fill (Self : in out Godot.PackedVector2Array; Value : Godot.Vector2) is
      Value_Argument : aliased constant Godot.Vector2 := Value;
   begin
      Runtime.Call_Builtin (PackedVector2Array_Fill_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY,
         "fill", 3790411178, Self.Value.Native'Address, [Value_Argument'Address], System.Null_Address);
   end Fill;

   PackedVector2Array_Resize_Method : Runtime.Builtin_Method_Cache;

   function Resize (Self : in out Godot.PackedVector2Array; New_Size : Long_Long_Integer) return Long_Long_Integer is
      New_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (New_Size);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedVector2Array_Resize_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY,
         "resize", 848867239, Self.Value.Native'Address, [New_Size_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Resize;

   procedure Resize (Self : in out Godot.PackedVector2Array; New_Size : Long_Long_Integer) is
      Failed : constant Long_Long_Integer := Resize (Self => Self, New_Size => New_Size);
   begin
      if Failed /= 0 then
         raise Godot_Error with "PackedVector2Array.resize: cannot allocate the array";
      end if;
   end Resize;

   PackedVector2Array_Clear_Method : Runtime.Builtin_Method_Cache;

   procedure Clear (Self : in out Godot.PackedVector2Array) is
   begin
      Runtime.Call_Builtin (PackedVector2Array_Clear_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY,
         "clear", 3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   PackedVector2Array_Has_Method : Runtime.Builtin_Method_Cache;

   function Has (Self : Godot.PackedVector2Array; Value : Godot.Vector2) return Boolean is
      Value_Argument : aliased constant Godot.Vector2 := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedVector2Array_Has_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY, "has",
         3190634762, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Has;

   PackedVector2Array_Reverse_Value_Method : Runtime.Builtin_Method_Cache;

   procedure Reverse_Value (Self : in out Godot.PackedVector2Array) is
   begin
      Runtime.Call_Builtin (PackedVector2Array_Reverse_Value_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY, "reverse", 3218959716, Self.Value.Native'Address,
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reverse_Value;

   PackedVector2Array_Slice_Method : Runtime.Builtin_Method_Cache;

   function Slice
     (Self        : Godot.PackedVector2Array;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedVector2Array is
      Begin_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Begin_Value);
      End_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (End_Value);
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call_Builtin (PackedVector2Array_Slice_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY,
         "slice", 3864005350, Self.Value.Native'Address, [Begin_Value_Argument'Address, End_Value_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Slice;

   PackedVector2Array_To_Byte_Array_Method : Runtime.Builtin_Method_Cache;

   function To_Byte_Array (Self : Godot.PackedVector2Array) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (PackedVector2Array_To_Byte_Array_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY, "to_byte_array", 247621236, Self.Value.Native'Address,
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Byte_Array;

   PackedVector2Array_Sort_Method : Runtime.Builtin_Method_Cache;

   procedure Sort (Self : in out Godot.PackedVector2Array) is
   begin
      Runtime.Call_Builtin (PackedVector2Array_Sort_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY,
         "sort", 3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Sort;

   PackedVector2Array_Bsearch_Method : Runtime.Builtin_Method_Cache;

   function Bsearch
     (Self   : Godot.PackedVector2Array;
      Value  : Godot.Vector2;
      Before : Boolean := True) return Long_Long_Integer is
      Value_Argument : aliased constant Godot.Vector2 := Value;
      Before_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Before);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedVector2Array_Bsearch_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY,
         "bsearch", 3341588170, Self.Value.Native'Address, [Value_Argument'Address, Before_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Bsearch;

   PackedVector2Array_Duplicate_Method : Runtime.Builtin_Method_Cache;

   function Duplicate (Self : Godot.PackedVector2Array) return Godot.PackedVector2Array is
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call_Builtin (PackedVector2Array_Duplicate_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY,
         "duplicate", 1660374357, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Duplicate;

   PackedVector2Array_Find_Method : Runtime.Builtin_Method_Cache;

   function Find
     (Self  : Godot.PackedVector2Array;
      Value : Godot.Vector2;
      From  : Long_Long_Integer := 0) return Long_Long_Integer is
      Value_Argument : aliased constant Godot.Vector2 := Value;
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedVector2Array_Find_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY,
         "find", 1469606149, Self.Value.Native'Address, [Value_Argument'Address, From_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Find;

   PackedVector2Array_Rfind_Method : Runtime.Builtin_Method_Cache;

   function Rfind
     (Self  : Godot.PackedVector2Array;
      Value : Godot.Vector2;
      From  : Long_Long_Integer := -1) return Long_Long_Integer is
      Value_Argument : aliased constant Godot.Vector2 := Value;
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedVector2Array_Rfind_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY,
         "rfind", 1469606149, Self.Value.Native'Address, [Value_Argument'Address, From_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Rfind;

   PackedVector2Array_Count_Method : Runtime.Builtin_Method_Cache;

   function Count (Self : Godot.PackedVector2Array; Value : Godot.Vector2) return Long_Long_Integer is
      Value_Argument : aliased constant Godot.Vector2 := Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedVector2Array_Count_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY,
         "count", 2798848307, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Count;

   PackedVector2Array_Erase_Method : Runtime.Builtin_Method_Cache;

   function Erase (Self : in out Godot.PackedVector2Array; Value : Godot.Vector2) return Boolean is
      Value_Argument : aliased constant Godot.Vector2 := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedVector2Array_Erase_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY,
         "erase", 4188891560, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Erase;

   PackedVector2Array_MULTIPLY_Transform2D : Runtime.Operator_Cache;

   function "*" (Left : Godot.PackedVector2Array; Right : Godot.Transform2D) return Godot.PackedVector2Array is
      Right_Argument : aliased constant Godot.Transform2D := Right;
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Evaluate (PackedVector2Array_MULTIPLY_Transform2D, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM2D,
         Left.Value.Native'Address, Right_Argument'Address, Result.Value.Native'Address);
      return Result;
   end "*";

   PackedVector2Array_EQUAL_PackedVector2Array : Runtime.Operator_Cache;

   function "=" (Left : Godot.PackedVector2Array; Right : Godot.PackedVector2Array) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (PackedVector2Array_EQUAL_PackedVector2Array, Thin.GDEXTENSION_VARIANT_OP_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY,
         Left.Value.Native'Address, Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "=";

   PackedVector2Array_ADD_PackedVector2Array : Runtime.Operator_Cache;

   function "+" (Left : Godot.PackedVector2Array; Right : Godot.PackedVector2Array) return Godot.PackedVector2Array is
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Evaluate (PackedVector2Array_ADD_PackedVector2Array, Thin.GDEXTENSION_VARIANT_OP_ADD,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR2_ARRAY,
         Left.Value.Native'Address, Right.Value.Native'Address, Result.Value.Native'Address);
      return Result;
   end "+";

   PackedVector3Array_Constructor_2 : Runtime.Constructor_Cache;

   function To_PackedVector3Array (From : Godot.GArray) return Godot.PackedVector3Array is
   begin
      return Result : Godot.PackedVector3Array do
         Runtime.Destroy (PackedVector3Array_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (PackedVector3Array_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY, 2,
            Result.Value.Native'Address, [From.Value.Native'Address]);
      end return;
   end To_PackedVector3Array;

   PackedVector3Array_Get_Method : Runtime.Builtin_Method_Cache;

   function Get (Self : Godot.PackedVector3Array; Index : Long_Long_Integer) return Godot.Vector3 is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call_Builtin (PackedVector3Array_Get_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY, "get",
         1394941017, Self.Value.Native'Address, [Index_Argument'Address], Result'Address);
      return Result;
   end Get;

   PackedVector3Array_Set_Method : Runtime.Builtin_Method_Cache;

   procedure Set
     (Self  : in out Godot.PackedVector3Array;
      Index : Long_Long_Integer;
      Value : Godot.Vector3) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Value_Argument : aliased constant Godot.Vector3 := Value;
   begin
      Runtime.Call_Builtin (PackedVector3Array_Set_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY, "set",
         3975343409, Self.Value.Native'Address, [Index_Argument'Address, Value_Argument'Address], System.Null_Address);
   end Set;

   PackedVector3Array_Size_Method : Runtime.Builtin_Method_Cache;

   function Size (Self : Godot.PackedVector3Array) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedVector3Array_Size_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY,
         "size", 3173160232, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Size;

   PackedVector3Array_Is_Empty_Method : Runtime.Builtin_Method_Cache;

   function Is_Empty (Self : Godot.PackedVector3Array) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedVector3Array_Is_Empty_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY,
         "is_empty", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Empty;

   PackedVector3Array_Push_Back_Method : Runtime.Builtin_Method_Cache;

   function Push_Back (Self : in out Godot.PackedVector3Array; Value : Godot.Vector3) return Boolean is
      Value_Argument : aliased constant Godot.Vector3 := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedVector3Array_Push_Back_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY,
         "push_back", 3295363524, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Push_Back;

   procedure Push_Back (Self : in out Godot.PackedVector3Array; Value : Godot.Vector3) is
      Failed : constant Boolean := Push_Back (Self => Self, Value => Value);
   begin
      if Failed then
         raise Godot_Error with "PackedVector3Array.push_back: cannot allocate the array";
      end if;
   end Push_Back;

   PackedVector3Array_Append_Method : Runtime.Builtin_Method_Cache;

   function Append (Self : in out Godot.PackedVector3Array; Value : Godot.Vector3) return Boolean is
      Value_Argument : aliased constant Godot.Vector3 := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedVector3Array_Append_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY,
         "append", 3295363524, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Append;

   procedure Append (Self : in out Godot.PackedVector3Array; Value : Godot.Vector3) is
      Failed : constant Boolean := Append (Self => Self, Value => Value);
   begin
      if Failed then
         raise Godot_Error with "PackedVector3Array.append: cannot allocate the array";
      end if;
   end Append;

   PackedVector3Array_Append_Array_Method : Runtime.Builtin_Method_Cache;

   procedure Append_Array (Self : in out Godot.PackedVector3Array; Array_Value : Godot.PackedVector3Array) is
   begin
      Runtime.Call_Builtin (PackedVector3Array_Append_Array_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY, "append_array", 203538016, Self.Value.Native'Address,
         [Array_Value.Value.Native'Address], System.Null_Address);
   end Append_Array;

   PackedVector3Array_Remove_At_Method : Runtime.Builtin_Method_Cache;

   procedure Remove_At (Self : in out Godot.PackedVector3Array; Index : Long_Long_Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call_Builtin (PackedVector3Array_Remove_At_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY,
         "remove_at", 2823966027, Self.Value.Native'Address, [Index_Argument'Address], System.Null_Address);
   end Remove_At;

   PackedVector3Array_Insert_Method : Runtime.Builtin_Method_Cache;

   function Insert
     (Self     : in out Godot.PackedVector3Array;
      At_Index : Long_Long_Integer;
      Value    : Godot.Vector3) return Long_Long_Integer is
      At_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (At_Index);
      Value_Argument : aliased constant Godot.Vector3 := Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedVector3Array_Insert_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY,
         "insert", 3892262309, Self.Value.Native'Address, [At_Index_Argument'Address, Value_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Insert;

   PackedVector3Array_Fill_Method : Runtime.Builtin_Method_Cache;

   procedure Fill (Self : in out Godot.PackedVector3Array; Value : Godot.Vector3) is
      Value_Argument : aliased constant Godot.Vector3 := Value;
   begin
      Runtime.Call_Builtin (PackedVector3Array_Fill_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY,
         "fill", 3726392409, Self.Value.Native'Address, [Value_Argument'Address], System.Null_Address);
   end Fill;

   PackedVector3Array_Resize_Method : Runtime.Builtin_Method_Cache;

   function Resize (Self : in out Godot.PackedVector3Array; New_Size : Long_Long_Integer) return Long_Long_Integer is
      New_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (New_Size);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedVector3Array_Resize_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY,
         "resize", 848867239, Self.Value.Native'Address, [New_Size_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Resize;

   procedure Resize (Self : in out Godot.PackedVector3Array; New_Size : Long_Long_Integer) is
      Failed : constant Long_Long_Integer := Resize (Self => Self, New_Size => New_Size);
   begin
      if Failed /= 0 then
         raise Godot_Error with "PackedVector3Array.resize: cannot allocate the array";
      end if;
   end Resize;

   PackedVector3Array_Clear_Method : Runtime.Builtin_Method_Cache;

   procedure Clear (Self : in out Godot.PackedVector3Array) is
   begin
      Runtime.Call_Builtin (PackedVector3Array_Clear_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY,
         "clear", 3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   PackedVector3Array_Has_Method : Runtime.Builtin_Method_Cache;

   function Has (Self : Godot.PackedVector3Array; Value : Godot.Vector3) return Boolean is
      Value_Argument : aliased constant Godot.Vector3 := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedVector3Array_Has_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY, "has",
         1749054343, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Has;

   PackedVector3Array_Reverse_Value_Method : Runtime.Builtin_Method_Cache;

   procedure Reverse_Value (Self : in out Godot.PackedVector3Array) is
   begin
      Runtime.Call_Builtin (PackedVector3Array_Reverse_Value_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY, "reverse", 3218959716, Self.Value.Native'Address,
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reverse_Value;

   PackedVector3Array_Slice_Method : Runtime.Builtin_Method_Cache;

   function Slice
     (Self        : Godot.PackedVector3Array;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedVector3Array is
      Begin_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Begin_Value);
      End_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (End_Value);
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call_Builtin (PackedVector3Array_Slice_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY,
         "slice", 2086131305, Self.Value.Native'Address, [Begin_Value_Argument'Address, End_Value_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Slice;

   PackedVector3Array_To_Byte_Array_Method : Runtime.Builtin_Method_Cache;

   function To_Byte_Array (Self : Godot.PackedVector3Array) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (PackedVector3Array_To_Byte_Array_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY, "to_byte_array", 247621236, Self.Value.Native'Address,
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Byte_Array;

   PackedVector3Array_Sort_Method : Runtime.Builtin_Method_Cache;

   procedure Sort (Self : in out Godot.PackedVector3Array) is
   begin
      Runtime.Call_Builtin (PackedVector3Array_Sort_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY,
         "sort", 3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Sort;

   PackedVector3Array_Bsearch_Method : Runtime.Builtin_Method_Cache;

   function Bsearch
     (Self   : Godot.PackedVector3Array;
      Value  : Godot.Vector3;
      Before : Boolean := True) return Long_Long_Integer is
      Value_Argument : aliased constant Godot.Vector3 := Value;
      Before_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Before);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedVector3Array_Bsearch_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY,
         "bsearch", 1259277637, Self.Value.Native'Address, [Value_Argument'Address, Before_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Bsearch;

   PackedVector3Array_Duplicate_Method : Runtime.Builtin_Method_Cache;

   function Duplicate (Self : Godot.PackedVector3Array) return Godot.PackedVector3Array is
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call_Builtin (PackedVector3Array_Duplicate_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY,
         "duplicate", 4171207452, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Duplicate;

   PackedVector3Array_Find_Method : Runtime.Builtin_Method_Cache;

   function Find
     (Self  : Godot.PackedVector3Array;
      Value : Godot.Vector3;
      From  : Long_Long_Integer := 0) return Long_Long_Integer is
      Value_Argument : aliased constant Godot.Vector3 := Value;
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedVector3Array_Find_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY,
         "find", 3718155780, Self.Value.Native'Address, [Value_Argument'Address, From_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Find;

   PackedVector3Array_Rfind_Method : Runtime.Builtin_Method_Cache;

   function Rfind
     (Self  : Godot.PackedVector3Array;
      Value : Godot.Vector3;
      From  : Long_Long_Integer := -1) return Long_Long_Integer is
      Value_Argument : aliased constant Godot.Vector3 := Value;
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedVector3Array_Rfind_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY,
         "rfind", 3718155780, Self.Value.Native'Address, [Value_Argument'Address, From_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Rfind;

   PackedVector3Array_Count_Method : Runtime.Builtin_Method_Cache;

   function Count (Self : Godot.PackedVector3Array; Value : Godot.Vector3) return Long_Long_Integer is
      Value_Argument : aliased constant Godot.Vector3 := Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedVector3Array_Count_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY,
         "count", 194580386, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Count;

   PackedVector3Array_Erase_Method : Runtime.Builtin_Method_Cache;

   function Erase (Self : in out Godot.PackedVector3Array; Value : Godot.Vector3) return Boolean is
      Value_Argument : aliased constant Godot.Vector3 := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedVector3Array_Erase_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY,
         "erase", 3295363524, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Erase;

   PackedVector3Array_MULTIPLY_Transform3D : Runtime.Operator_Cache;

   function "*" (Left : Godot.PackedVector3Array; Right : Godot.Transform3D) return Godot.PackedVector3Array is
      Right_Argument : aliased constant Godot.Transform3D := Right;
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Evaluate (PackedVector3Array_MULTIPLY_Transform3D, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_TRANSFORM3D,
         Left.Value.Native'Address, Right_Argument'Address, Result.Value.Native'Address);
      return Result;
   end "*";

   PackedVector3Array_EQUAL_PackedVector3Array : Runtime.Operator_Cache;

   function "=" (Left : Godot.PackedVector3Array; Right : Godot.PackedVector3Array) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (PackedVector3Array_EQUAL_PackedVector3Array, Thin.GDEXTENSION_VARIANT_OP_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY,
         Left.Value.Native'Address, Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "=";

   PackedVector3Array_ADD_PackedVector3Array : Runtime.Operator_Cache;

   function "+" (Left : Godot.PackedVector3Array; Right : Godot.PackedVector3Array) return Godot.PackedVector3Array is
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Evaluate (PackedVector3Array_ADD_PackedVector3Array, Thin.GDEXTENSION_VARIANT_OP_ADD,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR3_ARRAY,
         Left.Value.Native'Address, Right.Value.Native'Address, Result.Value.Native'Address);
      return Result;
   end "+";

   PackedColorArray_Constructor_2 : Runtime.Constructor_Cache;

   function To_PackedColorArray (From : Godot.GArray) return Godot.PackedColorArray is
   begin
      return Result : Godot.PackedColorArray do
         Runtime.Destroy (PackedColorArray_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (PackedColorArray_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY, 2,
            Result.Value.Native'Address, [From.Value.Native'Address]);
      end return;
   end To_PackedColorArray;

   PackedColorArray_Get_Method : Runtime.Builtin_Method_Cache;

   function Get (Self : Godot.PackedColorArray; Index : Long_Long_Integer) return Godot.Color is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Color;
   begin
      Runtime.Call_Builtin (PackedColorArray_Get_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY, "get",
         2972831132, Self.Value.Native'Address, [Index_Argument'Address], Result'Address);
      return Result;
   end Get;

   PackedColorArray_Set_Method : Runtime.Builtin_Method_Cache;

   procedure Set
     (Self  : in out Godot.PackedColorArray;
      Index : Long_Long_Integer;
      Value : Godot.Color) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Value_Argument : aliased constant Godot.Color := Value;
   begin
      Runtime.Call_Builtin (PackedColorArray_Set_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY, "set",
         1444096570, Self.Value.Native'Address, [Index_Argument'Address, Value_Argument'Address], System.Null_Address);
   end Set;

   PackedColorArray_Size_Method : Runtime.Builtin_Method_Cache;

   function Size (Self : Godot.PackedColorArray) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedColorArray_Size_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY, "size",
         3173160232, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Size;

   PackedColorArray_Is_Empty_Method : Runtime.Builtin_Method_Cache;

   function Is_Empty (Self : Godot.PackedColorArray) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedColorArray_Is_Empty_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY,
         "is_empty", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Empty;

   PackedColorArray_Push_Back_Method : Runtime.Builtin_Method_Cache;

   function Push_Back (Self : in out Godot.PackedColorArray; Value : Godot.Color) return Boolean is
      Value_Argument : aliased constant Godot.Color := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedColorArray_Push_Back_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY,
         "push_back", 1007858200, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Push_Back;

   procedure Push_Back (Self : in out Godot.PackedColorArray; Value : Godot.Color) is
      Failed : constant Boolean := Push_Back (Self => Self, Value => Value);
   begin
      if Failed then
         raise Godot_Error with "PackedColorArray.push_back: cannot allocate the array";
      end if;
   end Push_Back;

   PackedColorArray_Append_Method : Runtime.Builtin_Method_Cache;

   function Append (Self : in out Godot.PackedColorArray; Value : Godot.Color) return Boolean is
      Value_Argument : aliased constant Godot.Color := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedColorArray_Append_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY,
         "append", 1007858200, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Append;

   procedure Append (Self : in out Godot.PackedColorArray; Value : Godot.Color) is
      Failed : constant Boolean := Append (Self => Self, Value => Value);
   begin
      if Failed then
         raise Godot_Error with "PackedColorArray.append: cannot allocate the array";
      end if;
   end Append;

   PackedColorArray_Append_Array_Method : Runtime.Builtin_Method_Cache;

   procedure Append_Array (Self : in out Godot.PackedColorArray; Array_Value : Godot.PackedColorArray) is
   begin
      Runtime.Call_Builtin (PackedColorArray_Append_Array_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY,
         "append_array", 798822497, Self.Value.Native'Address, [Array_Value.Value.Native'Address], System.Null_Address);
   end Append_Array;

   PackedColorArray_Remove_At_Method : Runtime.Builtin_Method_Cache;

   procedure Remove_At (Self : in out Godot.PackedColorArray; Index : Long_Long_Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call_Builtin (PackedColorArray_Remove_At_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY,
         "remove_at", 2823966027, Self.Value.Native'Address, [Index_Argument'Address], System.Null_Address);
   end Remove_At;

   PackedColorArray_Insert_Method : Runtime.Builtin_Method_Cache;

   function Insert
     (Self     : in out Godot.PackedColorArray;
      At_Index : Long_Long_Integer;
      Value    : Godot.Color) return Long_Long_Integer is
      At_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (At_Index);
      Value_Argument : aliased constant Godot.Color := Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedColorArray_Insert_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY,
         "insert", 785289703, Self.Value.Native'Address, [At_Index_Argument'Address, Value_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Insert;

   PackedColorArray_Fill_Method : Runtime.Builtin_Method_Cache;

   procedure Fill (Self : in out Godot.PackedColorArray; Value : Godot.Color) is
      Value_Argument : aliased constant Godot.Color := Value;
   begin
      Runtime.Call_Builtin (PackedColorArray_Fill_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY, "fill",
         3730314301, Self.Value.Native'Address, [Value_Argument'Address], System.Null_Address);
   end Fill;

   PackedColorArray_Resize_Method : Runtime.Builtin_Method_Cache;

   function Resize (Self : in out Godot.PackedColorArray; New_Size : Long_Long_Integer) return Long_Long_Integer is
      New_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (New_Size);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedColorArray_Resize_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY,
         "resize", 848867239, Self.Value.Native'Address, [New_Size_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Resize;

   procedure Resize (Self : in out Godot.PackedColorArray; New_Size : Long_Long_Integer) is
      Failed : constant Long_Long_Integer := Resize (Self => Self, New_Size => New_Size);
   begin
      if Failed /= 0 then
         raise Godot_Error with "PackedColorArray.resize: cannot allocate the array";
      end if;
   end Resize;

   PackedColorArray_Clear_Method : Runtime.Builtin_Method_Cache;

   procedure Clear (Self : in out Godot.PackedColorArray) is
   begin
      Runtime.Call_Builtin (PackedColorArray_Clear_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY, "clear",
         3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   PackedColorArray_Has_Method : Runtime.Builtin_Method_Cache;

   function Has (Self : Godot.PackedColorArray; Value : Godot.Color) return Boolean is
      Value_Argument : aliased constant Godot.Color := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedColorArray_Has_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY, "has",
         3167426256, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Has;

   PackedColorArray_Reverse_Value_Method : Runtime.Builtin_Method_Cache;

   procedure Reverse_Value (Self : in out Godot.PackedColorArray) is
   begin
      Runtime.Call_Builtin (PackedColorArray_Reverse_Value_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY,
         "reverse", 3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reverse_Value;

   PackedColorArray_Slice_Method : Runtime.Builtin_Method_Cache;

   function Slice
     (Self        : Godot.PackedColorArray;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedColorArray is
      Begin_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Begin_Value);
      End_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (End_Value);
      Result : aliased Godot.PackedColorArray;
   begin
      Runtime.Call_Builtin (PackedColorArray_Slice_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY, "slice",
         2451797139, Self.Value.Native'Address, [Begin_Value_Argument'Address, End_Value_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Slice;

   PackedColorArray_To_Byte_Array_Method : Runtime.Builtin_Method_Cache;

   function To_Byte_Array (Self : Godot.PackedColorArray) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (PackedColorArray_To_Byte_Array_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY,
         "to_byte_array", 247621236, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Byte_Array;

   PackedColorArray_Sort_Method : Runtime.Builtin_Method_Cache;

   procedure Sort (Self : in out Godot.PackedColorArray) is
   begin
      Runtime.Call_Builtin (PackedColorArray_Sort_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY, "sort",
         3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Sort;

   PackedColorArray_Bsearch_Method : Runtime.Builtin_Method_Cache;

   function Bsearch
     (Self   : Godot.PackedColorArray;
      Value  : Godot.Color;
      Before : Boolean := True) return Long_Long_Integer is
      Value_Argument : aliased constant Godot.Color := Value;
      Before_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Before);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedColorArray_Bsearch_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY,
         "bsearch", 2639732838, Self.Value.Native'Address, [Value_Argument'Address, Before_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Bsearch;

   PackedColorArray_Duplicate_Method : Runtime.Builtin_Method_Cache;

   function Duplicate (Self : Godot.PackedColorArray) return Godot.PackedColorArray is
      Result : aliased Godot.PackedColorArray;
   begin
      Runtime.Call_Builtin (PackedColorArray_Duplicate_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY,
         "duplicate", 3072026941, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Duplicate;

   PackedColorArray_Find_Method : Runtime.Builtin_Method_Cache;

   function Find
     (Self  : Godot.PackedColorArray;
      Value : Godot.Color;
      From  : Long_Long_Integer := 0) return Long_Long_Integer is
      Value_Argument : aliased constant Godot.Color := Value;
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedColorArray_Find_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY, "find",
         3156095363, Self.Value.Native'Address, [Value_Argument'Address, From_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Find;

   PackedColorArray_Rfind_Method : Runtime.Builtin_Method_Cache;

   function Rfind
     (Self  : Godot.PackedColorArray;
      Value : Godot.Color;
      From  : Long_Long_Integer := -1) return Long_Long_Integer is
      Value_Argument : aliased constant Godot.Color := Value;
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedColorArray_Rfind_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY, "rfind",
         3156095363, Self.Value.Native'Address, [Value_Argument'Address, From_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Rfind;

   PackedColorArray_Count_Method : Runtime.Builtin_Method_Cache;

   function Count (Self : Godot.PackedColorArray; Value : Godot.Color) return Long_Long_Integer is
      Value_Argument : aliased constant Godot.Color := Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedColorArray_Count_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY, "count",
         1682108616, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Count;

   PackedColorArray_Erase_Method : Runtime.Builtin_Method_Cache;

   function Erase (Self : in out Godot.PackedColorArray; Value : Godot.Color) return Boolean is
      Value_Argument : aliased constant Godot.Color := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedColorArray_Erase_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY, "erase",
         1007858200, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Erase;

   PackedColorArray_EQUAL_PackedColorArray : Runtime.Operator_Cache;

   function "=" (Left : Godot.PackedColorArray; Right : Godot.PackedColorArray) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (PackedColorArray_EQUAL_PackedColorArray, Thin.GDEXTENSION_VARIANT_OP_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY,
         Left.Value.Native'Address, Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "=";

   PackedColorArray_ADD_PackedColorArray : Runtime.Operator_Cache;

   function "+" (Left : Godot.PackedColorArray; Right : Godot.PackedColorArray) return Godot.PackedColorArray is
      Result : aliased Godot.PackedColorArray;
   begin
      Runtime.Evaluate (PackedColorArray_ADD_PackedColorArray, Thin.GDEXTENSION_VARIANT_OP_ADD,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_COLOR_ARRAY,
         Left.Value.Native'Address, Right.Value.Native'Address, Result.Value.Native'Address);
      return Result;
   end "+";

   PackedVector4Array_Constructor_2 : Runtime.Constructor_Cache;

   function To_PackedVector4Array (From : Godot.GArray) return Godot.PackedVector4Array is
   begin
      return Result : Godot.PackedVector4Array do
         Runtime.Destroy (PackedVector4Array_Lifetime, Result.Value.Native'Address);
         Runtime.Construct (PackedVector4Array_Constructor_2, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY, 2,
            Result.Value.Native'Address, [From.Value.Native'Address]);
      end return;
   end To_PackedVector4Array;

   PackedVector4Array_Get_Method : Runtime.Builtin_Method_Cache;

   function Get (Self : Godot.PackedVector4Array; Index : Long_Long_Integer) return Godot.Vector4 is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Vector4;
   begin
      Runtime.Call_Builtin (PackedVector4Array_Get_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY, "get",
         1227817084, Self.Value.Native'Address, [Index_Argument'Address], Result'Address);
      return Result;
   end Get;

   PackedVector4Array_Set_Method : Runtime.Builtin_Method_Cache;

   procedure Set
     (Self  : in out Godot.PackedVector4Array;
      Index : Long_Long_Integer;
      Value : Godot.Vector4) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Value_Argument : aliased constant Godot.Vector4 := Value;
   begin
      Runtime.Call_Builtin (PackedVector4Array_Set_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY, "set",
         1350366223, Self.Value.Native'Address, [Index_Argument'Address, Value_Argument'Address], System.Null_Address);
   end Set;

   PackedVector4Array_Size_Method : Runtime.Builtin_Method_Cache;

   function Size (Self : Godot.PackedVector4Array) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedVector4Array_Size_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY,
         "size", 3173160232, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Size;

   PackedVector4Array_Is_Empty_Method : Runtime.Builtin_Method_Cache;

   function Is_Empty (Self : Godot.PackedVector4Array) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedVector4Array_Is_Empty_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY,
         "is_empty", 3918633141, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Empty;

   PackedVector4Array_Push_Back_Method : Runtime.Builtin_Method_Cache;

   function Push_Back (Self : in out Godot.PackedVector4Array; Value : Godot.Vector4) return Boolean is
      Value_Argument : aliased constant Godot.Vector4 := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedVector4Array_Push_Back_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY,
         "push_back", 3289167688, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Push_Back;

   procedure Push_Back (Self : in out Godot.PackedVector4Array; Value : Godot.Vector4) is
      Failed : constant Boolean := Push_Back (Self => Self, Value => Value);
   begin
      if Failed then
         raise Godot_Error with "PackedVector4Array.push_back: cannot allocate the array";
      end if;
   end Push_Back;

   PackedVector4Array_Append_Method : Runtime.Builtin_Method_Cache;

   function Append (Self : in out Godot.PackedVector4Array; Value : Godot.Vector4) return Boolean is
      Value_Argument : aliased constant Godot.Vector4 := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedVector4Array_Append_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY,
         "append", 3289167688, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Append;

   procedure Append (Self : in out Godot.PackedVector4Array; Value : Godot.Vector4) is
      Failed : constant Boolean := Append (Self => Self, Value => Value);
   begin
      if Failed then
         raise Godot_Error with "PackedVector4Array.append: cannot allocate the array";
      end if;
   end Append;

   PackedVector4Array_Append_Array_Method : Runtime.Builtin_Method_Cache;

   procedure Append_Array (Self : in out Godot.PackedVector4Array; Array_Value : Godot.PackedVector4Array) is
   begin
      Runtime.Call_Builtin (PackedVector4Array_Append_Array_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY, "append_array", 537428395, Self.Value.Native'Address,
         [Array_Value.Value.Native'Address], System.Null_Address);
   end Append_Array;

   PackedVector4Array_Remove_At_Method : Runtime.Builtin_Method_Cache;

   procedure Remove_At (Self : in out Godot.PackedVector4Array; Index : Long_Long_Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call_Builtin (PackedVector4Array_Remove_At_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY,
         "remove_at", 2823966027, Self.Value.Native'Address, [Index_Argument'Address], System.Null_Address);
   end Remove_At;

   PackedVector4Array_Insert_Method : Runtime.Builtin_Method_Cache;

   function Insert
     (Self     : in out Godot.PackedVector4Array;
      At_Index : Long_Long_Integer;
      Value    : Godot.Vector4) return Long_Long_Integer is
      At_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (At_Index);
      Value_Argument : aliased constant Godot.Vector4 := Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedVector4Array_Insert_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY,
         "insert", 11085009, Self.Value.Native'Address, [At_Index_Argument'Address, Value_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Insert;

   PackedVector4Array_Fill_Method : Runtime.Builtin_Method_Cache;

   procedure Fill (Self : in out Godot.PackedVector4Array; Value : Godot.Vector4) is
      Value_Argument : aliased constant Godot.Vector4 := Value;
   begin
      Runtime.Call_Builtin (PackedVector4Array_Fill_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY,
         "fill", 3761353134, Self.Value.Native'Address, [Value_Argument'Address], System.Null_Address);
   end Fill;

   PackedVector4Array_Resize_Method : Runtime.Builtin_Method_Cache;

   function Resize (Self : in out Godot.PackedVector4Array; New_Size : Long_Long_Integer) return Long_Long_Integer is
      New_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (New_Size);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedVector4Array_Resize_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY,
         "resize", 848867239, Self.Value.Native'Address, [New_Size_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Resize;

   procedure Resize (Self : in out Godot.PackedVector4Array; New_Size : Long_Long_Integer) is
      Failed : constant Long_Long_Integer := Resize (Self => Self, New_Size => New_Size);
   begin
      if Failed /= 0 then
         raise Godot_Error with "PackedVector4Array.resize: cannot allocate the array";
      end if;
   end Resize;

   PackedVector4Array_Clear_Method : Runtime.Builtin_Method_Cache;

   procedure Clear (Self : in out Godot.PackedVector4Array) is
   begin
      Runtime.Call_Builtin (PackedVector4Array_Clear_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY,
         "clear", 3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   PackedVector4Array_Has_Method : Runtime.Builtin_Method_Cache;

   function Has (Self : Godot.PackedVector4Array; Value : Godot.Vector4) return Boolean is
      Value_Argument : aliased constant Godot.Vector4 := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedVector4Array_Has_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY, "has",
         88913544, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Has;

   PackedVector4Array_Reverse_Value_Method : Runtime.Builtin_Method_Cache;

   procedure Reverse_Value (Self : in out Godot.PackedVector4Array) is
   begin
      Runtime.Call_Builtin (PackedVector4Array_Reverse_Value_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY, "reverse", 3218959716, Self.Value.Native'Address,
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reverse_Value;

   PackedVector4Array_Slice_Method : Runtime.Builtin_Method_Cache;

   function Slice
     (Self        : Godot.PackedVector4Array;
      Begin_Value : Long_Long_Integer;
      End_Value   : Long_Long_Integer := 2147483647) return Godot.PackedVector4Array is
      Begin_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Begin_Value);
      End_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (End_Value);
      Result : aliased Godot.PackedVector4Array;
   begin
      Runtime.Call_Builtin (PackedVector4Array_Slice_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY,
         "slice", 2942803855, Self.Value.Native'Address, [Begin_Value_Argument'Address, End_Value_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Slice;

   PackedVector4Array_To_Byte_Array_Method : Runtime.Builtin_Method_Cache;

   function To_Byte_Array (Self : Godot.PackedVector4Array) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call_Builtin (PackedVector4Array_To_Byte_Array_Method,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY, "to_byte_array", 247621236, Self.Value.Native'Address,
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Byte_Array;

   PackedVector4Array_Sort_Method : Runtime.Builtin_Method_Cache;

   procedure Sort (Self : in out Godot.PackedVector4Array) is
   begin
      Runtime.Call_Builtin (PackedVector4Array_Sort_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY,
         "sort", 3218959716, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, System.Null_Address);
   end Sort;

   PackedVector4Array_Bsearch_Method : Runtime.Builtin_Method_Cache;

   function Bsearch
     (Self   : Godot.PackedVector4Array;
      Value  : Godot.Vector4;
      Before : Boolean := True) return Long_Long_Integer is
      Value_Argument : aliased constant Godot.Vector4 := Value;
      Before_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Before);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedVector4Array_Bsearch_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY,
         "bsearch", 1822067054, Self.Value.Native'Address, [Value_Argument'Address, Before_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Bsearch;

   PackedVector4Array_Duplicate_Method : Runtime.Builtin_Method_Cache;

   function Duplicate (Self : Godot.PackedVector4Array) return Godot.PackedVector4Array is
      Result : aliased Godot.PackedVector4Array;
   begin
      Runtime.Call_Builtin (PackedVector4Array_Duplicate_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY,
         "duplicate", 146203628, Self.Value.Native'Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Duplicate;

   PackedVector4Array_Find_Method : Runtime.Builtin_Method_Cache;

   function Find
     (Self  : Godot.PackedVector4Array;
      Value : Godot.Vector4;
      From  : Long_Long_Integer := 0) return Long_Long_Integer is
      Value_Argument : aliased constant Godot.Vector4 := Value;
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedVector4Array_Find_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY,
         "find", 3091171314, Self.Value.Native'Address, [Value_Argument'Address, From_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Find;

   PackedVector4Array_Rfind_Method : Runtime.Builtin_Method_Cache;

   function Rfind
     (Self  : Godot.PackedVector4Array;
      Value : Godot.Vector4;
      From  : Long_Long_Integer := -1) return Long_Long_Integer is
      Value_Argument : aliased constant Godot.Vector4 := Value;
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedVector4Array_Rfind_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY,
         "rfind", 3091171314, Self.Value.Native'Address, [Value_Argument'Address, From_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Rfind;

   PackedVector4Array_Count_Method : Runtime.Builtin_Method_Cache;

   function Count (Self : Godot.PackedVector4Array; Value : Godot.Vector4) return Long_Long_Integer is
      Value_Argument : aliased constant Godot.Vector4 := Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call_Builtin (PackedVector4Array_Count_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY,
         "count", 3956594488, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Count;

   PackedVector4Array_Erase_Method : Runtime.Builtin_Method_Cache;

   function Erase (Self : in out Godot.PackedVector4Array; Value : Godot.Vector4) return Boolean is
      Value_Argument : aliased constant Godot.Vector4 := Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call_Builtin (PackedVector4Array_Erase_Method, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY,
         "erase", 3289167688, Self.Value.Native'Address, [Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Erase;

   PackedVector4Array_EQUAL_PackedVector4Array : Runtime.Operator_Cache;

   function "=" (Left : Godot.PackedVector4Array; Right : Godot.PackedVector4Array) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Evaluate (PackedVector4Array_EQUAL_PackedVector4Array, Thin.GDEXTENSION_VARIANT_OP_EQUAL,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY,
         Left.Value.Native'Address, Right.Value.Native'Address, Result'Address);
      return Result /= 0;
   end "=";

   PackedVector4Array_ADD_PackedVector4Array : Runtime.Operator_Cache;

   function "+" (Left : Godot.PackedVector4Array; Right : Godot.PackedVector4Array) return Godot.PackedVector4Array is
      Result : aliased Godot.PackedVector4Array;
   begin
      Runtime.Evaluate (PackedVector4Array_ADD_PackedVector4Array, Thin.GDEXTENSION_VARIANT_OP_ADD,
         Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY, Thin.GDEXTENSION_VARIANT_TYPE_PACKED_VECTOR4_ARRAY,
         Left.Value.Native'Address, Right.Value.Native'Address, Result.Value.Native'Address);
      return Result;
   end "+";

   int_MULTIPLY_Vector2 : Runtime.Operator_Cache;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector2) return Godot.Vector2 is
      Left_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Left);
      Right_Argument : aliased constant Godot.Vector2 := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (int_MULTIPLY_Vector2, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY, Thin.GDEXTENSION_VARIANT_TYPE_INT,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   int_MULTIPLY_Vector2i : Runtime.Operator_Cache;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector2i) return Godot.Vector2i is
      Left_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Left);
      Right_Argument : aliased constant Godot.Vector2i := Right;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Evaluate (int_MULTIPLY_Vector2i, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_INT, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   int_MULTIPLY_Vector3 : Runtime.Operator_Cache;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector3) return Godot.Vector3 is
      Left_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Left);
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (int_MULTIPLY_Vector3, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY, Thin.GDEXTENSION_VARIANT_TYPE_INT,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   int_MULTIPLY_Vector3i : Runtime.Operator_Cache;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector3i) return Godot.Vector3i is
      Left_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Left);
      Right_Argument : aliased constant Godot.Vector3i := Right;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Evaluate (int_MULTIPLY_Vector3i, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_INT, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   int_MULTIPLY_Vector4 : Runtime.Operator_Cache;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector4) return Godot.Vector4 is
      Left_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Left);
      Right_Argument : aliased constant Godot.Vector4 := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (int_MULTIPLY_Vector4, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY, Thin.GDEXTENSION_VARIANT_TYPE_INT,
         Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   int_MULTIPLY_Vector4i : Runtime.Operator_Cache;

   function "*" (Left : Long_Long_Integer; Right : Godot.Vector4i) return Godot.Vector4i is
      Left_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Left);
      Right_Argument : aliased constant Godot.Vector4i := Right;
      Result : aliased Godot.Vector4i;
   begin
      Runtime.Evaluate (int_MULTIPLY_Vector4i, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_INT, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   int_MULTIPLY_Quaternion : Runtime.Operator_Cache;

   function "*" (Left : Long_Long_Integer; Right : Godot.Quaternion) return Godot.Quaternion is
      Left_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Left);
      Right_Argument : aliased constant Godot.Quaternion := Right;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Evaluate (int_MULTIPLY_Quaternion, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_INT, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   int_MULTIPLY_Color : Runtime.Operator_Cache;

   function "*" (Left : Long_Long_Integer; Right : Godot.Color) return Godot.Color is
      Left_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Left);
      Right_Argument : aliased constant Godot.Color := Right;
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (int_MULTIPLY_Color, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY, Thin.GDEXTENSION_VARIANT_TYPE_INT,
         Thin.GDEXTENSION_VARIANT_TYPE_COLOR, Left_Argument'Address, Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   float_MULTIPLY_Vector2 : Runtime.Operator_Cache;

   function "*" (Left : Long_Float; Right : Godot.Vector2) return Godot.Vector2 is
      Left_Argument : aliased constant Long_Float := Left;
      Right_Argument : aliased constant Godot.Vector2 := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (float_MULTIPLY_Vector2, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   float_MULTIPLY_Vector2i : Runtime.Operator_Cache;

   function "*" (Left : Long_Float; Right : Godot.Vector2i) return Godot.Vector2 is
      Left_Argument : aliased constant Long_Float := Left;
      Right_Argument : aliased constant Godot.Vector2i := Right;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Evaluate (float_MULTIPLY_Vector2i, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR2I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   float_MULTIPLY_Vector3 : Runtime.Operator_Cache;

   function "*" (Left : Long_Float; Right : Godot.Vector3) return Godot.Vector3 is
      Left_Argument : aliased constant Long_Float := Left;
      Right_Argument : aliased constant Godot.Vector3 := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (float_MULTIPLY_Vector3, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   float_MULTIPLY_Vector3i : Runtime.Operator_Cache;

   function "*" (Left : Long_Float; Right : Godot.Vector3i) return Godot.Vector3 is
      Left_Argument : aliased constant Long_Float := Left;
      Right_Argument : aliased constant Godot.Vector3i := Right;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Evaluate (float_MULTIPLY_Vector3i, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR3I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   float_MULTIPLY_Vector4 : Runtime.Operator_Cache;

   function "*" (Left : Long_Float; Right : Godot.Vector4) return Godot.Vector4 is
      Left_Argument : aliased constant Long_Float := Left;
      Right_Argument : aliased constant Godot.Vector4 := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (float_MULTIPLY_Vector4, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   float_MULTIPLY_Vector4i : Runtime.Operator_Cache;

   function "*" (Left : Long_Float; Right : Godot.Vector4i) return Godot.Vector4 is
      Left_Argument : aliased constant Long_Float := Left;
      Right_Argument : aliased constant Godot.Vector4i := Right;
      Result : aliased Godot.Vector4;
   begin
      Runtime.Evaluate (float_MULTIPLY_Vector4i, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Thin.GDEXTENSION_VARIANT_TYPE_VECTOR4I, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   float_MULTIPLY_Quaternion : Runtime.Operator_Cache;

   function "*" (Left : Long_Float; Right : Godot.Quaternion) return Godot.Quaternion is
      Left_Argument : aliased constant Long_Float := Left;
      Right_Argument : aliased constant Godot.Quaternion := Right;
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Evaluate (float_MULTIPLY_Quaternion, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Thin.GDEXTENSION_VARIANT_TYPE_QUATERNION, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";

   float_MULTIPLY_Color : Runtime.Operator_Cache;

   function "*" (Left : Long_Float; Right : Godot.Color) return Godot.Color is
      Left_Argument : aliased constant Long_Float := Left;
      Right_Argument : aliased constant Godot.Color := Right;
      Result : aliased Godot.Color;
   begin
      Runtime.Evaluate (float_MULTIPLY_Color, Thin.GDEXTENSION_VARIANT_OP_MULTIPLY,
         Thin.GDEXTENSION_VARIANT_TYPE_FLOAT, Thin.GDEXTENSION_VARIANT_TYPE_COLOR, Left_Argument'Address,
         Right_Argument'Address, Result'Address);
      return Result;
   end "*";


end Godot;
