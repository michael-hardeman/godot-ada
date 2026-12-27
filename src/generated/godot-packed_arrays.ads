--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

--  The packed arrays of plain values as Ada arrays, indexed from 0 as Godot indexes them. To_Packed and
--  To_Array copy. Read and Update give Process the packed array's own elements, with no copy (Update gives
--  Item storage of its own first, as Data does); Process must not resize or assign Item.
package Godot.Packed_Arrays is

   type Byte_Array is array (Natural range <>) of aliased Interfaces.Unsigned_8
     with Convention => C;
   function To_Packed (Items : Byte_Array) return PackedByteArray;
   function To_Array (Item : PackedByteArray) return Byte_Array;
   procedure Read (Item : PackedByteArray; Process : not null access procedure (Items : Byte_Array));
   procedure Update
     (Item    : in out PackedByteArray;
      Process : not null access procedure (Items : in out Byte_Array));

   type Int32_Array is array (Natural range <>) of aliased Interfaces.Integer_32
     with Convention => C;
   function To_Packed (Items : Int32_Array) return PackedInt32Array;
   function To_Array (Item : PackedInt32Array) return Int32_Array;
   procedure Read (Item : PackedInt32Array; Process : not null access procedure (Items : Int32_Array));
   procedure Update
     (Item    : in out PackedInt32Array;
      Process : not null access procedure (Items : in out Int32_Array));

   type Int64_Array is array (Natural range <>) of aliased Interfaces.Integer_64
     with Convention => C;
   function To_Packed (Items : Int64_Array) return PackedInt64Array;
   function To_Array (Item : PackedInt64Array) return Int64_Array;
   procedure Read (Item : PackedInt64Array; Process : not null access procedure (Items : Int64_Array));
   procedure Update
     (Item    : in out PackedInt64Array;
      Process : not null access procedure (Items : in out Int64_Array));

   type Float32_Array is array (Natural range <>) of aliased Float
     with Convention => C;
   function To_Packed (Items : Float32_Array) return PackedFloat32Array;
   function To_Array (Item : PackedFloat32Array) return Float32_Array;
   procedure Read (Item : PackedFloat32Array; Process : not null access procedure (Items : Float32_Array));
   procedure Update
     (Item    : in out PackedFloat32Array;
      Process : not null access procedure (Items : in out Float32_Array));

   type Float64_Array is array (Natural range <>) of aliased Long_Float
     with Convention => C;
   function To_Packed (Items : Float64_Array) return PackedFloat64Array;
   function To_Array (Item : PackedFloat64Array) return Float64_Array;
   procedure Read (Item : PackedFloat64Array; Process : not null access procedure (Items : Float64_Array));
   procedure Update
     (Item    : in out PackedFloat64Array;
      Process : not null access procedure (Items : in out Float64_Array));

   type Vector2_Array is array (Natural range <>) of aliased Godot.Vector2
     with Convention => C;
   function To_Packed (Items : Vector2_Array) return PackedVector2Array;
   function To_Array (Item : PackedVector2Array) return Vector2_Array;
   procedure Read (Item : PackedVector2Array; Process : not null access procedure (Items : Vector2_Array));
   procedure Update
     (Item    : in out PackedVector2Array;
      Process : not null access procedure (Items : in out Vector2_Array));

   type Vector3_Array is array (Natural range <>) of aliased Godot.Vector3
     with Convention => C;
   function To_Packed (Items : Vector3_Array) return PackedVector3Array;
   function To_Array (Item : PackedVector3Array) return Vector3_Array;
   procedure Read (Item : PackedVector3Array; Process : not null access procedure (Items : Vector3_Array));
   procedure Update
     (Item    : in out PackedVector3Array;
      Process : not null access procedure (Items : in out Vector3_Array));

   type Vector4_Array is array (Natural range <>) of aliased Godot.Vector4
     with Convention => C;
   function To_Packed (Items : Vector4_Array) return PackedVector4Array;
   function To_Array (Item : PackedVector4Array) return Vector4_Array;
   procedure Read (Item : PackedVector4Array; Process : not null access procedure (Items : Vector4_Array));
   procedure Update
     (Item    : in out PackedVector4Array;
      Process : not null access procedure (Items : in out Vector4_Array));

   type Color_Array is array (Natural range <>) of aliased Godot.Color
     with Convention => C;
   function To_Packed (Items : Color_Array) return PackedColorArray;
   function To_Array (Item : PackedColorArray) return Color_Array;
   procedure Read (Item : PackedColorArray; Process : not null access procedure (Items : Color_Array));
   procedure Update
     (Item    : in out PackedColorArray;
      Process : not null access procedure (Items : in out Color_Array));

end Godot.Packed_Arrays;
