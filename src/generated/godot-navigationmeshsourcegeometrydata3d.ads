--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
limited with Godot.Mesh;

package Godot.NavigationMeshSourceGeometryData3D is

   --  Container for parsed source geometry data used in navigation mesh baking.
   --
   --  Container for parsed source geometry data used in navigation mesh baking.
   type NavigationMeshSourceGeometryData3D is new Godot.Resource.Resource with null record;

   --  A new NavigationMeshSourceGeometryData3D, like NavigationMeshSourceGeometryData3D.new () in GDScript.
   function Create return NavigationMeshSourceGeometryData3D'Class;

   --  Sets the parsed source geometry data vertices. The vertices need to be matched with appropriated indices.
   --  Warning: Inappropriate data can crash the baking process of the involved third-party libraries.
   procedure Set_Vertices
     (Self     : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Vertices : Godot.PackedFloat32Array);

   --  Returns the parsed source geometry data vertices array.
   function Get_Vertices
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D)
     return Godot.PackedFloat32Array;

   --  Sets the parsed source geometry data indices. The indices need to be matched with appropriated vertices.
   --  Warning: Inappropriate data can crash the baking process of the involved third-party libraries.
   procedure Set_Indices
     (Self    : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Indices : Godot.PackedInt32Array);

   --  Returns the parsed source geometry data indices array.
   function Get_Indices
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D)
     return Godot.PackedInt32Array;

   --  Appends arrays of Vertices and Indices at the end of the existing arrays. Adds the existing index as an
   --  offset to the appended indices.
   procedure Append_Arrays
     (Self     : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Vertices : Godot.PackedFloat32Array;
      Indices  : Godot.PackedInt32Array);

   --  Clears the internal data.
   procedure Clear (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D);

   --  Returns true when parsed source geometry data exists.
   function Has_Data
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D) return Boolean;

   --  Adds the geometry data of a Mesh resource to the navigation mesh baking data. The mesh must have valid
   --  triangulated mesh data to be considered. Since NavigationMesh resources have no transform, all vertex
   --  positions need to be offset by the node's transform using Xform.
   procedure Add_Mesh
     (Self       : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Mesh_Value : Godot.Mesh.Mesh'Class;
      Xform      : Godot.Transform3D);

   --  Adds an Array the size of Mesh.ARRAY_MAX and with vertices at index Mesh.ARRAY_VERTEX and indices at index
   --  Mesh.ARRAY_INDEX to the navigation mesh baking data. The array must have valid triangulated mesh data to
   --  be considered. Since NavigationMesh resources have no transform, all vertex positions need to be offset by
   --  the node's transform using Xform.
   procedure Add_Mesh_Array
     (Self       : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Mesh_Array : Godot.GArray;
      Xform      : Godot.Transform3D);

   --  Adds an array of vertex positions to the geometry data for navigation mesh baking to form triangulated
   --  faces. For each face the array must have three vertex positions in clockwise winding order. Since
   --  NavigationMesh resources have no transform, all vertex positions need to be offset by the node's transform
   --  using Xform.
   procedure Add_Faces
     (Self  : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Faces : Godot.PackedVector3Array;
      Xform : Godot.Transform3D);

   --  Adds the geometry data of another NavigationMeshSourceGeometryData3D to the navigation mesh baking data.
   procedure Merge
     (Self           : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Other_Geometry : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class);

   --  Adds a projected obstruction shape to the source geometry. The Vertices are considered projected on an
   --  xz-axes plane, placed at the global y-axis Elevation and extruded by Height. If Carve is true the carved
   --  shape will not be affected by additional offsets (e.g. agent radius) of the navigation mesh baking
   --  process.
   procedure Add_Projected_Obstruction
     (Self      : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Vertices  : Godot.PackedVector3Array;
      Elevation : Float;
      Height    : Float;
      Carve     : Boolean);

   --  Clears all projected obstructions.
   procedure Clear_Projected_Obstructions
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D);

   --  Sets the projected obstructions with an Array of Dictionaries with the following key value pairs:
   --
   --    "vertices" : PackedFloat32Array
   --    "elevation" : float
   --    "height" : float
   --    "carve" : bool
   procedure Set_Projected_Obstructions
     (Self                   : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Projected_Obstructions : Godot.GArray);

   --  Returns the projected obstructions as an Array of dictionaries. Each Dictionary contains the following
   --  entries:
   --  - vertices - A PackedFloat32Array that defines the outline points of the projected shape.
   --  - elevation - A float that defines the projected shape placement on the y-axis.
   --  - height - A float that defines how much the projected shape is extruded along the y-axis.
   --  - carve - A bool that defines how the obstacle affects the navigation mesh baking. If true the projected
   --  shape will not be affected by addition offsets, e.g. agent radius.
   function Get_Projected_Obstructions
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D) return Godot.GArray;

   --  Returns an axis-aligned bounding box that covers all the stored geometry data. The bounds are calculated
   --  when calling this function with the result cached until further geometry changes are made.
   function Get_Bounds
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D) return Godot.AABB;

   --  Make Extended, an Ada type derived from NavigationMeshSourceGeometryData3D, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level
   --  (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D with private;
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
        (Extended, Name, "NavigationMeshSourceGeometryData3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual,
          Icon, Image,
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

end Godot.NavigationMeshSourceGeometryData3D;
