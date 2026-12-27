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

package Godot.MeshDataTool is

   --  Helper tool to access and edit Mesh data.
   --
   --  MeshDataTool provides access to individual vertices in a Mesh. It allows users to read and edit vertex
   --  data of meshes. It also creates an array of faces and edges.
   --  To use MeshDataTool, load a mesh with Create_From_Surface. When you are finished editing the data commit
   --  the data to a mesh with Commit_To_Surface.
   --  Below is an example of how MeshDataTool may be used.
   --
   --    var mesh = ArrayMesh.new()
   --    mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, BoxMesh.new().get_mesh_arrays())
   --    var mdt = MeshDataTool.new()
   --    mdt.create_from_surface(mesh, 0)
   --    for i in range(mdt.get_vertex_count()):
   --        var vertex = mdt.get_vertex(i)
   --        # In this example we extend the mesh by one unit, which results in separated faces as it is flat shaded.
   --        vertex += mdt.get_vertex_normal(i)
   --        # Save your change.
   --        mdt.set_vertex(i, vertex)
   --    mesh.clear_surfaces()
   --    mdt.commit_to_surface(mesh)
   --    var mi = MeshInstance.new()
   --    mi.mesh = mesh
   --    add_child(mi)
   --
   --  See also ArrayMesh, ImmediateMesh and SurfaceTool for procedural geometry generation.
   --  Note: Godot uses clockwise winding order (https://learnopengl.com/Advanced-OpenGL/Face-culling) for front
   --  faces of triangle primitive modes.
   type MeshDataTool is new Godot.RefCounted.RefCounted with null record;

   --  A new MeshDataTool, like MeshDataTool.new () in GDScript.
   function Create return MeshDataTool'Class;

   --  Clears all data currently in MeshDataTool.
   procedure Clear (Self : Godot.MeshDataTool.MeshDataTool);

   --  Uses specified surface of given Mesh to populate data for MeshDataTool.
   --  Requires Mesh with primitive type Mesh.PRIMITIVE_TRIANGLES.
   function Create_From_Surface
     (Self    : Godot.MeshDataTool.MeshDataTool;
      Mesh    : Godot.ArrayMesh.ArrayMesh'Class;
      Surface : Integer) return Godot.Global_Scope.Error;

   --  Create_From_Surface, raising Godot_Error unless the result is OK.
   procedure Create_From_Surface
     (Self    : Godot.MeshDataTool.MeshDataTool;
      Mesh    : Godot.ArrayMesh.ArrayMesh'Class;
      Surface : Integer);

   --  Adds a new surface to specified Mesh with edited data.
   function Commit_To_Surface
     (Self              : Godot.MeshDataTool.MeshDataTool;
      Mesh              : Godot.ArrayMesh.ArrayMesh'Class;
      Compression_Flags : Interfaces.Unsigned_64 := 0) return Godot.Global_Scope.Error;

   --  Commit_To_Surface, raising Godot_Error unless the result is OK.
   procedure Commit_To_Surface
     (Self              : Godot.MeshDataTool.MeshDataTool;
      Mesh              : Godot.ArrayMesh.ArrayMesh'Class;
      Compression_Flags : Interfaces.Unsigned_64 := 0);

   --  Returns the Mesh's format as a combination of the Mesh.ArrayFormat flags. For example, a mesh containing
   --  both vertices and normals would return a format of 3 because Mesh.ARRAY_FORMAT_VERTEX is 1 and
   --  Mesh.ARRAY_FORMAT_NORMAL is 2.
   function Get_Format (Self : Godot.MeshDataTool.MeshDataTool) return Interfaces.Unsigned_64;

   --  Returns the total number of vertices in Mesh.
   function Get_Vertex_Count (Self : Godot.MeshDataTool.MeshDataTool) return Integer;

   --  Returns the number of edges in this Mesh.
   function Get_Edge_Count (Self : Godot.MeshDataTool.MeshDataTool) return Integer;

   --  Returns the number of faces in this Mesh.
   function Get_Face_Count (Self : Godot.MeshDataTool.MeshDataTool) return Integer;

   --  Sets the position of the given vertex.
   procedure Set_Vertex
     (Self   : Godot.MeshDataTool.MeshDataTool;
      Idx    : Integer;
      Vertex : Godot.Vector3);

   --  Returns the position of the given vertex.
   function Get_Vertex (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Vector3;

   --  Sets the normal of the given vertex.
   procedure Set_Vertex_Normal
     (Self   : Godot.MeshDataTool.MeshDataTool;
      Idx    : Integer;
      Normal : Godot.Vector3);

   --  Returns the normal of the given vertex.
   function Get_Vertex_Normal (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Vector3;

   --  Sets the tangent of the given vertex.
   --  Note: Even though Tangent is a Plane, it does not directly represent the tangent plane. Its Plane.x,
   --  Plane.y, and Plane.z represent the tangent vector and Plane.d should be either -1 or 1. See also
   --  Mesh.ARRAY_TANGENT.
   procedure Set_Vertex_Tangent
     (Self    : Godot.MeshDataTool.MeshDataTool;
      Idx     : Integer;
      Tangent : Godot.Plane);

   --  Returns the tangent of the given vertex.
   function Get_Vertex_Tangent (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Plane;

   --  Sets the UV of the given vertex.
   procedure Set_Vertex_Uv
     (Self : Godot.MeshDataTool.MeshDataTool;
      Idx  : Integer;
      Uv   : Godot.Vector2);

   --  Returns the UV of the given vertex.
   function Get_Vertex_Uv (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Vector2;

   --  Sets the UV2 of the given vertex.
   procedure Set_Vertex_Uv_2
     (Self : Godot.MeshDataTool.MeshDataTool;
      Idx  : Integer;
      Uv_2 : Godot.Vector2);

   --  Returns the UV2 of the given vertex.
   function Get_Vertex_Uv_2 (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Vector2;

   --  Sets the color of the given vertex.
   procedure Set_Vertex_Color
     (Self        : Godot.MeshDataTool.MeshDataTool;
      Idx         : Integer;
      Color_Value : Godot.Color);

   --  Returns the color of the given vertex.
   function Get_Vertex_Color (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Color;

   --  Sets the bones of the given vertex.
   procedure Set_Vertex_Bones
     (Self  : Godot.MeshDataTool.MeshDataTool;
      Idx   : Integer;
      Bones : Godot.PackedInt32Array);

   --  Returns the bones of the given vertex.
   function Get_Vertex_Bones (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.PackedInt32Array;

   --  Sets the bone weights of the given vertex.
   procedure Set_Vertex_Weights
     (Self    : Godot.MeshDataTool.MeshDataTool;
      Idx     : Integer;
      Weights : Godot.PackedFloat32Array);

   --  Returns bone weights of the given vertex.
   function Get_Vertex_Weights
     (Self : Godot.MeshDataTool.MeshDataTool;
      Idx  : Integer) return Godot.PackedFloat32Array;

   --  Sets the metadata associated with the given vertex.
   procedure Set_Vertex_Meta
     (Self : Godot.MeshDataTool.MeshDataTool;
      Idx  : Integer;
      Meta : Godot.Variant);

   --  Returns the metadata associated with the given vertex.
   function Get_Vertex_Meta (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Variant;

   --  Returns an array of edges that share the given vertex.
   function Get_Vertex_Edges (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.PackedInt32Array;

   --  Returns an array of faces that share the given vertex.
   function Get_Vertex_Faces (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.PackedInt32Array;

   --  Returns the index of the specified Vertex connected to the edge at index Idx.
   --  Vertex can only be 0 or 1, as edges are composed of two vertices.
   function Get_Edge_Vertex
     (Self   : Godot.MeshDataTool.MeshDataTool;
      Idx    : Integer;
      Vertex : Integer) return Integer;

   --  Returns array of faces that touch given edge.
   function Get_Edge_Faces (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.PackedInt32Array;

   --  Sets the metadata of the given edge.
   procedure Set_Edge_Meta
     (Self : Godot.MeshDataTool.MeshDataTool;
      Idx  : Integer;
      Meta : Godot.Variant);

   --  Returns meta information assigned to given edge.
   function Get_Edge_Meta (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Variant;

   --  Returns the specified vertex index of the given face.
   --  Vertex must be either 0, 1, or 2 because faces contain three vertices.
   --
   --    var index = mesh_data_tool.get_face_vertex(0, 1) # Gets the index of the second vertex of the first face.
   --    var position = mesh_data_tool.get_vertex(index)
   --    var normal = mesh_data_tool.get_vertex_normal(index)
   function Get_Face_Vertex
     (Self   : Godot.MeshDataTool.MeshDataTool;
      Idx    : Integer;
      Vertex : Integer) return Integer;

   --  Returns the edge associated with the face at index Idx.
   --  Edge argument must be either 0, 1, or 2 because a face only has three edges.
   function Get_Face_Edge
     (Self : Godot.MeshDataTool.MeshDataTool;
      Idx  : Integer;
      Edge : Integer) return Integer;

   --  Sets the metadata of the given face.
   procedure Set_Face_Meta
     (Self : Godot.MeshDataTool.MeshDataTool;
      Idx  : Integer;
      Meta : Godot.Variant);

   --  Returns the metadata associated with the given face.
   function Get_Face_Meta (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Variant;

   --  Calculates and returns the face normal of the given face.
   function Get_Face_Normal (Self : Godot.MeshDataTool.MeshDataTool; Idx : Integer) return Godot.Vector3;

   --  Sets the material to be used by newly-constructed Mesh.
   procedure Set_Material (Self : Godot.MeshDataTool.MeshDataTool; Material_Value : Godot.Material.Material'Class);

   --  Returns the material assigned to the Mesh.
   function Get_Material (Self : Godot.MeshDataTool.MeshDataTool) return Godot.Material.Material'Class;

   --  Make Extended, an Ada type derived from MeshDataTool, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MeshDataTool.MeshDataTool with private;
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
        (Extended, Name, "MeshDataTool", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.MeshDataTool;
