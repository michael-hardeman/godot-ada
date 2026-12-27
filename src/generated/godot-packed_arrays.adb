--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Thin;

package body Godot.Packed_Arrays is

   function To_Packed (Items : Byte_Array) return PackedByteArray is
      procedure Fill (View : in out Byte_Array) is
      begin
         View := Items;
      end Fill;
   begin
      return Result : PackedByteArray do
         Resize (Result, Items'Length);
         Update (Result, Fill'Access);
      end return;
   end To_Packed;

   function To_Array (Item : PackedByteArray) return Byte_Array is
      Result : Byte_Array (0 .. Natural (Size (Item)) - 1);
      procedure Copy (View : Byte_Array) is
      begin
         Result := View;
      end Copy;
   begin
      Read (Item, Copy'Access);
      return Result;
   end To_Array;

   procedure Read (Item : PackedByteArray; Process : not null access procedure (Items : Byte_Array)) is
      Count : constant Natural := Natural (Size (Item));
   begin
      if Count = 0 then
         Process ([]);
         return;
      end if;
      declare
         View : constant Byte_Array (0 .. Count - 1)
           with Import,
         Address => Thin.packed_byte_array_operator_index_const (Thin.GDExtensionConstTypePtr
           (Item.Value.Native'Address), 0).all'Address;
      begin
         Process (View);
      end;
   end Read;

   procedure Update
     (Item    : in out PackedByteArray;
      Process : not null access procedure (Items : in out Byte_Array)) is
      Count : constant Natural := Natural (Size (Item));
   begin
      if Count = 0 then
         declare
            Nothing : Byte_Array (1 .. 0);
         begin
            Process (Nothing);
         end;
         return;
      end if;
      declare
         View : Byte_Array (0 .. Count - 1)
           with Import, Address => Data (Item);
      begin
         Process (View);
      end;
   end Update;

   function To_Packed (Items : Int32_Array) return PackedInt32Array is
      procedure Fill (View : in out Int32_Array) is
      begin
         View := Items;
      end Fill;
   begin
      return Result : PackedInt32Array do
         Resize (Result, Items'Length);
         Update (Result, Fill'Access);
      end return;
   end To_Packed;

   function To_Array (Item : PackedInt32Array) return Int32_Array is
      Result : Int32_Array (0 .. Natural (Size (Item)) - 1);
      procedure Copy (View : Int32_Array) is
      begin
         Result := View;
      end Copy;
   begin
      Read (Item, Copy'Access);
      return Result;
   end To_Array;

   procedure Read (Item : PackedInt32Array; Process : not null access procedure (Items : Int32_Array)) is
      Count : constant Natural := Natural (Size (Item));
   begin
      if Count = 0 then
         Process ([]);
         return;
      end if;
      declare
         View : constant Int32_Array (0 .. Count - 1)
           with Import,
         Address => Thin.packed_int32_array_operator_index_const (Thin.GDExtensionConstTypePtr
           (Item.Value.Native'Address), 0).all'Address;
      begin
         Process (View);
      end;
   end Read;

   procedure Update
     (Item    : in out PackedInt32Array;
      Process : not null access procedure (Items : in out Int32_Array)) is
      Count : constant Natural := Natural (Size (Item));
   begin
      if Count = 0 then
         declare
            Nothing : Int32_Array (1 .. 0);
         begin
            Process (Nothing);
         end;
         return;
      end if;
      declare
         View : Int32_Array (0 .. Count - 1)
           with Import, Address => Data (Item);
      begin
         Process (View);
      end;
   end Update;

   function To_Packed (Items : Int64_Array) return PackedInt64Array is
      procedure Fill (View : in out Int64_Array) is
      begin
         View := Items;
      end Fill;
   begin
      return Result : PackedInt64Array do
         Resize (Result, Items'Length);
         Update (Result, Fill'Access);
      end return;
   end To_Packed;

   function To_Array (Item : PackedInt64Array) return Int64_Array is
      Result : Int64_Array (0 .. Natural (Size (Item)) - 1);
      procedure Copy (View : Int64_Array) is
      begin
         Result := View;
      end Copy;
   begin
      Read (Item, Copy'Access);
      return Result;
   end To_Array;

   procedure Read (Item : PackedInt64Array; Process : not null access procedure (Items : Int64_Array)) is
      Count : constant Natural := Natural (Size (Item));
   begin
      if Count = 0 then
         Process ([]);
         return;
      end if;
      declare
         View : constant Int64_Array (0 .. Count - 1)
           with Import,
         Address => Thin.packed_int64_array_operator_index_const (Thin.GDExtensionConstTypePtr
           (Item.Value.Native'Address), 0).all'Address;
      begin
         Process (View);
      end;
   end Read;

   procedure Update
     (Item    : in out PackedInt64Array;
      Process : not null access procedure (Items : in out Int64_Array)) is
      Count : constant Natural := Natural (Size (Item));
   begin
      if Count = 0 then
         declare
            Nothing : Int64_Array (1 .. 0);
         begin
            Process (Nothing);
         end;
         return;
      end if;
      declare
         View : Int64_Array (0 .. Count - 1)
           with Import, Address => Data (Item);
      begin
         Process (View);
      end;
   end Update;

   function To_Packed (Items : Float32_Array) return PackedFloat32Array is
      procedure Fill (View : in out Float32_Array) is
      begin
         View := Items;
      end Fill;
   begin
      return Result : PackedFloat32Array do
         Resize (Result, Items'Length);
         Update (Result, Fill'Access);
      end return;
   end To_Packed;

   function To_Array (Item : PackedFloat32Array) return Float32_Array is
      Result : Float32_Array (0 .. Natural (Size (Item)) - 1);
      procedure Copy (View : Float32_Array) is
      begin
         Result := View;
      end Copy;
   begin
      Read (Item, Copy'Access);
      return Result;
   end To_Array;

   procedure Read (Item : PackedFloat32Array; Process : not null access procedure (Items : Float32_Array)) is
      Count : constant Natural := Natural (Size (Item));
   begin
      if Count = 0 then
         Process ([]);
         return;
      end if;
      declare
         View : constant Float32_Array (0 .. Count - 1)
           with Import,
         Address => Thin.packed_float32_array_operator_index_const (Thin.GDExtensionConstTypePtr
           (Item.Value.Native'Address), 0).all'Address;
      begin
         Process (View);
      end;
   end Read;

   procedure Update
     (Item    : in out PackedFloat32Array;
      Process : not null access procedure (Items : in out Float32_Array)) is
      Count : constant Natural := Natural (Size (Item));
   begin
      if Count = 0 then
         declare
            Nothing : Float32_Array (1 .. 0);
         begin
            Process (Nothing);
         end;
         return;
      end if;
      declare
         View : Float32_Array (0 .. Count - 1)
           with Import, Address => Data (Item);
      begin
         Process (View);
      end;
   end Update;

   function To_Packed (Items : Float64_Array) return PackedFloat64Array is
      procedure Fill (View : in out Float64_Array) is
      begin
         View := Items;
      end Fill;
   begin
      return Result : PackedFloat64Array do
         Resize (Result, Items'Length);
         Update (Result, Fill'Access);
      end return;
   end To_Packed;

   function To_Array (Item : PackedFloat64Array) return Float64_Array is
      Result : Float64_Array (0 .. Natural (Size (Item)) - 1);
      procedure Copy (View : Float64_Array) is
      begin
         Result := View;
      end Copy;
   begin
      Read (Item, Copy'Access);
      return Result;
   end To_Array;

   procedure Read (Item : PackedFloat64Array; Process : not null access procedure (Items : Float64_Array)) is
      Count : constant Natural := Natural (Size (Item));
   begin
      if Count = 0 then
         Process ([]);
         return;
      end if;
      declare
         View : constant Float64_Array (0 .. Count - 1)
           with Import,
         Address => Thin.packed_float64_array_operator_index_const (Thin.GDExtensionConstTypePtr
           (Item.Value.Native'Address), 0).all'Address;
      begin
         Process (View);
      end;
   end Read;

   procedure Update
     (Item    : in out PackedFloat64Array;
      Process : not null access procedure (Items : in out Float64_Array)) is
      Count : constant Natural := Natural (Size (Item));
   begin
      if Count = 0 then
         declare
            Nothing : Float64_Array (1 .. 0);
         begin
            Process (Nothing);
         end;
         return;
      end if;
      declare
         View : Float64_Array (0 .. Count - 1)
           with Import, Address => Data (Item);
      begin
         Process (View);
      end;
   end Update;

   function To_Packed (Items : Vector2_Array) return PackedVector2Array is
      procedure Fill (View : in out Vector2_Array) is
      begin
         View := Items;
      end Fill;
   begin
      return Result : PackedVector2Array do
         Resize (Result, Items'Length);
         Update (Result, Fill'Access);
      end return;
   end To_Packed;

   function To_Array (Item : PackedVector2Array) return Vector2_Array is
      Result : Vector2_Array (0 .. Natural (Size (Item)) - 1);
      procedure Copy (View : Vector2_Array) is
      begin
         Result := View;
      end Copy;
   begin
      Read (Item, Copy'Access);
      return Result;
   end To_Array;

   procedure Read (Item : PackedVector2Array; Process : not null access procedure (Items : Vector2_Array)) is
      Count : constant Natural := Natural (Size (Item));
   begin
      if Count = 0 then
         Process ([]);
         return;
      end if;
      declare
         View : constant Vector2_Array (0 .. Count - 1)
           with Import,
         Address => System.Address (Thin.packed_vector2_array_operator_index_const (Thin.GDExtensionConstTypePtr
           (Item.Value.Native'Address), 0));
      begin
         Process (View);
      end;
   end Read;

   procedure Update
     (Item    : in out PackedVector2Array;
      Process : not null access procedure (Items : in out Vector2_Array)) is
      Count : constant Natural := Natural (Size (Item));
   begin
      if Count = 0 then
         declare
            Nothing : Vector2_Array (1 .. 0);
         begin
            Process (Nothing);
         end;
         return;
      end if;
      declare
         View : Vector2_Array (0 .. Count - 1)
           with Import, Address => Data (Item);
      begin
         Process (View);
      end;
   end Update;

   function To_Packed (Items : Vector3_Array) return PackedVector3Array is
      procedure Fill (View : in out Vector3_Array) is
      begin
         View := Items;
      end Fill;
   begin
      return Result : PackedVector3Array do
         Resize (Result, Items'Length);
         Update (Result, Fill'Access);
      end return;
   end To_Packed;

   function To_Array (Item : PackedVector3Array) return Vector3_Array is
      Result : Vector3_Array (0 .. Natural (Size (Item)) - 1);
      procedure Copy (View : Vector3_Array) is
      begin
         Result := View;
      end Copy;
   begin
      Read (Item, Copy'Access);
      return Result;
   end To_Array;

   procedure Read (Item : PackedVector3Array; Process : not null access procedure (Items : Vector3_Array)) is
      Count : constant Natural := Natural (Size (Item));
   begin
      if Count = 0 then
         Process ([]);
         return;
      end if;
      declare
         View : constant Vector3_Array (0 .. Count - 1)
           with Import,
         Address => System.Address (Thin.packed_vector3_array_operator_index_const (Thin.GDExtensionConstTypePtr
           (Item.Value.Native'Address), 0));
      begin
         Process (View);
      end;
   end Read;

   procedure Update
     (Item    : in out PackedVector3Array;
      Process : not null access procedure (Items : in out Vector3_Array)) is
      Count : constant Natural := Natural (Size (Item));
   begin
      if Count = 0 then
         declare
            Nothing : Vector3_Array (1 .. 0);
         begin
            Process (Nothing);
         end;
         return;
      end if;
      declare
         View : Vector3_Array (0 .. Count - 1)
           with Import, Address => Data (Item);
      begin
         Process (View);
      end;
   end Update;

   function To_Packed (Items : Vector4_Array) return PackedVector4Array is
      procedure Fill (View : in out Vector4_Array) is
      begin
         View := Items;
      end Fill;
   begin
      return Result : PackedVector4Array do
         Resize (Result, Items'Length);
         Update (Result, Fill'Access);
      end return;
   end To_Packed;

   function To_Array (Item : PackedVector4Array) return Vector4_Array is
      Result : Vector4_Array (0 .. Natural (Size (Item)) - 1);
      procedure Copy (View : Vector4_Array) is
      begin
         Result := View;
      end Copy;
   begin
      Read (Item, Copy'Access);
      return Result;
   end To_Array;

   procedure Read (Item : PackedVector4Array; Process : not null access procedure (Items : Vector4_Array)) is
      Count : constant Natural := Natural (Size (Item));
   begin
      if Count = 0 then
         Process ([]);
         return;
      end if;
      declare
         View : constant Vector4_Array (0 .. Count - 1)
           with Import,
         Address => System.Address (Thin.packed_vector4_array_operator_index_const (Thin.GDExtensionConstTypePtr
           (Item.Value.Native'Address), 0));
      begin
         Process (View);
      end;
   end Read;

   procedure Update
     (Item    : in out PackedVector4Array;
      Process : not null access procedure (Items : in out Vector4_Array)) is
      Count : constant Natural := Natural (Size (Item));
   begin
      if Count = 0 then
         declare
            Nothing : Vector4_Array (1 .. 0);
         begin
            Process (Nothing);
         end;
         return;
      end if;
      declare
         View : Vector4_Array (0 .. Count - 1)
           with Import, Address => Data (Item);
      begin
         Process (View);
      end;
   end Update;

   function To_Packed (Items : Color_Array) return PackedColorArray is
      procedure Fill (View : in out Color_Array) is
      begin
         View := Items;
      end Fill;
   begin
      return Result : PackedColorArray do
         Resize (Result, Items'Length);
         Update (Result, Fill'Access);
      end return;
   end To_Packed;

   function To_Array (Item : PackedColorArray) return Color_Array is
      Result : Color_Array (0 .. Natural (Size (Item)) - 1);
      procedure Copy (View : Color_Array) is
      begin
         Result := View;
      end Copy;
   begin
      Read (Item, Copy'Access);
      return Result;
   end To_Array;

   procedure Read (Item : PackedColorArray; Process : not null access procedure (Items : Color_Array)) is
      Count : constant Natural := Natural (Size (Item));
   begin
      if Count = 0 then
         Process ([]);
         return;
      end if;
      declare
         View : constant Color_Array (0 .. Count - 1)
           with Import,
         Address => System.Address (Thin.packed_color_array_operator_index_const (Thin.GDExtensionConstTypePtr
           (Item.Value.Native'Address), 0));
      begin
         Process (View);
      end;
   end Read;

   procedure Update
     (Item    : in out PackedColorArray;
      Process : not null access procedure (Items : in out Color_Array)) is
      Count : constant Natural := Natural (Size (Item));
   begin
      if Count = 0 then
         declare
            Nothing : Color_Array (1 .. 0);
         begin
            Process (Nothing);
         end;
         return;
      end if;
      declare
         View : Color_Array (0 .. Count - 1)
           with Import, Address => Data (Item);
      begin
         Process (View);
      end;
   end Update;

end Godot.Packed_Arrays;
