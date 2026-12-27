--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;

package Godot.GLTFAccessor is

   --  Represents a glTF accessor.
   --
   --  GLTFAccessor is a data structure representing a glTF accessor that would be found in the "accessors"
   --  array. A buffer is a blob of binary data. A buffer view is a slice of a buffer. An accessor is a typed
   --  interpretation of the data in a buffer view.
   --  Most custom data stored in glTF does not need accessors, only buffer views (see GLTFBufferView). Accessors
   --  are for more advanced use cases such as interleaved mesh data encoded for the GPU.
   type GLTFAccessor is new Godot.Resource.Resource with null record;

   type GLTFAccessorType is
      --  Accessor type "SCALAR". For the glTF object model, this can be used to map to a single float, int,
      --  or bool value, or a float array.
     (TYPE_SCALAR,
      --  Accessor type "VEC2". For the glTF object model, this maps to "float2", represented in the glTF JSON
      --  as an array of two floats.
      TYPE_VEC2,
      --  Accessor type "VEC3". For the glTF object model, this maps to "float3", represented in the glTF JSON
      --  as an array of three floats.
      TYPE_VEC3,
      --  Accessor type "VEC4". For the glTF object model, this maps to "float4", represented in the glTF JSON
      --  as an array of four floats.
      TYPE_VEC4,
      --  Accessor type "MAT2". For the glTF object model, this maps to "float2x2", represented in the glTF
      --  JSON as an array of four floats.
      TYPE_MAT2,
      --  Accessor type "MAT3". For the glTF object model, this maps to "float3x3", represented in the glTF
      --  JSON as an array of nine floats.
      TYPE_MAT3,
      --  Accessor type "MAT4". For the glTF object model, this maps to "float4x4", represented in the glTF
      --  JSON as an array of sixteen floats.
      TYPE_MAT4);
   for GLTFAccessorType use
     (TYPE_SCALAR => 0,
      TYPE_VEC2 => 1,
      TYPE_VEC3 => 2,
      TYPE_VEC4 => 3,
      TYPE_MAT2 => 4,
      TYPE_MAT3 => 5,
      TYPE_MAT4 => 6);
   for GLTFAccessorType'Size use 64;

   type GLTFComponentType is
      --  Component type "NONE". This is not a valid component type, and is used to indicate that the
      --  component type is not set.
     (COMPONENT_TYPE_NONE,
      --  Component type "BYTE". The value is 0x1400 which comes from OpenGL. This indicates data is stored in
      --  1-byte or 8-bit signed integers. This is a core part of the glTF specification.
      COMPONENT_TYPE_SIGNED_BYTE,
      --  Component type "UNSIGNED_BYTE". The value is 0x1401 which comes from OpenGL. This indicates data is
      --  stored in 1-byte or 8-bit unsigned integers. This is a core part of the glTF specification.
      COMPONENT_TYPE_UNSIGNED_BYTE,
      --  Component type "SHORT". The value is 0x1402 which comes from OpenGL. This indicates data is stored
      --  in 2-byte or 16-bit signed integers. This is a core part of the glTF specification.
      COMPONENT_TYPE_SIGNED_SHORT,
      --  Component type "UNSIGNED_SHORT". The value is 0x1403 which comes from OpenGL. This indicates data is
      --  stored in 2-byte or 16-bit unsigned integers. This is a core part of the glTF specification.
      COMPONENT_TYPE_UNSIGNED_SHORT,
      --  Component type "INT". The value is 0x1404 which comes from OpenGL. This indicates data is stored in
      --  4-byte or 32-bit signed integers. This is NOT a core part of the glTF specification, and may not be
      --  supported by all glTF importers. May be used by some extensions including KHR_interactivity.
      COMPONENT_TYPE_SIGNED_INT,
      --  Component type "UNSIGNED_INT". The value is 0x1405 which comes from OpenGL. This indicates data is
      --  stored in 4-byte or 32-bit unsigned integers. This is a core part of the glTF specification.
      COMPONENT_TYPE_UNSIGNED_INT,
      --  Component type "FLOAT". The value is 0x1406 which comes from OpenGL. This indicates data is stored
      --  in 4-byte or 32-bit floating-point numbers. This is a core part of the glTF specification.
      COMPONENT_TYPE_SINGLE_FLOAT,
      --  Component type "DOUBLE". The value is 0x140A which comes from OpenGL. This indicates data is stored
      --  in 8-byte or 64-bit floating-point numbers. This is NOT a core part of the glTF specification, and
      --  may not be supported by all glTF importers. May be used by some extensions including
      --  KHR_interactivity.
      COMPONENT_TYPE_DOUBLE_FLOAT,
      --  Component type "HALF_FLOAT". The value is 0x140B which comes from OpenGL. This indicates data is
      --  stored in 2-byte or 16-bit floating-point numbers. This is NOT a core part of the glTF
      --  specification, and may not be supported by all glTF importers. May be used by some extensions
      --  including KHR_interactivity.
      COMPONENT_TYPE_HALF_FLOAT,
      --  Component type "LONG". The value is 0x140E which comes from OpenGL. This indicates data is stored in
      --  8-byte or 64-bit signed integers. This is NOT a core part of the glTF specification, and may not be
      --  supported by all glTF importers. May be used by some extensions including KHR_interactivity.
      COMPONENT_TYPE_SIGNED_LONG,
      --  Component type "UNSIGNED_LONG". The value is 0x140F which comes from OpenGL. This indicates data is
      --  stored in 8-byte or 64-bit unsigned integers. This is NOT a core part of the glTF specification, and
      --  may not be supported by all glTF importers. May be used by some extensions including
      --  KHR_interactivity.
      COMPONENT_TYPE_UNSIGNED_LONG);
   for GLTFComponentType use
     (COMPONENT_TYPE_NONE => 0,
      COMPONENT_TYPE_SIGNED_BYTE => 5120,
      COMPONENT_TYPE_UNSIGNED_BYTE => 5121,
      COMPONENT_TYPE_SIGNED_SHORT => 5122,
      COMPONENT_TYPE_UNSIGNED_SHORT => 5123,
      COMPONENT_TYPE_SIGNED_INT => 5124,
      COMPONENT_TYPE_UNSIGNED_INT => 5125,
      COMPONENT_TYPE_SINGLE_FLOAT => 5126,
      COMPONENT_TYPE_DOUBLE_FLOAT => 5130,
      COMPONENT_TYPE_HALF_FLOAT => 5131,
      COMPONENT_TYPE_SIGNED_LONG => 5134,
      COMPONENT_TYPE_UNSIGNED_LONG => 5135);
   for GLTFComponentType'Size use 64;

   --  A new GLTFAccessor, like GLTFAccessor.new () in GDScript.
   function Create return GLTFAccessor'Class;

   --  Creates a new GLTFAccessor instance by parsing the given Dictionary.
   function From_Dictionary (Dictionary_Value : Godot.Dictionary) return Godot.GLTFAccessor.GLTFAccessor'Class;

   --  Serializes this GLTFAccessor instance into a Dictionary.
   function To_Dictionary (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.Dictionary;

   --  The index of the buffer view this accessor is referencing. If -1, this accessor is not referencing any
   --  buffer view.
   function Get_Buffer_View (Self : Godot.GLTFAccessor.GLTFAccessor) return Integer;

   --  The index of the buffer view this accessor is referencing. If -1, this accessor is not referencing any
   --  buffer view.
   procedure Set_Buffer_View (Self : Godot.GLTFAccessor.GLTFAccessor; Buffer_View : Integer);

   --  The offset relative to the start of the buffer view in bytes.
   function Get_Byte_Offset (Self : Godot.GLTFAccessor.GLTFAccessor) return Long_Long_Integer;

   --  The offset relative to the start of the buffer view in bytes.
   procedure Set_Byte_Offset (Self : Godot.GLTFAccessor.GLTFAccessor; Byte_Offset : Long_Long_Integer);

   --  The glTF component type as an enum. See GLTFComponentType for possible values. Within the core glTF
   --  specification, a value of 5125 or "UNSIGNED_INT" must not be used for any accessor that is not referenced
   --  by mesh.primitive.indices.
   function Get_Component_Type (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.GLTFAccessor.GLTFComponentType;

   --  The glTF component type as an enum. See GLTFComponentType for possible values. Within the core glTF
   --  specification, a value of 5125 or "UNSIGNED_INT" must not be used for any accessor that is not referenced
   --  by mesh.primitive.indices.
   procedure Set_Component_Type
     (Self           : Godot.GLTFAccessor.GLTFAccessor;
      Component_Type : Godot.GLTFAccessor.GLTFComponentType);

   --  Specifies whether integer data values are normalized before usage.
   function Get_Normalized (Self : Godot.GLTFAccessor.GLTFAccessor) return Boolean;

   --  Specifies whether integer data values are normalized before usage.
   procedure Set_Normalized (Self : Godot.GLTFAccessor.GLTFAccessor; Normalized : Boolean);

   --  The number of elements referenced by this accessor.
   function Get_Count (Self : Godot.GLTFAccessor.GLTFAccessor) return Long_Long_Integer;

   --  The number of elements referenced by this accessor.
   procedure Set_Count (Self : Godot.GLTFAccessor.GLTFAccessor; Count : Long_Long_Integer);

   --  The glTF accessor type, as an enum.
   function Get_Accessor_Type (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.GLTFAccessor.GLTFAccessorType;

   --  The glTF accessor type, as an enum.
   procedure Set_Accessor_Type
     (Self          : Godot.GLTFAccessor.GLTFAccessor;
      Accessor_Type : Godot.GLTFAccessor.GLTFAccessorType);

   --  The glTF accessor type, as an int. Possible values are 0 for "SCALAR", 1 for "VEC2", 2 for "VEC3", 3 for
   --  "VEC4", 4 for "MAT2", 5 for "MAT3", and 6 for "MAT4".
   function Get_Type (Self : Godot.GLTFAccessor.GLTFAccessor) return Integer;

   --  The glTF accessor type, as an int. Possible values are 0 for "SCALAR", 1 for "VEC2", 2 for "VEC3", 3 for
   --  "VEC4", 4 for "MAT2", 5 for "MAT3", and 6 for "MAT4".
   procedure Set_Type (Self : Godot.GLTFAccessor.GLTFAccessor; Type_Value : Integer);

   --  Minimum value of each component in this accessor.
   function Get_Min (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.PackedFloat64Array;

   --  Minimum value of each component in this accessor.
   procedure Set_Min (Self : Godot.GLTFAccessor.GLTFAccessor; Min : Godot.PackedFloat64Array);

   --  Maximum value of each component in this accessor.
   function Get_Max (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.PackedFloat64Array;

   --  Maximum value of each component in this accessor.
   procedure Set_Max (Self : Godot.GLTFAccessor.GLTFAccessor; Max : Godot.PackedFloat64Array);

   --  Number of deviating accessor values stored in the sparse array.
   function Get_Sparse_Count (Self : Godot.GLTFAccessor.GLTFAccessor) return Long_Long_Integer;

   --  Number of deviating accessor values stored in the sparse array.
   procedure Set_Sparse_Count (Self : Godot.GLTFAccessor.GLTFAccessor; Sparse_Count : Long_Long_Integer);

   --  The index of the buffer view with sparse indices. The referenced buffer view MUST NOT have its target or
   --  byteStride properties defined. The buffer view and the optional byteOffset MUST be aligned to the
   --  componentType byte length.
   function Get_Sparse_Indices_Buffer_View (Self : Godot.GLTFAccessor.GLTFAccessor) return Integer;

   --  The index of the buffer view with sparse indices. The referenced buffer view MUST NOT have its target or
   --  byteStride properties defined. The buffer view and the optional byteOffset MUST be aligned to the
   --  componentType byte length.
   procedure Set_Sparse_Indices_Buffer_View
     (Self                       : Godot.GLTFAccessor.GLTFAccessor;
      Sparse_Indices_Buffer_View : Integer);

   --  The offset relative to the start of the buffer view in bytes.
   function Get_Sparse_Indices_Byte_Offset (Self : Godot.GLTFAccessor.GLTFAccessor) return Long_Long_Integer;

   --  The offset relative to the start of the buffer view in bytes.
   procedure Set_Sparse_Indices_Byte_Offset
     (Self                       : Godot.GLTFAccessor.GLTFAccessor;
      Sparse_Indices_Byte_Offset : Long_Long_Integer);

   --  The indices component data type as an enum. Possible values are 5121 for "UNSIGNED_BYTE", 5123 for
   --  "UNSIGNED_SHORT", and 5125 for "UNSIGNED_INT".
   function Get_Sparse_Indices_Component_Type
     (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.GLTFAccessor.GLTFComponentType;

   --  The indices component data type as an enum. Possible values are 5121 for "UNSIGNED_BYTE", 5123 for
   --  "UNSIGNED_SHORT", and 5125 for "UNSIGNED_INT".
   procedure Set_Sparse_Indices_Component_Type
     (Self                          : Godot.GLTFAccessor.GLTFAccessor;
      Sparse_Indices_Component_Type : Godot.GLTFAccessor.GLTFComponentType);

   --  The index of the bufferView with sparse values. The referenced buffer view MUST NOT have its target or
   --  byteStride properties defined.
   function Get_Sparse_Values_Buffer_View (Self : Godot.GLTFAccessor.GLTFAccessor) return Integer;

   --  The index of the bufferView with sparse values. The referenced buffer view MUST NOT have its target or
   --  byteStride properties defined.
   procedure Set_Sparse_Values_Buffer_View
     (Self                      : Godot.GLTFAccessor.GLTFAccessor;
      Sparse_Values_Buffer_View : Integer);

   --  The offset relative to the start of the bufferView in bytes.
   function Get_Sparse_Values_Byte_Offset (Self : Godot.GLTFAccessor.GLTFAccessor) return Long_Long_Integer;

   --  The offset relative to the start of the bufferView in bytes.
   procedure Set_Sparse_Values_Byte_Offset
     (Self                      : Godot.GLTFAccessor.GLTFAccessor;
      Sparse_Values_Byte_Offset : Long_Long_Integer);

   --  Make Extended, an Ada type derived from GLTFAccessor, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFAccessor.GLTFAccessor with private;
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
      --  Override this method to customize the newly duplicated resource created from
      --  PackedScene.Instantiate, if the original's resource_local_to_scene is set to true. (Godot's
      --  _setup_local_to_scene; in full: Godot.Resource.Extension)
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to return a custom RID when Get_Rid is called. (Godot's _get_rid; in full:
      --  Godot.Resource.Extension)
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  For resources that store state in non-exported properties, such as via Object.Validate_Property or
      --  Object.Get_Property_List, this method must be implemented to clear them. (Godot's _reset_state; in
      --  full: Godot.Resource.Extension)
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to execute additional logic after Set_Path_Cache is called on this object.
      --  (Godot's _set_path_cache; in full: Godot.Resource.Extension)
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "GLTFAccessor", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.GLTFAccessor;
