--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.PrimitiveMesh;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.Curve;
limited with Godot.Material;

package Godot.TubeTrailMesh is

   --  Represents a straight tube-shaped PrimitiveMesh with variable width.
   --
   --  TubeTrailMesh represents a straight tube-shaped mesh with variable width. The tube is composed of a number
   --  of cylindrical sections, each with the same section_length and number of section_rings. A curve is sampled
   --  along the total length of the tube, meaning that the curve determines the radius of the tube along its
   --  length.
   --  This primitive mesh is usually used for particle trails.
   type TubeTrailMesh is new Godot.PrimitiveMesh.PrimitiveMesh with null record;

   --  A new TubeTrailMesh, like TubeTrailMesh.new () in GDScript.
   function Create return TubeTrailMesh'Class;

   --  The baseline radius of the tube. The radius of a particular section ring is obtained by multiplying this
   --  radius by the value of the curve at the given distance.
   procedure Set_Radius (Self : Godot.TubeTrailMesh.TubeTrailMesh; Radius : Float);

   --  The baseline radius of the tube. The radius of a particular section ring is obtained by multiplying this
   --  radius by the value of the curve at the given distance.
   function Get_Radius (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Float;

   --  The number of sides on the tube. For example, a value of 5 means the tube will be pentagonal. Higher
   --  values result in a more detailed tube at the cost of performance.
   procedure Set_Radial_Steps (Self : Godot.TubeTrailMesh.TubeTrailMesh; Radial_Steps : Integer);

   --  The number of sides on the tube. For example, a value of 5 means the tube will be pentagonal. Higher
   --  values result in a more detailed tube at the cost of performance.
   function Get_Radial_Steps (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Integer;

   --  The total number of sections on the tube.
   procedure Set_Sections (Self : Godot.TubeTrailMesh.TubeTrailMesh; Sections : Integer);

   --  The total number of sections on the tube.
   function Get_Sections (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Integer;

   --  The length of a section of the tube.
   procedure Set_Section_Length (Self : Godot.TubeTrailMesh.TubeTrailMesh; Section_Length : Float);

   --  The length of a section of the tube.
   function Get_Section_Length (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Float;

   --  The number of rings in a section. The curve is sampled on each ring to determine its radius. Higher values
   --  result in a more detailed tube at the cost of performance.
   procedure Set_Section_Rings (Self : Godot.TubeTrailMesh.TubeTrailMesh; Section_Rings : Integer);

   --  The number of rings in a section. The curve is sampled on each ring to determine its radius. Higher values
   --  result in a more detailed tube at the cost of performance.
   function Get_Section_Rings (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Integer;

   --  If true, generates a cap at the top of the tube. This can be set to false to speed up generation and
   --  rendering when the cap is never seen by the camera.
   procedure Set_Cap_Top (Self : Godot.TubeTrailMesh.TubeTrailMesh; Cap_Top : Boolean);

   --  If true, generates a cap at the top of the tube. This can be set to false to speed up generation and
   --  rendering when the cap is never seen by the camera.
   function Is_Cap_Top (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Boolean;

   --  If true, generates a cap at the bottom of the tube. This can be set to false to speed up generation and
   --  rendering when the cap is never seen by the camera.
   procedure Set_Cap_Bottom (Self : Godot.TubeTrailMesh.TubeTrailMesh; Cap_Bottom : Boolean);

   --  If true, generates a cap at the bottom of the tube. This can be set to false to speed up generation and
   --  rendering when the cap is never seen by the camera.
   function Is_Cap_Bottom (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Boolean;

   --  Determines the radius of the tube along its length. The radius of a particular section ring is obtained by
   --  multiplying the baseline radius by the value of this curve at the given distance. For values smaller than
   --  0, the faces will be inverted. Should be a unit Curve.
   procedure Set_Curve (Self : Godot.TubeTrailMesh.TubeTrailMesh; Curve_Value : Godot.Curve.Curve'Class);

   --  Determines the radius of the tube along its length. The radius of a particular section ring is obtained by
   --  multiplying the baseline radius by the value of this curve at the given distance. For values smaller than
   --  0, the faces will be inverted. Should be a unit Curve.
   function Get_Curve (Self : Godot.TubeTrailMesh.TubeTrailMesh) return Godot.Curve.Curve'Class;

   --  Make Extended, an Ada type derived from TubeTrailMesh, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TubeTrailMesh.TubeTrailMesh with private;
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
      --  Override this method to customize how this primitive mesh should be generated. Should return an
      --  Array where each element is another Array of values required for the mesh (see the Mesh.ArrayType
      --  constants). (Godot's _create_mesh_array; in full: Godot.PrimitiveMesh.Extension)
      Create_Mesh_Array :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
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
        (Extended, Name, "TubeTrailMesh", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.TubeTrailMesh;
