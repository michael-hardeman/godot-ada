--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;

package Godot.Curve3D is

   --  Describes a Bezier curve in 3D space.
   --
   --  This class describes a Bezier curve in 3D space. It is mainly used to give a shape to a Path3D, but can be
   --  manually sampled for other purposes.
   --  It keeps a cache of precalculated points along the curve, to speed up further calculations.
   type Curve3D is new Godot.Resource.Resource with null record;

   --  A new Curve3D, like Curve3D.new () in GDScript.
   function Create return Curve3D'Class;

   --  The number of points describing the curve.
   function Get_Point_Count (Self : Godot.Curve3D.Curve3D) return Integer;

   --  The number of points describing the curve.
   procedure Set_Point_Count (Self : Godot.Curve3D.Curve3D; Count : Integer);

   --  Adds a point with the specified Position relative to the curve's own position, with control points
   --  In_Value and Out_Value. Appends the new point at the end of the point list.
   --  If Index is given, the new point is inserted before the existing point identified by index Index. Every
   --  existing point starting from Index is shifted further down the list of points. The index must be greater
   --  than or equal to 0 and must not exceed the number of existing points in the line. See point_count.
   procedure Add_Point
     (Self      : Godot.Curve3D.Curve3D;
      Position  : Godot.Vector3;
      In_Value  : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0);
      Out_Value : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0);
      Index     : Integer := -1);

   --  Sets the position for the vertex Idx. If the index is out of bounds, the function sends an error to the
   --  console.
   procedure Set_Point_Position
     (Self     : Godot.Curve3D.Curve3D;
      Idx      : Integer;
      Position : Godot.Vector3);

   --  Returns the position of the vertex Idx. If the index is out of bounds, the function sends an error to the
   --  console, and returns (0, 0, 0).
   function Get_Point_Position (Self : Godot.Curve3D.Curve3D; Idx : Integer) return Godot.Vector3;

   --  Sets the tilt angle in radians for the point Idx. If the index is out of bounds, the function sends an
   --  error to the console.
   --  The tilt controls the rotation along the look-at axis an object traveling the path would have. In the case
   --  of a curve controlling a PathFollow3D, this tilt is an offset over the natural tilt the PathFollow3D
   --  calculates.
   procedure Set_Point_Tilt
     (Self : Godot.Curve3D.Curve3D;
      Idx  : Integer;
      Tilt : Float);

   --  Returns the tilt angle in radians for the point Idx. If the index is out of bounds, the function sends an
   --  error to the console, and returns 0.
   function Get_Point_Tilt (Self : Godot.Curve3D.Curve3D; Idx : Integer) return Float;

   --  Sets the position of the control point leading to the vertex Idx. If the index is out of bounds, the
   --  function sends an error to the console. The position is relative to the vertex.
   procedure Set_Point_In
     (Self     : Godot.Curve3D.Curve3D;
      Idx      : Integer;
      Position : Godot.Vector3);

   --  Returns the position of the control point leading to the vertex Idx. The returned position is relative to
   --  the vertex Idx. If the index is out of bounds, the function sends an error to the console, and returns (0,
   --  0, 0).
   function Get_Point_In (Self : Godot.Curve3D.Curve3D; Idx : Integer) return Godot.Vector3;

   --  Sets the position of the control point leading out of the vertex Idx. If the index is out of bounds, the
   --  function sends an error to the console. The position is relative to the vertex.
   procedure Set_Point_Out
     (Self     : Godot.Curve3D.Curve3D;
      Idx      : Integer;
      Position : Godot.Vector3);

   --  Returns the position of the control point leading out of the vertex Idx. The returned position is relative
   --  to the vertex Idx. If the index is out of bounds, the function sends an error to the console, and returns
   --  (0, 0, 0).
   function Get_Point_Out (Self : Godot.Curve3D.Curve3D; Idx : Integer) return Godot.Vector3;

   --  Deletes the point Idx from the curve. Sends an error to the console if Idx is out of bounds.
   procedure Remove_Point (Self : Godot.Curve3D.Curve3D; Idx : Integer);

   --  Removes all points from the curve.
   procedure Clear_Points (Self : Godot.Curve3D.Curve3D);

   --  Returns the position between the vertex Idx and the vertex idx + 1, where T controls if the point is the
   --  first vertex (t = 0.0), the last vertex (t = 1.0), or in between. Values of T outside the range (0.0 >= t
   --  <=1) give strange, but predictable results.
   --  If Idx is out of bounds it is truncated to the first or last vertex, and T is ignored. If the curve has no
   --  points, the function sends an error to the console, and returns (0, 0, 0).
   function Sample
     (Self : Godot.Curve3D.Curve3D;
      Idx  : Integer;
      T    : Float) return Godot.Vector3;

   --  Returns the position at the vertex Fofs. It calls Sample using the integer part of Fofs as idx, and its
   --  fractional part as t.
   function Samplef (Self : Godot.Curve3D.Curve3D; Fofs : Float) return Godot.Vector3;

   --  If true, and the curve has more than 2 control points, the last point and the first one will be connected
   --  in a loop.
   procedure Set_Closed (Self : Godot.Curve3D.Curve3D; Closed : Boolean);

   --  If true, and the curve has more than 2 control points, the last point and the first one will be connected
   --  in a loop.
   function Is_Closed (Self : Godot.Curve3D.Curve3D) return Boolean;

   --  The distance in meters between two adjacent cached points. Changing it forces the cache to be recomputed
   --  the next time the Get_Baked_Points or Get_Baked_Length function is called. The smaller the distance, the
   --  more points in the cache and the more memory it will consume, so use with care.
   procedure Set_Bake_Interval (Self : Godot.Curve3D.Curve3D; Distance : Float);

   --  The distance in meters between two adjacent cached points. Changing it forces the cache to be recomputed
   --  the next time the Get_Baked_Points or Get_Baked_Length function is called. The smaller the distance, the
   --  more points in the cache and the more memory it will consume, so use with care.
   function Get_Bake_Interval (Self : Godot.Curve3D.Curve3D) return Float;

   --  If true, the curve will bake up vectors used for orientation. This is used when PathFollow3D.rotation_mode
   --  is set to PathFollow3D.ROTATION_ORIENTED. Changing it forces the cache to be recomputed.
   procedure Set_Up_Vector_Enabled (Self : Godot.Curve3D.Curve3D; Enable : Boolean);

   --  If true, the curve will bake up vectors used for orientation. This is used when PathFollow3D.rotation_mode
   --  is set to PathFollow3D.ROTATION_ORIENTED. Changing it forces the cache to be recomputed.
   function Is_Up_Vector_Enabled (Self : Godot.Curve3D.Curve3D) return Boolean;

   --  Returns the total length of the curve, based on the cached points. Given enough density (see
   --  bake_interval), it should be approximate enough.
   function Get_Baked_Length (Self : Godot.Curve3D.Curve3D) return Float;

   --  Returns a point within the curve at position Offset, where Offset is measured as a distance in 3D units
   --  along the curve. To do that, it finds the two cached points where the Offset lies between, then
   --  interpolates the values. This interpolation is cubic if Cubic is set to true, or linear if set to false.
   --  Cubic interpolation tends to follow the curves better, but linear is faster (and often, precise enough).
   function Sample_Baked
     (Self   : Godot.Curve3D.Curve3D;
      Offset : Float := 0.0;
      Cubic  : Boolean := False) return Godot.Vector3;

   --  Returns a Transform3D with origin as point position, basis.x as sideway vector, basis.y as up vector,
   --  basis.z as forward vector. When the curve length is 0, there is no reasonable way to calculate the
   --  rotation, all vectors aligned with global space axes. See also Sample_Baked.
   function Sample_Baked_With_Rotation
     (Self       : Godot.Curve3D.Curve3D;
      Offset     : Float := 0.0;
      Cubic      : Boolean := False;
      Apply_Tilt : Boolean := False) return Godot.Transform3D;

   --  Returns an up vector within the curve at position Offset, where Offset is measured as a distance in 3D
   --  units along the curve. To do that, it finds the two cached up vectors where the Offset lies between, then
   --  interpolates the values. If Apply_Tilt is true, an interpolated tilt is applied to the interpolated up
   --  vector.
   --  If the curve has no up vectors, the function sends an error to the console, and returns (0, 1, 0).
   function Sample_Baked_Up_Vector
     (Self       : Godot.Curve3D.Curve3D;
      Offset     : Float;
      Apply_Tilt : Boolean := False) return Godot.Vector3;

   --  Returns the cache of points as a PackedVector3Array.
   function Get_Baked_Points (Self : Godot.Curve3D.Curve3D) return Godot.PackedVector3Array;

   --  Returns the cache of tilts as a PackedFloat32Array.
   function Get_Baked_Tilts (Self : Godot.Curve3D.Curve3D) return Godot.PackedFloat32Array;

   --  Returns the cache of up vectors as a PackedVector3Array.
   --  If up_vector_enabled is false, the cache will be empty.
   function Get_Baked_Up_Vectors (Self : Godot.Curve3D.Curve3D) return Godot.PackedVector3Array;

   --  Returns the closest point on baked segments (in curve's local space) to To_Point.
   --  To_Point must be in this curve's local space.
   function Get_Closest_Point (Self : Godot.Curve3D.Curve3D; To_Point : Godot.Vector3) return Godot.Vector3;

   --  Returns the closest offset to To_Point. This offset is meant to be used in Sample_Baked or
   --  Sample_Baked_Up_Vector.
   --  To_Point must be in this curve's local space.
   function Get_Closest_Offset (Self : Godot.Curve3D.Curve3D; To_Point : Godot.Vector3) return Float;

   --  Returns a list of points along the curve, with a curvature controlled point density. That is, the curvier
   --  parts will have more points than the straighter parts.
   --  This approximation makes straight segments between each point, then subdivides those segments until the
   --  resulting shape is similar enough.
   --  Max_Stages controls how many subdivisions a curve segment may face before it is considered approximate
   --  enough. Each subdivision splits the segment in half, so the default 5 stages may mean up to 32
   --  subdivisions per curve segment. Increase with care!
   --  Tolerance_Degrees controls how many degrees the midpoint of a segment may deviate from the real curve,
   --  before the segment has to be subdivided.
   function Tessellate
     (Self              : Godot.Curve3D.Curve3D;
      Max_Stages        : Integer := 5;
      Tolerance_Degrees : Float := 4.0) return Godot.PackedVector3Array;

   --  Returns a list of points along the curve, with almost uniform density. Max_Stages controls how many
   --  subdivisions a curve segment may face before it is considered approximate enough. Each subdivision splits
   --  the segment in half, so the default 5 stages may mean up to 32 subdivisions per curve segment. Increase
   --  with care!
   --  Tolerance_Length controls the maximal distance between two neighboring points, before the segment has to
   --  be subdivided.
   function Tessellate_Even_Length
     (Self             : Godot.Curve3D.Curve3D;
      Max_Stages       : Integer := 5;
      Tolerance_Length : Float := 0.2) return Godot.PackedVector3Array;

   --  Make Extended, an Ada type derived from Curve3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Curve3D.Curve3D with private;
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
        (Extended, Name, "Curve3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Curve3D;
