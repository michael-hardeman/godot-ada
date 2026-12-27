--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;
limited with Godot.ArrayMesh;
limited with Godot.Material;
limited with Godot.Mesh;

package Godot.SurfaceTool is

   --  Helper tool to create geometry.
   --
   --  The SurfaceTool is used to construct a Mesh by specifying vertex attributes individually. It can be used
   --  to construct a Mesh from a script. All properties except indices need to be added before calling
   --  Add_Vertex. For example, to add vertex colors and UVs:
   --
   --    var st = SurfaceTool.new()
   --    st.begin(Mesh.PRIMITIVE_TRIANGLES)
   --    st.set_color(Color(1, 0, 0))
   --    st.set_uv(Vector2(0, 0))
   --    st.add_vertex(Vector3(0, 0, 0))
   --
   --  The above SurfaceTool now contains one vertex of a triangle which has a UV coordinate and a specified
   --  Color. If another vertex were added without calling Set_Uv or Set_Color, then the last values would be
   --  used.
   --  Vertex attributes must be passed before calling Add_Vertex. Failure to do so will result in an error when
   --  committing the vertex information to a mesh.
   --  Additionally, the attributes used before the first vertex is added determine the format of the mesh. For
   --  example, if you only add UVs to the first vertex, you cannot add color to any of the subsequent vertices.
   --  See also ArrayMesh, ImmediateMesh and MeshDataTool for procedural geometry generation.
   --  Note: Godot uses clockwise winding order (https://learnopengl.com/Advanced-OpenGL/Face-culling) for front
   --  faces of triangle primitive modes.
   type SurfaceTool is new Godot.RefCounted.RefCounted with null record;

   type CustomFormat is
      --  Limits range of data passed to Set_Custom to unsigned normalized 0 to 1 stored in 8 bits per
      --  channel. See Mesh.ARRAY_CUSTOM_RGBA8_UNORM.
     (CUSTOM_RGBA8_UNORM,
      --  Limits range of data passed to Set_Custom to signed normalized -1 to 1 stored in 8 bits per channel.
      --  See Mesh.ARRAY_CUSTOM_RGBA8_SNORM.
      CUSTOM_RGBA8_SNORM,
      --  Stores data passed to Set_Custom as half precision floats, and uses only red and green color
      --  channels. See Mesh.ARRAY_CUSTOM_RG_HALF.
      CUSTOM_RG_HALF,
      --  Stores data passed to Set_Custom as half precision floats and uses all color channels. See
      --  Mesh.ARRAY_CUSTOM_RGBA_HALF.
      CUSTOM_RGBA_HALF,
      --  Stores data passed to Set_Custom as full precision floats, and uses only red color channel. See
      --  Mesh.ARRAY_CUSTOM_R_FLOAT.
      CUSTOM_R_FLOAT,
      --  Stores data passed to Set_Custom as full precision floats, and uses only red and green color
      --  channels. See Mesh.ARRAY_CUSTOM_RG_FLOAT.
      CUSTOM_RG_FLOAT,
      --  Stores data passed to Set_Custom as full precision floats, and uses only red, green and blue color
      --  channels. See Mesh.ARRAY_CUSTOM_RGB_FLOAT.
      CUSTOM_RGB_FLOAT,
      --  Stores data passed to Set_Custom as full precision floats, and uses all color channels. See
      --  Mesh.ARRAY_CUSTOM_RGBA_FLOAT.
      CUSTOM_RGBA_FLOAT,
      --  Used to indicate a disabled custom channel.
      CUSTOM_MAX);
   for CustomFormat use
     (CUSTOM_RGBA8_UNORM => 0,
      CUSTOM_RGBA8_SNORM => 1,
      CUSTOM_RG_HALF => 2,
      CUSTOM_RGBA_HALF => 3,
      CUSTOM_R_FLOAT => 4,
      CUSTOM_RG_FLOAT => 5,
      CUSTOM_RGB_FLOAT => 6,
      CUSTOM_RGBA_FLOAT => 7,
      CUSTOM_MAX => 8);
   for CustomFormat'Size use 64;

   type SkinWeightCount is
      --  Each individual vertex can be influenced by only 4 bone weights.
     (SKIN_4_WEIGHTS,
      --  Each individual vertex can be influenced by up to 8 bone weights.
      SKIN_8_WEIGHTS);
   for SkinWeightCount use
     (SKIN_4_WEIGHTS => 0,
      SKIN_8_WEIGHTS => 1);
   for SkinWeightCount'Size use 64;

   --  A new SurfaceTool, like SurfaceTool.new () in GDScript.
   function Create return SurfaceTool'Class;

   --  Set to SKIN_8_WEIGHTS to indicate that up to 8 bone influences per vertex may be used.
   --  By default, only 4 bone influences are used (SKIN_4_WEIGHTS).
   --  Note: This function takes an enum, not the exact number of weights.
   procedure Set_Skin_Weight_Count (Self : Godot.SurfaceTool.SurfaceTool; Count : Godot.SurfaceTool.SkinWeightCount);

   --  By default, returns SKIN_4_WEIGHTS to indicate only 4 bone influences per vertex are used.
   --  Returns SKIN_8_WEIGHTS if up to 8 influences are used.
   --  Note: This function returns an enum, not the exact number of weights.
   function Get_Skin_Weight_Count (Self : Godot.SurfaceTool.SurfaceTool) return Godot.SurfaceTool.SkinWeightCount;

   --  Sets the color format for this custom Channel_Index. Use CUSTOM_MAX to disable.
   --  Must be invoked after Begin_Value and should be set before Commit or Commit_To_Arrays.
   procedure Set_Custom_Format
     (Self          : Godot.SurfaceTool.SurfaceTool;
      Channel_Index : Integer;
      Format        : Godot.SurfaceTool.CustomFormat);

   --  Returns the format for custom Channel_Index (currently up to 4). Returns CUSTOM_MAX if this custom channel
   --  is unused.
   function Get_Custom_Format
     (Self          : Godot.SurfaceTool.SurfaceTool;
      Channel_Index : Integer) return Godot.SurfaceTool.CustomFormat;

   --  Called before adding any vertices. Takes the primitive type as an argument (e.g.
   --  Mesh.PRIMITIVE_TRIANGLES).
   procedure Begin_Value (Self : Godot.SurfaceTool.SurfaceTool; Primitive : Godot.Mesh.PrimitiveType);

   --  Specifies the position of current vertex. Should be called after specifying other vertex properties (e.g.
   --  Color, UV).
   procedure Add_Vertex (Self : Godot.SurfaceTool.SurfaceTool; Vertex : Godot.Vector3);

   --  Specifies a Color to use for the next vertex. If every vertex needs to have this information set and you
   --  fail to submit it for the first vertex, this information may not be used at all.
   --  Note: The material must have BaseMaterial3D.vertex_color_use_as_albedo enabled for the vertex color to be
   --  visible.
   procedure Set_Color (Self : Godot.SurfaceTool.SurfaceTool; Color_Value : Godot.Color);

   --  Specifies a normal to use for the next vertex. If every vertex needs to have this information set and you
   --  fail to submit it for the first vertex, this information may not be used at all.
   procedure Set_Normal (Self : Godot.SurfaceTool.SurfaceTool; Normal : Godot.Vector3);

   --  Specifies a tangent to use for the next vertex. If every vertex needs to have this information set and you
   --  fail to submit it for the first vertex, this information may not be used at all.
   --  Note: Even though Tangent is a Plane, it does not directly represent the tangent plane. Its Plane.x,
   --  Plane.y, and Plane.z represent the tangent vector and Plane.d should be either -1 or 1. See also
   --  Mesh.ARRAY_TANGENT.
   procedure Set_Tangent (Self : Godot.SurfaceTool.SurfaceTool; Tangent : Godot.Plane);

   --  Specifies a set of UV coordinates to use for the next vertex. If every vertex needs to have this
   --  information set and you fail to submit it for the first vertex, this information may not be used at all.
   procedure Set_Uv (Self : Godot.SurfaceTool.SurfaceTool; Uv : Godot.Vector2);

   --  Specifies an optional second set of UV coordinates to use for the next vertex. If every vertex needs to
   --  have this information set and you fail to submit it for the first vertex, this information may not be used
   --  at all.
   procedure Set_Uv_2 (Self : Godot.SurfaceTool.SurfaceTool; Uv_2 : Godot.Vector2);

   --  Specifies an array of bones to use for the next vertex. Bones must contain 4 integers.
   procedure Set_Bones (Self : Godot.SurfaceTool.SurfaceTool; Bones : Godot.PackedInt32Array);

   --  Specifies weight values to use for the next vertex. Weights must contain 4 values. If every vertex needs
   --  to have this information set and you fail to submit it for the first vertex, this information may not be
   --  used at all.
   procedure Set_Weights (Self : Godot.SurfaceTool.SurfaceTool; Weights : Godot.PackedFloat32Array);

   --  Sets the custom value on this vertex for Channel_Index.
   --  Set_Custom_Format must be called first for this Channel_Index. Formats which are not RGBA will ignore
   --  other color channels.
   procedure Set_Custom
     (Self          : Godot.SurfaceTool.SurfaceTool;
      Channel_Index : Integer;
      Custom_Color  : Godot.Color);

   --  Specifies the smooth group to use for the next vertex. If this is never called, all vertices will have the
   --  default smooth group of 0 and will be smoothed with adjacent vertices of the same group. To produce a mesh
   --  with flat normals, set the smooth group to -1.
   --  Note: This function actually takes a uint32_t, so C# users should use uint32.MaxValue instead of -1 to
   --  produce a mesh with flat normals.
   procedure Set_Smooth_Group (Self : Godot.SurfaceTool.SurfaceTool; Index : Interfaces.Unsigned_32);

   --  Inserts a triangle fan made of array data into Mesh being constructed.
   --  Requires the primitive type be set to Mesh.PRIMITIVE_TRIANGLES.
   --  Godot types: Tangents is Array[Plane].
   procedure Add_Triangle_Fan
     (Self     : Godot.SurfaceTool.SurfaceTool;
      Vertices : Godot.PackedVector3Array;
      Uvs      : Godot.PackedVector2Array := Godot.Empty;
      Colors   : Godot.PackedColorArray := Godot.Empty;
      Uv_2s    : Godot.PackedVector2Array := Godot.Empty;
      Normals  : Godot.PackedVector3Array := Godot.Empty;
      Tangents : Godot.GArray := Godot.Empty);

   --  Adds a vertex to index array if you are using indexed vertices. Does not need to be called before adding
   --  vertices.
   procedure Add_Index (Self : Godot.SurfaceTool.SurfaceTool; Index : Integer);

   --  Shrinks the vertex array by creating an index array. This can improve performance by avoiding vertex
   --  reuse.
   procedure Index (Self : Godot.SurfaceTool.SurfaceTool);

   --  Removes the index array by expanding the vertex array.
   procedure Deindex (Self : Godot.SurfaceTool.SurfaceTool);

   --  Generates normals from vertices so you do not have to do it manually. If Flip is true, the resulting
   --  normals will be inverted. Generate_Normals should be called after generating geometry and before
   --  committing the mesh using Commit or Commit_To_Arrays. For correct display of normal-mapped surfaces, you
   --  will also have to generate tangents using Generate_Tangents.
   --  Note: Generate_Normals only works if the primitive type is set to Mesh.PRIMITIVE_TRIANGLES.
   --  Note: Generate_Normals takes smooth groups into account. To generate smooth normals, set the smooth group
   --  to a value greater than or equal to 0 using Set_Smooth_Group or leave the smooth group at the default of
   --  0. To generate flat normals, set the smooth group to -1 using Set_Smooth_Group prior to adding vertices.
   procedure Generate_Normals (Self : Godot.SurfaceTool.SurfaceTool; Flip : Boolean := False);

   --  Generates a tangent vector for each vertex. Requires that each vertex already has UVs and normals set (see
   --  Generate_Normals).
   procedure Generate_Tangents (Self : Godot.SurfaceTool.SurfaceTool);

   --  Optimizes triangle sorting for performance. Requires that Get_Primitive_Type is Mesh.PRIMITIVE_TRIANGLES.
   procedure Optimize_Indices_For_Cache (Self : Godot.SurfaceTool.SurfaceTool);

   --  Returns the axis-aligned bounding box of the vertex positions.
   function Get_Aabb (Self : Godot.SurfaceTool.SurfaceTool) return Godot.AABB;

   --  Generates an LOD for a given Nd_Threshold in linear units (square root of quadric error metric), using at
   --  most Target_Index_Count indices.
   function Generate_Lod
     (Self               : Godot.SurfaceTool.SurfaceTool;
      Nd_Threshold       : Float;
      Target_Index_Count : Integer := 3) return Godot.PackedInt32Array;

   --  Sets Material to be used by the Mesh you are constructing.
   procedure Set_Material (Self : Godot.SurfaceTool.SurfaceTool; Material_Value : Godot.Material.Material'Class);

   --  Returns the type of mesh geometry, such as Mesh.PRIMITIVE_TRIANGLES.
   function Get_Primitive_Type (Self : Godot.SurfaceTool.SurfaceTool) return Godot.Mesh.PrimitiveType;

   --  Clear all information passed into the surface tool so far.
   procedure Clear (Self : Godot.SurfaceTool.SurfaceTool);

   --  Creates a vertex array from an existing Mesh.
   procedure Create_From
     (Self     : Godot.SurfaceTool.SurfaceTool;
      Existing : Godot.Mesh.Mesh'Class;
      Surface  : Integer);

   --  Creates this SurfaceTool from existing vertex arrays such as returned by Commit_To_Arrays,
   --  Mesh.Surface_Get_Arrays, Mesh.Surface_Get_Blend_Shape_Arrays, ImporterMesh.Get_Surface_Arrays, and
   --  ImporterMesh.Get_Surface_Blend_Shape_Arrays. Primitive_Type controls the type of mesh data, defaulting to
   --  Mesh.PRIMITIVE_TRIANGLES.
   procedure Create_From_Arrays
     (Self           : Godot.SurfaceTool.SurfaceTool;
      Arrays         : Godot.GArray;
      Primitive_Type : Godot.Mesh.PrimitiveType);

   --  Create_From_Arrays with Primitive_Type at its default.
   procedure Create_From_Arrays (Self : Godot.SurfaceTool.SurfaceTool; Arrays : Godot.GArray);

   --  Creates a vertex array from the specified blend shape of an existing Mesh. This can be used to extract a
   --  specific pose from a blend shape.
   procedure Create_From_Blend_Shape
     (Self        : Godot.SurfaceTool.SurfaceTool;
      Existing    : Godot.Mesh.Mesh'Class;
      Surface     : Integer;
      Blend_Shape : Godot.GString);

   --  Append vertices from a given Mesh surface onto the current vertex array with specified Transform3D.
   procedure Append_From
     (Self      : Godot.SurfaceTool.SurfaceTool;
      Existing  : Godot.Mesh.Mesh'Class;
      Surface   : Integer;
      Transform : Godot.Transform3D);

   --  Returns a constructed ArrayMesh from current information passed in. If an existing ArrayMesh is passed in
   --  as an argument, will add an extra surface to the existing ArrayMesh.
   --  The Flags argument can be the bitwise OR of Mesh.ARRAY_FLAG_USE_DYNAMIC_UPDATE,
   --  Mesh.ARRAY_FLAG_USE_8_BONE_WEIGHTS, or Mesh.ARRAY_FLAG_USES_EMPTY_VERTEX_ARRAY.
   function Commit
     (Self     : Godot.SurfaceTool.SurfaceTool;
      Existing : Godot.ArrayMesh.ArrayMesh'Class;
      Flags    : Interfaces.Unsigned_64 := 0) return Godot.ArrayMesh.ArrayMesh'Class;

   --  Commit with Existing at its default.
   function Commit
     (Self  : Godot.SurfaceTool.SurfaceTool;
      Flags : Interfaces.Unsigned_64 := 0) return Godot.ArrayMesh.ArrayMesh'Class;

   --  Commits the data to the same format used by ArrayMesh.Add_Surface_From_Arrays, ImporterMesh.Add_Surface,
   --  and Create_From_Arrays. This way you can further process the mesh data using the ArrayMesh or ImporterMesh
   --  APIs.
   function Commit_To_Arrays (Self : Godot.SurfaceTool.SurfaceTool) return Godot.GArray;

   --  Make Extended, an Ada type derived from SurfaceTool, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SurfaceTool.SurfaceTool with private;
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
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "SurfaceTool", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.SurfaceTool;
