--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
with Interfaces;
limited with Godot.ArrayMesh;
limited with Godot.Material;
limited with Godot.Mesh;

package Godot.ImporterMesh is

   --  A Resource that contains vertex array-based geometry during the import process.
   --
   --  ImporterMesh is a type of Resource analogous to ArrayMesh. It contains vertex array-based geometry,
   --  divided in surfaces. Each surface contains a completely separate array and a material used to draw it.
   --  Design wise, a mesh with multiple surfaces is preferred to a single surface, because objects created in 3D
   --  editing software commonly contain multiple materials.
   --  Unlike its runtime counterpart, ImporterMesh contains mesh data before various import steps, such as LOD
   --  and shadow mesh generation, have taken place. Modify surface data by calling Clear, followed by
   --  Add_Surface for each surface.
   type ImporterMesh is new Godot.Resource.Resource with null record;

   --  A new ImporterMesh, like ImporterMesh.new () in GDScript.
   function Create return ImporterMesh'Class;

   --  Merges multiple ImporterMeshes into a single ImporterMesh. Each input mesh is transformed by the
   --  corresponding Transform3D in the Relative_Transforms array, which must be the same size as
   --  Importer_Meshes. Negative scales are supported, and the winding order in the mesh data will be corrected
   --  to account for this.
   --  If Deduplicate_Surfaces is true and multiple meshes have surfaces with the same names and formats, the
   --  surfaces will be merged together when the meshes are merged, and will use the material from the first
   --  matching surface. This is useful for reducing the number of surfaces in the resulting mesh, and avoids
   --  duplicating materials. Surfaces with bone weights will never be deduplicated. If Deduplicate_Surfaces is
   --  false, the surfaces will always be kept separate, and will be given unique names.
   --  Warning: Blend shapes and LODs are not supported and will be discarded. Do not use this function to
   --  discard blend shapes and LODs, as support for these may be added in the future.
   --  Godot types: Importer_Meshes is Array[ImporterMesh]; Relative_Transforms is Array[Transform3D].
   function Merge_Importer_Meshes
     (Importer_Meshes      : Godot.GArray;
      Relative_Transforms  : Godot.GArray;
      Deduplicate_Surfaces : Boolean := True) return Godot.ImporterMesh.ImporterMesh'Class;

   --  Adds name for a blend shape that will be added with Add_Surface. Must be called before surface is added.
   procedure Add_Blend_Shape (Self : Godot.ImporterMesh.ImporterMesh; Name : Godot.GString);

   --  Returns the number of blend shapes that the mesh holds.
   function Get_Blend_Shape_Count (Self : Godot.ImporterMesh.ImporterMesh) return Integer;

   --  Returns the name of the blend shape at this index.
   function Get_Blend_Shape_Name
     (Self            : Godot.ImporterMesh.ImporterMesh;
      Blend_Shape_Idx : Integer) return Godot.GString;

   --  Sets the blend shape mode.
   procedure Set_Blend_Shape_Mode (Self : Godot.ImporterMesh.ImporterMesh; Mode : Godot.Mesh.BlendShapeMode);

   --  Returns the blend shape mode for this Mesh.
   function Get_Blend_Shape_Mode (Self : Godot.ImporterMesh.ImporterMesh) return Godot.Mesh.BlendShapeMode;

   --  Creates a new surface. Mesh.Get_Surface_Count will become the surf_idx for this new surface.
   --  Surfaces are created to be rendered using a Primitive, which may be any of the values defined in
   --  Mesh.PrimitiveType.
   --  The Arrays argument is an array of arrays. Each of the Mesh.ARRAY_MAX elements contains an array with some
   --  of the mesh data for this surface as described by the corresponding member of Mesh.ArrayType or null if it
   --  is not used by the surface. For example, arrays[0] is the array of vertices. That first vertex sub-array
   --  is always required; the others are optional. Adding an index array puts this surface into "index mode"
   --  where the vertex and other arrays become the sources of data and the index array defines the vertex order.
   --  All sub-arrays must have the same length as the vertex array (or be an exact multiple of the vertex
   --  array's length, when multiple elements of a sub-array correspond to a single vertex) or be empty, except
   --  for Mesh.ARRAY_INDEX if it is used.
   --  The Blend_Shapes argument is an array of vertex data for each blend shape. Each element is an array of the
   --  same structure as Arrays, but Mesh.ARRAY_VERTEX, Mesh.ARRAY_NORMAL, and Mesh.ARRAY_TANGENT are set if and
   --  only if they are set in Arrays and all other entries are null.
   --  The Lods argument is a dictionary with float keys and PackedInt32Array values. Each entry in the
   --  dictionary represents an LOD level of the surface, where the value is the Mesh.ARRAY_INDEX array to use
   --  for the LOD level and the key is roughly proportional to the distance at which the LOD stats being used.
   --  I.e., increasing the key of an LOD also increases the distance that the objects has to be from the camera
   --  before the LOD is used.
   --  The Flags argument is the bitwise OR of, as required: One value of Mesh.ArrayCustomFormat left shifted by
   --  ARRAY_FORMAT_CUSTOMn_SHIFT for each custom channel in use, Mesh.ARRAY_FLAG_USE_DYNAMIC_UPDATE,
   --  Mesh.ARRAY_FLAG_USE_8_BONE_WEIGHTS, or Mesh.ARRAY_FLAG_USES_EMPTY_VERTEX_ARRAY.
   --  Note: When using indices, it is recommended to only use points, lines, or triangles.
   --  Godot types: Blend_Shapes is Array[Array].
   procedure Add_Surface
     (Self           : Godot.ImporterMesh.ImporterMesh;
      Primitive      : Godot.Mesh.PrimitiveType;
      Arrays         : Godot.GArray;
      Blend_Shapes   : Godot.GArray := Godot.Empty;
      Lods           : Godot.Dictionary := Godot.Empty;
      Material_Value : Godot.Material.Material'Class;
      Name           : Godot.GString := "";
      Flags          : Interfaces.Unsigned_64 := 0);

   --  Add_Surface with Material_Value at its default.
   procedure Add_Surface
     (Self         : Godot.ImporterMesh.ImporterMesh;
      Primitive    : Godot.Mesh.PrimitiveType;
      Arrays       : Godot.GArray;
      Blend_Shapes : Godot.GArray := Godot.Empty;
      Lods         : Godot.Dictionary := Godot.Empty;
      Name         : Godot.GString := "";
      Flags        : Interfaces.Unsigned_64 := 0);

   --  Returns the number of surfaces that the mesh holds.
   function Get_Surface_Count (Self : Godot.ImporterMesh.ImporterMesh) return Integer;

   --  Returns the primitive type of the requested surface (see Add_Surface).
   function Get_Surface_Primitive_Type
     (Self        : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx : Integer) return Godot.Mesh.PrimitiveType;

   --  Gets the name assigned to this surface.
   function Get_Surface_Name (Self : Godot.ImporterMesh.ImporterMesh; Surface_Idx : Integer) return Godot.GString;

   --  Returns the arrays for the vertices, normals, UVs, etc. that make up the requested surface. See
   --  Add_Surface.
   function Get_Surface_Arrays (Self : Godot.ImporterMesh.ImporterMesh; Surface_Idx : Integer) return Godot.GArray;

   --  Returns a single set of blend shape arrays for the requested blend shape index for a surface.
   function Get_Surface_Blend_Shape_Arrays
     (Self            : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx     : Integer;
      Blend_Shape_Idx : Integer) return Godot.GArray;

   --  Returns the number of lods that the mesh holds on a given surface.
   function Get_Surface_Lod_Count (Self : Godot.ImporterMesh.ImporterMesh; Surface_Idx : Integer) return Integer;

   --  Returns the screen ratio which activates a lod for a surface.
   function Get_Surface_Lod_Size
     (Self        : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx : Integer;
      Lod_Idx     : Integer) return Float;

   --  Returns the index buffer of a lod for a surface.
   function Get_Surface_Lod_Indices
     (Self        : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx : Integer;
      Lod_Idx     : Integer) return Godot.PackedInt32Array;

   --  Returns a Material in a given surface. Surface is rendered using this material.
   function Get_Surface_Material
     (Self        : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx : Integer) return Godot.Material.Material'Class;

   --  Returns the format of the surface that the mesh holds.
   function Get_Surface_Format
     (Self        : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx : Integer) return Interfaces.Unsigned_64;

   --  Sets a name for a given surface.
   procedure Set_Surface_Name
     (Self        : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx : Integer;
      Name        : Godot.GString);

   --  Sets a Material for a given surface. Surface will be rendered using this material.
   procedure Set_Surface_Material
     (Self           : Godot.ImporterMesh.ImporterMesh;
      Surface_Idx    : Integer;
      Material_Value : Godot.Material.Material'Class);

   --  Generates all lods for this ImporterMesh.
   --  Normal_Merge_Angle is in degrees and used in the same way as the importer settings in lods.
   --  Normal_Split_Angle is not used and only remains for compatibility with older versions of the API.
   --  The number of generated lods can be accessed using Get_Surface_Lod_Count, and each LOD is available in
   --  Get_Surface_Lod_Size and Get_Surface_Lod_Indices.
   --  Bone_Transform_Array is an Array which can be either empty or contain Transform3Ds which, for each of the
   --  mesh's bone IDs, will apply mesh skinning when generating the LOD mesh variations. This is usually used to
   --  account for discrepancies in scale between the mesh itself and its skinning data.
   procedure Generate_Lods
     (Self                 : Godot.ImporterMesh.ImporterMesh;
      Normal_Merge_Angle   : Float;
      Normal_Split_Angle   : Float;
      Bone_Transform_Array : Godot.GArray);

   --  Returns the mesh data represented by this ImporterMesh as a usable ArrayMesh.
   --  This method caches the returned mesh, and subsequent calls will return the cached data until Clear is
   --  called.
   --  If not yet cached and Base_Mesh is provided, Base_Mesh will be used and mutated.
   function Get_Mesh
     (Self      : Godot.ImporterMesh.ImporterMesh;
      Base_Mesh : Godot.ArrayMesh.ArrayMesh'Class) return Godot.ArrayMesh.ArrayMesh'Class;

   --  Get_Mesh with Base_Mesh at its default.
   function Get_Mesh (Self : Godot.ImporterMesh.ImporterMesh) return Godot.ArrayMesh.ArrayMesh'Class;

   --  Converts the given Mesh into an ImporterMesh by copying all its surfaces, blend shapes, materials, and
   --  metadata into a new ImporterMesh object.
   function From_Mesh (Mesh_Value : Godot.Mesh.Mesh'Class) return Godot.ImporterMesh.ImporterMesh'Class;

   --  Removes all surfaces and blend shapes from this ImporterMesh.
   procedure Clear (Self : Godot.ImporterMesh.ImporterMesh);

   --  Sets the size hint of this mesh for lightmap-unwrapping in UV-space.
   procedure Set_Lightmap_Size_Hint (Self : Godot.ImporterMesh.ImporterMesh; Size : Godot.Vector2i);

   --  Returns the size hint of this mesh for lightmap-unwrapping in UV-space.
   function Get_Lightmap_Size_Hint (Self : Godot.ImporterMesh.ImporterMesh) return Godot.Vector2i;

   --  Make Extended, an Ada type derived from ImporterMesh, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ImporterMesh.ImporterMesh with private;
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
        (Extended, Name, "ImporterMesh", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.ImporterMesh;
