--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
with Interfaces;
limited with Godot.ConcavePolygonShape3D;
limited with Godot.ConvexPolygonShape3D;
limited with Godot.Material;
limited with Godot.TriangleMesh;

package Godot.Mesh is

   --  A Resource that contains vertex array-based geometry.
   --
   --  Mesh is a type of Resource that contains vertex array-based geometry, divided in surfaces. Each surface
   --  contains a completely separate array and a material used to draw it. Design wise, a mesh with multiple
   --  surfaces is preferred to a single surface, because objects created in 3D editing software commonly contain
   --  multiple materials. The maximum number of surfaces per mesh is RenderingServer.MAX_MESH_SURFACES.
   type Mesh is new Godot.Resource.Resource with null record;

   type PrimitiveType is
      --  Render array as points (one vertex equals one point).
     (PRIMITIVE_POINTS,
      --  Render array as lines (every two vertices a line is created).
      PRIMITIVE_LINES,
      --  Render array as line strip.
      PRIMITIVE_LINE_STRIP,
      --  Render array as triangles (every three vertices a triangle is created).
      PRIMITIVE_TRIANGLES,
      --  Render array as triangle strips.
      PRIMITIVE_TRIANGLE_STRIP);
   for PrimitiveType use
     (PRIMITIVE_POINTS => 0,
      PRIMITIVE_LINES => 1,
      PRIMITIVE_LINE_STRIP => 2,
      PRIMITIVE_TRIANGLES => 3,
      PRIMITIVE_TRIANGLE_STRIP => 4);
   for PrimitiveType'Size use 64;

   type ArrayType is
      --  PackedVector3Array, PackedVector2Array, or Array of vertex positions.
     (ARRAY_VERTEX,
      --  PackedVector3Array of vertex normals.
      --  Note: The array has to consist of normal vectors, otherwise they will be normalized by the engine,
      --  potentially causing visual discrepancies.
      ARRAY_NORMAL,
      --  PackedFloat32Array of vertex tangents. Each element in groups of 4 floats, first 3 floats determine
      --  the tangent, and the last the binormal direction as -1 or 1.
      ARRAY_TANGENT,
      --  PackedColorArray of vertex colors.
      ARRAY_COLOR,
      --  PackedVector2Array for UV coordinates.
      ARRAY_TEX_UV,
      --  PackedVector2Array for second UV coordinates.
      ARRAY_TEX_UV2,
      --  Contains custom color channel 0. PackedByteArray if (format >> Mesh.ARRAY_FORMAT_CUSTOM0_SHIFT) &
      --  Mesh.ARRAY_FORMAT_CUSTOM_MASK is ARRAY_CUSTOM_RGBA8_UNORM, ARRAY_CUSTOM_RGBA8_SNORM,
      --  ARRAY_CUSTOM_RG_HALF, or ARRAY_CUSTOM_RGBA_HALF. PackedFloat32Array otherwise.
      ARRAY_CUSTOM0,
      --  Contains custom color channel 1. PackedByteArray if (format >> Mesh.ARRAY_FORMAT_CUSTOM1_SHIFT) &
      --  Mesh.ARRAY_FORMAT_CUSTOM_MASK is ARRAY_CUSTOM_RGBA8_UNORM, ARRAY_CUSTOM_RGBA8_SNORM,
      --  ARRAY_CUSTOM_RG_HALF, or ARRAY_CUSTOM_RGBA_HALF. PackedFloat32Array otherwise.
      ARRAY_CUSTOM1,
      --  Contains custom color channel 2. PackedByteArray if (format >> Mesh.ARRAY_FORMAT_CUSTOM2_SHIFT) &
      --  Mesh.ARRAY_FORMAT_CUSTOM_MASK is ARRAY_CUSTOM_RGBA8_UNORM, ARRAY_CUSTOM_RGBA8_SNORM,
      --  ARRAY_CUSTOM_RG_HALF, or ARRAY_CUSTOM_RGBA_HALF. PackedFloat32Array otherwise.
      ARRAY_CUSTOM2,
      --  Contains custom color channel 3. PackedByteArray if (format >> Mesh.ARRAY_FORMAT_CUSTOM3_SHIFT) &
      --  Mesh.ARRAY_FORMAT_CUSTOM_MASK is ARRAY_CUSTOM_RGBA8_UNORM, ARRAY_CUSTOM_RGBA8_SNORM,
      --  ARRAY_CUSTOM_RG_HALF, or ARRAY_CUSTOM_RGBA_HALF. PackedFloat32Array otherwise.
      ARRAY_CUSTOM3,
      --  PackedFloat32Array or PackedInt32Array of bone indices. Contains either 4 or 8 numbers per vertex
      --  depending on the presence of the ARRAY_FLAG_USE_8_BONE_WEIGHTS flag.
      ARRAY_BONES,
      --  PackedFloat32Array or PackedFloat64Array of bone weights in the range 0.0 to 1.0 (inclusive).
      --  Contains either 4 or 8 numbers per vertex depending on the presence of the
      --  ARRAY_FLAG_USE_8_BONE_WEIGHTS flag.
      ARRAY_WEIGHTS,
      --  PackedInt32Array of integers used as indices referencing vertices, colors, normals, tangents, and
      --  textures. All of those arrays must have the same number of elements as the vertex array. No index
      --  can be beyond the vertex array size. When this index array is present, it puts the function into
      --  "index mode," where the index selects the i'th vertex, normal, tangent, color, UV, etc. This means
      --  if you want to have different normals or colors along an edge, you have to duplicate the vertices.
      --  For triangles, the index array is interpreted as triples, referring to the vertices of each
      --  triangle. For lines, the index array is in pairs indicating the start and end of each line.
      ARRAY_INDEX,
      --  Represents the size of the ArrayType enum.
      ARRAY_MAX);
   for ArrayType use
     (ARRAY_VERTEX => 0,
      ARRAY_NORMAL => 1,
      ARRAY_TANGENT => 2,
      ARRAY_COLOR => 3,
      ARRAY_TEX_UV => 4,
      ARRAY_TEX_UV2 => 5,
      ARRAY_CUSTOM0 => 6,
      ARRAY_CUSTOM1 => 7,
      ARRAY_CUSTOM2 => 8,
      ARRAY_CUSTOM3 => 9,
      ARRAY_BONES => 10,
      ARRAY_WEIGHTS => 11,
      ARRAY_INDEX => 12,
      ARRAY_MAX => 13);
   for ArrayType'Size use 64;

   type ArrayCustomFormat is
      --  Indicates this custom channel contains unsigned normalized byte colors from 0 to 1, encoded as
      --  PackedByteArray.
     (ARRAY_CUSTOM_RGBA8_UNORM,
      --  Indicates this custom channel contains signed normalized byte colors from -1 to 1, encoded as
      --  PackedByteArray.
      ARRAY_CUSTOM_RGBA8_SNORM,
      --  Indicates this custom channel contains half precision float colors, encoded as PackedByteArray. Only
      --  red and green channels are used.
      ARRAY_CUSTOM_RG_HALF,
      --  Indicates this custom channel contains half precision float colors, encoded as PackedByteArray.
      ARRAY_CUSTOM_RGBA_HALF,
      --  Indicates this custom channel contains full float colors, in a PackedFloat32Array. Only the red
      --  channel is used.
      ARRAY_CUSTOM_R_FLOAT,
      --  Indicates this custom channel contains full float colors, in a PackedFloat32Array. Only red and
      --  green channels are used.
      ARRAY_CUSTOM_RG_FLOAT,
      --  Indicates this custom channel contains full float colors, in a PackedFloat32Array. Only red, green
      --  and blue channels are used.
      ARRAY_CUSTOM_RGB_FLOAT,
      --  Indicates this custom channel contains full float colors, in a PackedFloat32Array.
      ARRAY_CUSTOM_RGBA_FLOAT,
      --  Represents the size of the ArrayCustomFormat enum.
      ARRAY_CUSTOM_MAX);
   for ArrayCustomFormat use
     (ARRAY_CUSTOM_RGBA8_UNORM => 0,
      ARRAY_CUSTOM_RGBA8_SNORM => 1,
      ARRAY_CUSTOM_RG_HALF => 2,
      ARRAY_CUSTOM_RGBA_HALF => 3,
      ARRAY_CUSTOM_R_FLOAT => 4,
      ARRAY_CUSTOM_RG_FLOAT => 5,
      ARRAY_CUSTOM_RGB_FLOAT => 6,
      ARRAY_CUSTOM_RGBA_FLOAT => 7,
      ARRAY_CUSTOM_MAX => 8);
   for ArrayCustomFormat'Size use 64;

   type ArrayFormat is new Interfaces.Unsigned_64;
   --  Mesh array contains vertices. All meshes require a vertex array so this should always be present.
   ARRAY_FORMAT_VERTEX                : constant ArrayFormat := 1;
   --  Mesh array contains normals.
   ARRAY_FORMAT_NORMAL                : constant ArrayFormat := 2;
   --  Number of format bits per custom channel. See ArrayCustomFormat.
   ARRAY_FORMAT_CUSTOM_BITS           : constant ArrayFormat := 3;
   --  Mesh array contains tangents.
   ARRAY_FORMAT_TANGENT               : constant ArrayFormat := 4;
   --  Mask of mesh channels permitted in blend shapes.
   ARRAY_FORMAT_BLEND_SHAPE_MASK      : constant ArrayFormat := 7;
   --  Mask of custom format bits per custom channel. Must be shifted by one of the SHIFT constants. See
   --  ArrayCustomFormat.
   ARRAY_FORMAT_CUSTOM_MASK           : constant ArrayFormat := 7;
   --  Mesh array contains colors.
   ARRAY_FORMAT_COLOR                 : constant ArrayFormat := 8;
   --  Shift of first custom channel.
   ARRAY_FORMAT_CUSTOM_BASE           : constant ArrayFormat := 13;
   --  Amount to shift ArrayCustomFormat for custom channel index 0.
   ARRAY_FORMAT_CUSTOM0_SHIFT         : constant ArrayFormat := 13;
   --  Mesh array contains UVs.
   ARRAY_FORMAT_TEX_UV                : constant ArrayFormat := 16;
   --  Amount to shift ArrayCustomFormat for custom channel index 1.
   ARRAY_FORMAT_CUSTOM1_SHIFT         : constant ArrayFormat := 16;
   --  Amount to shift ArrayCustomFormat for custom channel index 2.
   ARRAY_FORMAT_CUSTOM2_SHIFT         : constant ArrayFormat := 19;
   --  Amount to shift ArrayCustomFormat for custom channel index 3.
   ARRAY_FORMAT_CUSTOM3_SHIFT         : constant ArrayFormat := 22;
   --  Shift of first compress flag. Compress flags should be passed to ArrayMesh.Add_Surface_From_Arrays and
   --  SurfaceTool.Commit.
   ARRAY_COMPRESS_FLAGS_BASE          : constant ArrayFormat := 25;
   --  Mesh array contains second UV.
   ARRAY_FORMAT_TEX_UV2               : constant ArrayFormat := 32;
   --  Mesh array contains custom channel index 0.
   ARRAY_FORMAT_CUSTOM0               : constant ArrayFormat := 64;
   --  Mesh array contains custom channel index 1.
   ARRAY_FORMAT_CUSTOM1               : constant ArrayFormat := 128;
   --  Mesh array contains custom channel index 2.
   ARRAY_FORMAT_CUSTOM2               : constant ArrayFormat := 256;
   --  Mesh array contains custom channel index 3.
   ARRAY_FORMAT_CUSTOM3               : constant ArrayFormat := 512;
   --  Mesh array contains bones.
   ARRAY_FORMAT_BONES                 : constant ArrayFormat := 1024;
   --  Mesh array contains bone weights.
   ARRAY_FORMAT_WEIGHTS               : constant ArrayFormat := 2048;
   --  Mesh array uses indices.
   ARRAY_FORMAT_INDEX                 : constant ArrayFormat := 4096;
   --  Flag used to mark that the array contains 2D vertices.
   ARRAY_FLAG_USE_2D_VERTICES         : constant ArrayFormat := 33554432;
   --  Flag used to mark that the mesh data will use GL_DYNAMIC_DRAW on GLES. Unused on Vulkan.
   ARRAY_FLAG_USE_DYNAMIC_UPDATE      : constant ArrayFormat := 67108864;
   --  Flag used to mark that the mesh contains up to 8 bone influences per vertex. This flag indicates that
   --  ARRAY_BONES and ARRAY_WEIGHTS elements will have double length.
   ARRAY_FLAG_USE_8_BONE_WEIGHTS      : constant ArrayFormat := 134217728;
   --  Flag used to mark that the mesh intentionally contains no vertex array.
   ARRAY_FLAG_USES_EMPTY_VERTEX_ARRAY : constant ArrayFormat := 268435456;
   --  Flag used to mark that a mesh is using compressed attributes (vertices, normals, tangents, UVs). When this
   --  form of compression is enabled, vertex positions will be packed into an RGBA16UNORM attribute and scaled
   --  in the vertex shader. The normal and tangent will be packed into an RG16UNORM representing an axis, and a
   --  16-bit float stored in the A-channel of the vertex. UVs will use 16-bit normalized floats instead of full
   --  32-bit signed floats. When using this compression mode you must use either vertices, normals, and tangents
   --  or only vertices. You cannot use normals without tangents. Importers will automatically enable this
   --  compression if they can.
   ARRAY_FLAG_COMPRESS_ATTRIBUTES     : constant ArrayFormat := 536870912;
   --  Flag used to mark that the surface's vertex, attribute, skin, and index buffers must be created with the
   --  storage-buffer usage bit so they can be bound as storage buffers in compute shaders. This is required to
   --  write into them from a compute pipeline through the RIDs returned by
   --  RenderingServer.Mesh_Surface_Get_Vertex_Buffer_Rd_Rid and the matching methods for the attribute, skin,
   --  and index buffers. Has no effect on the OpenGL backend, which does not expose RenderingDevice RIDs.
   ARRAY_FLAG_USE_STORAGE_BUFFER      : constant ArrayFormat := 1073741824;

   type BlendShapeMode is
      --  Blend shapes are normalized.
     (BLEND_SHAPE_MODE_NORMALIZED,
      --  Blend shapes are relative to base weight.
      BLEND_SHAPE_MODE_RELATIVE);
   for BlendShapeMode use
     (BLEND_SHAPE_MODE_NORMALIZED => 0,
      BLEND_SHAPE_MODE_RELATIVE => 1);
   for BlendShapeMode'Size use 64;

   --  A new Mesh, like Mesh.new () in GDScript.
   function Create return Mesh'Class;

   --  Sets a hint to be used for lightmap resolution.
   procedure Set_Lightmap_Size_Hint (Self : Godot.Mesh.Mesh; Size : Godot.Vector2i);

   --  Sets a hint to be used for lightmap resolution.
   function Get_Lightmap_Size_Hint (Self : Godot.Mesh.Mesh) return Godot.Vector2i;

   --  Returns the smallest AABB enclosing this mesh in local space. Not affected by custom_aabb.
   --  Note: This is only implemented for ArrayMesh and PrimitiveMesh.
   function Get_Aabb (Self : Godot.Mesh.Mesh) return Godot.AABB;

   --  Returns all the vertices that make up the faces of the mesh. Each three vertices represent one triangle.
   function Get_Faces (Self : Godot.Mesh.Mesh) return Godot.PackedVector3Array;

   --  Returns the number of surfaces that the Mesh holds. This is equivalent to
   --  MeshInstance3D.Get_Surface_Override_Material_Count.
   function Get_Surface_Count (Self : Godot.Mesh.Mesh) return Integer;

   --  Returns the arrays for the vertices, normals, UVs, etc. that make up the requested surface (see
   --  ArrayMesh.Add_Surface_From_Arrays).
   function Surface_Get_Arrays (Self : Godot.Mesh.Mesh; Surf_Idx : Integer) return Godot.GArray;

   --  Returns the blend shape arrays for the requested surface.
   --  Godot types: the result is Array[Array].
   function Surface_Get_Blend_Shape_Arrays (Self : Godot.Mesh.Mesh; Surf_Idx : Integer) return Godot.GArray;

   --  Sets a Material for a given surface. Surface will be rendered using this material.
   --  Note: This assigns the material within the Mesh resource, not the Material associated to the
   --  MeshInstance3D's Surface Material Override properties. To set the Material associated to the
   --  MeshInstance3D's Surface Material Override properties, use MeshInstance3D.Set_Surface_Override_Material
   --  instead.
   procedure Surface_Set_Material
     (Self           : Godot.Mesh.Mesh;
      Surf_Idx       : Integer;
      Material_Value : Godot.Material.Material'Class);

   --  Returns a Material in a given surface. Surface is rendered using this material.
   --  Note: This returns the material within the Mesh resource, not the Material associated to the
   --  MeshInstance3D's Surface Material Override properties. To get the Material associated to the
   --  MeshInstance3D's Surface Material Override properties, use MeshInstance3D.Get_Surface_Override_Material
   --  instead.
   function Surface_Get_Material (Self : Godot.Mesh.Mesh; Surf_Idx : Integer) return Godot.Material.Material'Class;

   --  Creates a placeholder version of this resource (PlaceholderMesh).
   function Create_Placeholder (Self : Godot.Mesh.Mesh) return Godot.Resource.Resource'Class;

   --  Calculate an outline mesh at a defined offset (margin) from the original mesh.
   --  Note: This method typically returns the vertices in reverse order (e.g. clockwise to counterclockwise).
   function Create_Outline (Self : Godot.Mesh.Mesh; Margin : Float) return Godot.Mesh.Mesh'Class;

   --  Generate a TriangleMesh from the mesh. Considers only surfaces using one of these primitive types:
   --  PRIMITIVE_TRIANGLES, PRIMITIVE_TRIANGLE_STRIP.
   function Generate_Triangle_Mesh (Self : Godot.Mesh.Mesh) return Godot.TriangleMesh.TriangleMesh'Class;

   --  Calculate a ConcavePolygonShape3D from the mesh.
   function Create_Trimesh_Shape
     (Self : Godot.Mesh.Mesh) return Godot.ConcavePolygonShape3D.ConcavePolygonShape3D'Class;

   --  Calculate a ConvexPolygonShape3D from the mesh.
   --  If Clean is true (default), duplicate and interior vertices are removed automatically. You can set it to
   --  false to make the process faster if not needed.
   --  If Simplify is true, the geometry can be further simplified to reduce the number of vertices. Disabled by
   --  default.
   function Create_Convex_Shape
     (Self     : Godot.Mesh.Mesh;
      Clean    : Boolean := True;
      Simplify : Boolean := False) return Godot.ConvexPolygonShape3D.ConvexPolygonShape3D'Class;

   --  Make Extended, an Ada type derived from Mesh, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Mesh.Mesh with private;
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
      --  Virtual method to override the surface count for a custom class extending Mesh.
      Get_Surface_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Virtual method to override the surface array length for a custom class extending Mesh.
      Surface_Get_Array_Len :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := null;
      --  Virtual method to override the surface array index length for a custom class extending Mesh.
      Surface_Get_Array_Index_Len :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := null;
      --  Virtual method to override the surface arrays for a custom class extending Mesh.
      Surface_Get_Arrays :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GArray := null;
      --  Virtual method to override the blend shape arrays for a custom class extending Mesh.
      Surface_Get_Blend_Shape_Arrays :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GArray := null;
      --  Virtual method to override the surface LODs for a custom class extending Mesh.
      Surface_Get_Lods :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.Dictionary := null;
      --  Virtual method to override the surface format for a custom class extending Mesh.
      Surface_Get_Format :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_32 := null;
      --  Virtual method to override the surface primitive type for a custom class extending Mesh.
      Surface_Get_Primitive_Type :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_32 := null;
      --  Virtual method to override the setting of a Material at the given Index for a custom class extending
      --  Mesh.
      Surface_Set_Material :
        access procedure
          (Self           : in out Extended;
           Index          : Integer;
           Material_Value : Godot.Material.Material'Class) := null;
      --  Virtual method to override the surface material for a custom class extending Mesh.
      Surface_Get_Material :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.Material.Material'Class := null;
      --  Virtual method to override the number of blend shapes for a custom class extending Mesh.
      Get_Blend_Shape_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Virtual method to override the retrieval of blend shape names for a custom class extending Mesh.
      Get_Blend_Shape_Name :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.StringName := null;
      --  Virtual method to override the names of blend shapes for a custom class extending Mesh.
      Set_Blend_Shape_Name :
        access procedure
          (Self  : in out Extended;
           Index : Integer;
           Name  : Godot.StringName) := null;
      --  Virtual method to override the AABB for a custom class extending Mesh.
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
        (Extended, Name, "Mesh", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Mesh;
