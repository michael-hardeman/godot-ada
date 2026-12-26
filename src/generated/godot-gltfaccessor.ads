--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;

package Godot.GLTFAccessor is

   type GLTFAccessor is new Godot.Resource.Resource with null record;

   type GLTFAccessorType is
     (TYPE_SCALAR,
      TYPE_VEC2,
      TYPE_VEC3,
      TYPE_VEC4,
      TYPE_MAT2,
      TYPE_MAT3,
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
     (COMPONENT_TYPE_NONE,
      COMPONENT_TYPE_SIGNED_BYTE,
      COMPONENT_TYPE_UNSIGNED_BYTE,
      COMPONENT_TYPE_SIGNED_SHORT,
      COMPONENT_TYPE_UNSIGNED_SHORT,
      COMPONENT_TYPE_SIGNED_INT,
      COMPONENT_TYPE_UNSIGNED_INT,
      COMPONENT_TYPE_SINGLE_FLOAT,
      COMPONENT_TYPE_DOUBLE_FLOAT,
      COMPONENT_TYPE_HALF_FLOAT,
      COMPONENT_TYPE_SIGNED_LONG,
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

   function From_Dictionary (Dictionary_Value : Godot.Dictionary) return Godot.GLTFAccessor.GLTFAccessor'Class;

   function To_Dictionary (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.Dictionary;

   function Get_Buffer_View (Self : Godot.GLTFAccessor.GLTFAccessor) return Integer;

   procedure Set_Buffer_View (Self : Godot.GLTFAccessor.GLTFAccessor; Buffer_View : Integer);

   function Get_Byte_Offset (Self : Godot.GLTFAccessor.GLTFAccessor) return Long_Long_Integer;

   procedure Set_Byte_Offset (Self : Godot.GLTFAccessor.GLTFAccessor; Byte_Offset : Long_Long_Integer);

   function Get_Component_Type (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.GLTFAccessor.GLTFComponentType;

   procedure Set_Component_Type
     (Self           : Godot.GLTFAccessor.GLTFAccessor;
      Component_Type : Godot.GLTFAccessor.GLTFComponentType);

   function Get_Normalized (Self : Godot.GLTFAccessor.GLTFAccessor) return Boolean;

   procedure Set_Normalized (Self : Godot.GLTFAccessor.GLTFAccessor; Normalized : Boolean);

   function Get_Count (Self : Godot.GLTFAccessor.GLTFAccessor) return Long_Long_Integer;

   procedure Set_Count (Self : Godot.GLTFAccessor.GLTFAccessor; Count : Long_Long_Integer);

   function Get_Accessor_Type (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.GLTFAccessor.GLTFAccessorType;

   procedure Set_Accessor_Type
     (Self          : Godot.GLTFAccessor.GLTFAccessor;
      Accessor_Type : Godot.GLTFAccessor.GLTFAccessorType);

   function Get_Type (Self : Godot.GLTFAccessor.GLTFAccessor) return Integer;

   procedure Set_Type (Self : Godot.GLTFAccessor.GLTFAccessor; Type_Value : Integer);

   function Get_Min (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.PackedFloat64Array;

   procedure Set_Min (Self : Godot.GLTFAccessor.GLTFAccessor; Min : Godot.PackedFloat64Array);

   function Get_Max (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.PackedFloat64Array;

   procedure Set_Max (Self : Godot.GLTFAccessor.GLTFAccessor; Max : Godot.PackedFloat64Array);

   function Get_Sparse_Count (Self : Godot.GLTFAccessor.GLTFAccessor) return Long_Long_Integer;

   procedure Set_Sparse_Count (Self : Godot.GLTFAccessor.GLTFAccessor; Sparse_Count : Long_Long_Integer);

   function Get_Sparse_Indices_Buffer_View (Self : Godot.GLTFAccessor.GLTFAccessor) return Integer;

   procedure Set_Sparse_Indices_Buffer_View
     (Self                       : Godot.GLTFAccessor.GLTFAccessor;
      Sparse_Indices_Buffer_View : Integer);

   function Get_Sparse_Indices_Byte_Offset (Self : Godot.GLTFAccessor.GLTFAccessor) return Long_Long_Integer;

   procedure Set_Sparse_Indices_Byte_Offset
     (Self                       : Godot.GLTFAccessor.GLTFAccessor;
      Sparse_Indices_Byte_Offset : Long_Long_Integer);

   function Get_Sparse_Indices_Component_Type
     (Self : Godot.GLTFAccessor.GLTFAccessor) return Godot.GLTFAccessor.GLTFComponentType;

   procedure Set_Sparse_Indices_Component_Type
     (Self                          : Godot.GLTFAccessor.GLTFAccessor;
      Sparse_Indices_Component_Type : Godot.GLTFAccessor.GLTFComponentType);

   function Get_Sparse_Values_Buffer_View (Self : Godot.GLTFAccessor.GLTFAccessor) return Integer;

   procedure Set_Sparse_Values_Buffer_View
     (Self                      : Godot.GLTFAccessor.GLTFAccessor;
      Sparse_Values_Buffer_View : Integer);

   function Get_Sparse_Values_Byte_Offset (Self : Godot.GLTFAccessor.GLTFAccessor) return Long_Long_Integer;

   procedure Set_Sparse_Values_Byte_Offset
     (Self                      : Godot.GLTFAccessor.GLTFAccessor;
      Sparse_Values_Byte_Offset : Long_Long_Integer);

   --  Make Extended, an Ada type derived from GLTFAccessor, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFAccessor.GLTFAccessor with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.GLTFAccessor;
