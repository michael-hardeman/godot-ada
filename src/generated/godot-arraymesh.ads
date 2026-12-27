--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Mesh;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.Material;

package Godot.ArrayMesh is

   --  Mesh type that provides utility for constructing a surface from arrays.
   --
   --  The ArrayMesh is used to construct a Mesh by specifying the attributes as arrays.
   --  The most basic example is the creation of a single triangle:
   --
   --    var vertices = PackedVector3Array()
   --    vertices.push_back(Vector3(0, 1, 0))
   --    vertices.push_back(Vector3(1, 0, 0))
   --    vertices.push_back(Vector3(0, 0, 1))
   --
   --    # Initialize the ArrayMesh.
   --    var arr_mesh = ArrayMesh.new()
   --    var arrays = []
   --    arrays.resize(Mesh.ARRAY_MAX)
   --    arrays[Mesh.ARRAY_VERTEX] = vertices
   --
   --    # Create the Mesh.
   --    arr_mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, arrays)
   --    var m = MeshInstance3D.new()
   --    m.mesh = arr_mesh
   --
   --  The MeshInstance3D is ready to be added to the SceneTree to be shown.
   --  See also ImmediateMesh, MeshDataTool and SurfaceTool for procedural geometry generation.
   --  Note: Godot uses clockwise winding order (https://learnopengl.com/Advanced-OpenGL/Face-culling) for front
   --  faces of triangle primitive modes.
   type ArrayMesh is new Godot.Mesh.Mesh with null record;

   --  A new ArrayMesh, like ArrayMesh.new () in GDScript.
   function Create return ArrayMesh'Class;

   --  Adds name for a blend shape that will be added with Add_Surface_From_Arrays. Must be called before surface
   --  is added.
   procedure Add_Blend_Shape (Self : Godot.ArrayMesh.ArrayMesh; Name : Godot.StringName);

   --  Returns the number of blend shapes that the ArrayMesh holds.
   function Get_Blend_Shape_Count (Self : Godot.ArrayMesh.ArrayMesh) return Integer;

   --  Returns the name of the blend shape at this index.
   function Get_Blend_Shape_Name (Self : Godot.ArrayMesh.ArrayMesh; Index : Integer) return Godot.StringName;

   --  Sets the name of the blend shape at this index.
   procedure Set_Blend_Shape_Name
     (Self  : Godot.ArrayMesh.ArrayMesh;
      Index : Integer;
      Name  : Godot.StringName);

   --  Removes all blend shapes from this ArrayMesh.
   procedure Clear_Blend_Shapes (Self : Godot.ArrayMesh.ArrayMesh);

   --  The blend shape mode.
   procedure Set_Blend_Shape_Mode (Self : Godot.ArrayMesh.ArrayMesh; Mode : Godot.Mesh.BlendShapeMode);

   --  The blend shape mode.
   function Get_Blend_Shape_Mode (Self : Godot.ArrayMesh.ArrayMesh) return Godot.Mesh.BlendShapeMode;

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
   procedure Add_Surface_From_Arrays
     (Self         : Godot.ArrayMesh.ArrayMesh;
      Primitive    : Godot.Mesh.PrimitiveType;
      Arrays       : Godot.GArray;
      Blend_Shapes : Godot.GArray := Godot.Empty;
      Lods         : Godot.Dictionary := Godot.Empty;
      Flags        : Godot.Mesh.ArrayFormat := Godot.Mesh.ArrayFormat (0));

   --  Removes all surfaces from this ArrayMesh.
   procedure Clear_Surfaces (Self : Godot.ArrayMesh.ArrayMesh);

   --  Removes the surface at the given index from the Mesh, shifting surfaces with higher index down by one.
   procedure Surface_Remove (Self : Godot.ArrayMesh.ArrayMesh; Surf_Idx : Integer);

   --  Updates the vertex buffer of this mesh's surface with the given Data. The expected data per vertex is 12
   --  or 8 bytes (4 bytes per float, 2 floats per Vector2, and 3 floats per Vector3) depending on if the mesh is
   --  using Vector3 or Vector2 vertices. This value can be determined with
   --  RenderingServer.Mesh_Surface_Get_Format_Vertex_Stride.
   --  The starting point of the updates can be changed with Offset. The value of Offset should be a multiple of
   --  12 bytes in most cases to align to each vertex.
   --  A PackedVector3Array of vertex locations can be converted into a PackedByteArray using
   --  PackedVector3Array.To_Byte_Array for use in Data.
   procedure Surface_Update_Vertex_Region
     (Self     : Godot.ArrayMesh.ArrayMesh;
      Surf_Idx : Integer;
      Offset   : Integer;
      Data     : Godot.PackedByteArray);

   --  Updates the attribute buffer of this mesh's surface with the given Data. The expected data per attribute
   --  is 12 or 8 bytes (4 bytes per float, 2 floats per Vector2, and 3 floats per Vector3) depending on if the
   --  mesh is using Vector3 or Vector2 vertices. This value can be determined with
   --  RenderingServer.Mesh_Surface_Get_Format_Attribute_Stride.
   --  The starting point of the updates can be changed with Offset. The value of Offset should be a multiple of
   --  12 bytes in most cases to align to each attribute.
   --  A PackedVector3Array of attribute locations can be converted into a PackedByteArray using
   --  PackedVector3Array.To_Byte_Array for use in Data.
   procedure Surface_Update_Attribute_Region
     (Self     : Godot.ArrayMesh.ArrayMesh;
      Surf_Idx : Integer;
      Offset   : Integer;
      Data     : Godot.PackedByteArray);

   --  Updates the skin buffer of this mesh's surface with the given Data. The expected data per skin is 12 or 8
   --  bytes (4 bytes per float, 2 floats per Vector2, and 3 floats per Vector3) depending on if the mesh is
   --  using Vector3 or Vector2 vertices. This value can be determined with
   --  RenderingServer.Mesh_Surface_Get_Format_Skin_Stride.
   --  The starting point of the updates can be changed with Offset. The value of Offset should be a multiple of
   --  12 bytes in most cases to align to each skin.
   --  A PackedVector3Array of skin locations can be converted into a PackedByteArray using
   --  PackedVector3Array.To_Byte_Array for use in Data.
   procedure Surface_Update_Skin_Region
     (Self     : Godot.ArrayMesh.ArrayMesh;
      Surf_Idx : Integer;
      Offset   : Integer;
      Data     : Godot.PackedByteArray);

   --  Returns the length in vertices of the vertex array in the requested surface (see Add_Surface_From_Arrays).
   function Surface_Get_Array_Len (Self : Godot.ArrayMesh.ArrayMesh; Surf_Idx : Integer) return Integer;

   --  Returns the length in indices of the index array in the requested surface (see Add_Surface_From_Arrays).
   function Surface_Get_Array_Index_Len (Self : Godot.ArrayMesh.ArrayMesh; Surf_Idx : Integer) return Integer;

   --  Returns the format mask of the requested surface (see Add_Surface_From_Arrays).
   function Surface_Get_Format (Self : Godot.ArrayMesh.ArrayMesh; Surf_Idx : Integer) return Godot.Mesh.ArrayFormat;

   --  Returns the primitive type of the requested surface (see Add_Surface_From_Arrays).
   function Surface_Get_Primitive_Type
     (Self     : Godot.ArrayMesh.ArrayMesh;
      Surf_Idx : Integer) return Godot.Mesh.PrimitiveType;

   --  Returns the index of the first surface with this name held within this ArrayMesh. If none are found, -1 is
   --  returned.
   function Surface_Find_By_Name (Self : Godot.ArrayMesh.ArrayMesh; Name : Godot.GString) return Integer;

   --  Sets a name for a given surface.
   procedure Surface_Set_Name
     (Self     : Godot.ArrayMesh.ArrayMesh;
      Surf_Idx : Integer;
      Name     : Godot.GString);

   --  Gets the name assigned to this surface.
   function Surface_Get_Name (Self : Godot.ArrayMesh.ArrayMesh; Surf_Idx : Integer) return Godot.GString;

   --  Regenerates tangents for each of the ArrayMesh's surfaces.
   procedure Regen_Normal_Maps (Self : Godot.ArrayMesh.ArrayMesh);

   --  Performs a UV unwrap on the ArrayMesh to prepare the mesh for lightmapping.
   function Lightmap_Unwrap
     (Self       : Godot.ArrayMesh.ArrayMesh;
      Transform  : Godot.Transform3D;
      Texel_Size : Float) return Godot.Global_Scope.Error;

   --  Lightmap_Unwrap, raising Godot_Error unless the result is OK.
   procedure Lightmap_Unwrap
     (Self       : Godot.ArrayMesh.ArrayMesh;
      Transform  : Godot.Transform3D;
      Texel_Size : Float);

   --  Overrides the AABB with one defined by user for use with frustum culling. Especially useful to avoid
   --  unexpected culling when using a shader to offset vertices.
   procedure Set_Custom_Aabb (Self : Godot.ArrayMesh.ArrayMesh; Aabb_Value : Godot.AABB);

   --  Overrides the AABB with one defined by user for use with frustum culling. Especially useful to avoid
   --  unexpected culling when using a shader to offset vertices.
   function Get_Custom_Aabb (Self : Godot.ArrayMesh.ArrayMesh) return Godot.AABB;

   --  An optional mesh which can be used for rendering shadows and the depth prepass. Can be used to increase
   --  performance by supplying a mesh with fused vertices and only vertex position data (without normals, UVs,
   --  colors, etc.).
   --  Note: This mesh must have exactly the same vertex positions as the source mesh (including the source
   --  mesh's LODs, if present). If vertex positions differ, then the mesh will not draw correctly.
   procedure Set_Shadow_Mesh (Self : Godot.ArrayMesh.ArrayMesh; Mesh : Godot.ArrayMesh.ArrayMesh'Class);

   --  An optional mesh which can be used for rendering shadows and the depth prepass. Can be used to increase
   --  performance by supplying a mesh with fused vertices and only vertex position data (without normals, UVs,
   --  colors, etc.).
   --  Note: This mesh must have exactly the same vertex positions as the source mesh (including the source
   --  mesh's LODs, if present). If vertex positions differ, then the mesh will not draw correctly.
   function Get_Shadow_Mesh (Self : Godot.ArrayMesh.ArrayMesh) return Godot.ArrayMesh.ArrayMesh'Class;

   --  Make Extended, an Ada type derived from ArrayMesh, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ArrayMesh.ArrayMesh with private;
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
      --  Virtual method to override the surface count for a custom class extending Mesh. (Godot's
      --  _get_surface_count; in full: Godot.Mesh.Extension)
      Get_Surface_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Virtual method to override the surface array length for a custom class extending Mesh. (Godot's
      --  _surface_get_array_len; in full: Godot.Mesh.Extension)
      Surface_Get_Array_Len :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := null;
      --  Virtual method to override the surface array index length for a custom class extending Mesh.
      --  (Godot's _surface_get_array_index_len; in full: Godot.Mesh.Extension)
      Surface_Get_Array_Index_Len :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := null;
      --  Virtual method to override the surface arrays for a custom class extending Mesh. (Godot's
      --  _surface_get_arrays; in full: Godot.Mesh.Extension)
      Surface_Get_Arrays :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GArray := null;
      --  Virtual method to override the blend shape arrays for a custom class extending Mesh. (Godot's
      --  _surface_get_blend_shape_arrays; in full: Godot.Mesh.Extension)
      Surface_Get_Blend_Shape_Arrays :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GArray := null;
      --  Virtual method to override the surface LODs for a custom class extending Mesh. (Godot's
      --  _surface_get_lods; in full: Godot.Mesh.Extension)
      Surface_Get_Lods :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.Dictionary := null;
      --  Virtual method to override the surface format for a custom class extending Mesh. (Godot's
      --  _surface_get_format; in full: Godot.Mesh.Extension)
      Surface_Get_Format :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_32 := null;
      --  Virtual method to override the surface primitive type for a custom class extending Mesh. (Godot's
      --  _surface_get_primitive_type; in full: Godot.Mesh.Extension)
      Surface_Get_Primitive_Type :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_32 := null;
      --  Virtual method to override the setting of a Material at the given Index for a custom class extending
      --  Mesh. (Godot's _surface_set_material; in full: Godot.Mesh.Extension)
      Surface_Set_Material :
        access procedure
          (Self           : in out Extended;
           Index          : Integer;
           Material_Value : Godot.Material.Material'Class) := null;
      --  Virtual method to override the surface material for a custom class extending Mesh. (Godot's
      --  _surface_get_material; in full: Godot.Mesh.Extension)
      Surface_Get_Material :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.Material.Material'Class := null;
      --  Virtual method to override the number of blend shapes for a custom class extending Mesh. (Godot's
      --  _get_blend_shape_count; in full: Godot.Mesh.Extension)
      Get_Blend_Shape_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Virtual method to override the retrieval of blend shape names for a custom class extending Mesh.
      --  (Godot's _get_blend_shape_name; in full: Godot.Mesh.Extension)
      Get_Blend_Shape_Name :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.StringName := null;
      --  Virtual method to override the names of blend shapes for a custom class extending Mesh. (Godot's
      --  _set_blend_shape_name; in full: Godot.Mesh.Extension)
      Set_Blend_Shape_Name :
        access procedure
          (Self  : in out Extended;
           Index : Integer;
           Name  : Godot.StringName) := null;
      --  Virtual method to override the AABB for a custom class extending Mesh. (Godot's _get_aabb; in full:
      --  Godot.Mesh.Extension)
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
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
        (Extended, Name, "ArrayMesh", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.ArrayMesh;
