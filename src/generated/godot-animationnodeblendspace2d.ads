--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AnimationNode;
with Godot.AnimationRootNode;
with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;

package Godot.AnimationNodeBlendSpace2D is

   --  A set of AnimationRootNodes placed on 2D coordinates, crossfading between the three adjacent ones. Used by
   --  AnimationTree.
   --
   --  A resource used by AnimationNodeBlendTree.
   --  AnimationNodeBlendSpace2D represents a virtual 2D space on which AnimationRootNodes are placed. Outputs
   --  the linear blend of the three adjacent animations using a Vector2 weight. Adjacent in this context means
   --  the three AnimationRootNodes making up the triangle that contains the current value.
   --  You can add vertices to the blend space with Add_Blend_Point and automatically triangulate it by setting
   --  auto_triangles to true. Otherwise, use Add_Triangle and Remove_Triangle to triangulate the blend space by
   --  hand.
   --  Optionally, signals can be used by setting an AnimationNodeObserverBlendSpace through AnimationTree.
   --
   --    var observer = tree.get("parameters/BlendSpace/observer")
   --    observer.closest_point_changed.connect(on_closest_point_changed)
   type AnimationNodeBlendSpace2D is new Godot.AnimationRootNode.AnimationRootNode with null record;

   type BlendMode is
      --  The interpolation between animations is linear.
     (BLEND_MODE_INTERPOLATED,
      --  The blend space plays the animation of the animation node which blending position is closest to.
      --  Useful for frame-by-frame 2D animations.
      BLEND_MODE_DISCRETE,
      --  Similar to BLEND_MODE_DISCRETE, but starts the new animation at the last animation's playback
      --  position.
      BLEND_MODE_DISCRETE_CARRY);
   for BlendMode use
     (BLEND_MODE_INTERPOLATED => 0,
      BLEND_MODE_DISCRETE => 1,
      BLEND_MODE_DISCRETE_CARRY => 2);
   for BlendMode'Size use 64;

   type SyncMode is
      --  Inactive animations are frozen and do not advance.
     (SYNC_MODE_NONE,
      --  Inactive animations advance with a weight of 0. This is equivalent to the previous sync = true
      --  behavior.
      SYNC_MODE_INDEPENDENT,
      --  All animations are time-scaled so they stay in sync, with the cycle length dynamically computed from
      --  active blend weights. This is self-normalizing: a solo animation plays at normal speed.
      --  Note: If you apply AnimationNodeTimeSeek to the result when handling animations of different
      --  lengths, synchronization will be broken. In such cases, it is recommended to use
      --  AnimationNodeAnimation.use_custom_timeline to align the animation lengths.
      SYNC_MODE_CYCLIC_MUTABLE,
      --  All animations are time-scaled so they complete one cycle in cyclic_length seconds, keeping them in
      --  sync regardless of their individual lengths.
      --  Note: If you apply AnimationNodeTimeSeek to the result when handling animations of different
      --  lengths, synchronization will be broken. In such cases, it is recommended to use
      --  AnimationNodeAnimation.use_custom_timeline to align the animation lengths.
      SYNC_MODE_CYCLIC_CONSTANT);
   for SyncMode use
     (SYNC_MODE_NONE => 0,
      SYNC_MODE_INDEPENDENT => 1,
      SYNC_MODE_CYCLIC_MUTABLE => 2,
      SYNC_MODE_CYCLIC_CONSTANT => 3);
   for SyncMode'Size use 64;

   --  A new AnimationNodeBlendSpace2D, like AnimationNodeBlendSpace2D.new () in GDScript.
   function Create return AnimationNodeBlendSpace2D'Class;

   --  Adds a new point with Name that represents a Node at the position set by Pos. You can insert it at a
   --  specific index using the At_Index argument. If you use the default value for At_Index, the point is
   --  inserted at the end of the blend points array.
   --  Note: If no name is provided, safe index is used as reference. In the future, empty names will be
   --  deprecated, so explicitly passing a name is recommended.
   procedure Add_Blend_Point
     (Self     : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Node     : Godot.AnimationRootNode.AnimationRootNode'Class;
      Pos      : Godot.Vector2;
      At_Index : Integer := -1;
      Name     : Godot.StringName := "");

   --  Updates the position of the point at index Point in the blend space.
   procedure Set_Blend_Point_Position
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer;
      Pos   : Godot.Vector2);

   --  Returns the position of the point at index Point.
   function Get_Blend_Point_Position
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer) return Godot.Vector2;

   --  Changes the AnimationNode referenced by the point at index Point.
   procedure Set_Blend_Point_Node
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer;
      Node  : Godot.AnimationRootNode.AnimationRootNode'Class);

   --  Returns the AnimationRootNode referenced by the point at index Point.
   function Get_Blend_Point_Node
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer) return Godot.AnimationRootNode.AnimationRootNode'Class;

   --  Sets the name of the blend point at index Point. If the name conflicts with an existing point, a unique
   --  name will be generated automatically.
   procedure Set_Blend_Point_Name
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer;
      Name  : Godot.StringName);

   --  Returns the name of the blend point at index Point.
   function Get_Blend_Point_Name
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer) return Godot.StringName;

   --  Returns the index of the blend point with the given Name. Returns -1 if no blend point with that name is
   --  found.
   function Find_Blend_Point_By_Name
     (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Name : Godot.StringName) return Integer;

   --  Removes the point at index Point from the blend space.
   procedure Remove_Blend_Point (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Point : Integer);

   --  Returns the number of points in the blend space.
   function Get_Blend_Point_Count (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Integer;

   --  Swaps the blend points at indices From_Index and To_Index, exchanging their positions and properties.
   procedure Reorder_Blend_Point
     (Self       : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      From_Index : Integer;
      To_Index   : Integer);

   --  Creates a new triangle using three points X, Y, and Z. Triangles can overlap. You can insert the triangle
   --  at a specific index using the At_Index argument. If you use the default value for At_Index, the point is
   --  inserted at the end of the blend points array.
   procedure Add_Triangle
     (Self     : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      X        : Integer;
      Y        : Integer;
      Z        : Integer;
      At_Index : Integer := -1);

   --  Returns the position of the point at index Point in the triangle of index Triangle.
   function Get_Triangle_Point
     (Self     : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Triangle : Integer;
      Point    : Integer) return Integer;

   --  Removes the triangle at index Triangle from the blend space.
   procedure Remove_Triangle (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Triangle : Integer);

   --  Returns the number of triangles in the blend space.
   function Get_Triangle_Count (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Integer;

   --  The blend space's X and Y axes' lower limit for the points' position. See Add_Blend_Point.
   procedure Set_Min_Space
     (Self      : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Min_Space : Godot.Vector2);

   --  The blend space's X and Y axes' lower limit for the points' position. See Add_Blend_Point.
   function Get_Min_Space (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Godot.Vector2;

   --  The blend space's X and Y axes' upper limit for the points' position. See Add_Blend_Point.
   procedure Set_Max_Space
     (Self      : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Max_Space : Godot.Vector2);

   --  The blend space's X and Y axes' upper limit for the points' position. See Add_Blend_Point.
   function Get_Max_Space (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Godot.Vector2;

   --  Position increment to snap to when moving a point.
   procedure Set_Snap (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Snap : Godot.Vector2);

   --  Position increment to snap to when moving a point.
   function Get_Snap (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Godot.Vector2;

   --  Name of the blend space's X axis.
   procedure Set_X_Label (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Text : Godot.GString);

   --  Name of the blend space's X axis.
   function Get_X_Label (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Godot.GString;

   --  Name of the blend space's Y axis.
   procedure Set_Y_Label (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Text : Godot.GString);

   --  Name of the blend space's Y axis.
   function Get_Y_Label (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Godot.GString;

   --  If true, the blend space is triangulated automatically. The mesh updates every time you add or remove
   --  points with Add_Blend_Point and Remove_Blend_Point.
   procedure Set_Auto_Triangles (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Enable : Boolean);

   --  If true, the blend space is triangulated automatically. The mesh updates every time you add or remove
   --  points with Add_Blend_Point and Remove_Blend_Point.
   function Get_Auto_Triangles (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Boolean;

   --  Controls the interpolation between animations.
   procedure Set_Blend_Mode
     (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Mode : Godot.AnimationNodeBlendSpace2D.BlendMode);

   --  Controls the interpolation between animations.
   function Get_Blend_Mode
     (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D)
     return Godot.AnimationNodeBlendSpace2D.BlendMode;

   --  If true, sync mode is enabled (equivalent to SYNC_MODE_INDEPENDENT). This property is kept for backward
   --  compatibility.
   procedure Set_Use_Sync (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Enable : Boolean);

   --  If true, sync mode is enabled (equivalent to SYNC_MODE_INDEPENDENT). This property is kept for backward
   --  compatibility.
   function Is_Using_Sync (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Boolean;

   --  Controls how animations are synced when blended. See SyncMode for available options.
   procedure Set_Sync_Mode
     (Self      : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Sync_Mode : Godot.AnimationNodeBlendSpace2D.SyncMode);

   --  Controls how animations are synced when blended. See SyncMode for available options.
   function Get_Sync_Mode
     (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D)
     return Godot.AnimationNodeBlendSpace2D.SyncMode;

   --  The cycle length in seconds used by SYNC_MODE_CYCLIC_CONSTANT. All animations are time-scaled so they
   --  complete one full cycle in this duration. Must be greater than 0 for cyclic sync to take effect.
   procedure Set_Cyclic_Length
     (Self   : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Length : Long_Float);

   --  The cycle length in seconds used by SYNC_MODE_CYCLIC_CONSTANT. All animations are time-scaled so they
   --  complete one full cycle in this duration. Must be greater than 0 for cyclic sync to take effect.
   function Get_Cyclic_Length (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Long_Float;

   --  Make Extended, an Ada type derived from AnimationNodeBlendSpace2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D with private;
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
      --  When inheriting from AnimationRootNode, implement this virtual method to return all child animation
      --  nodes in order as a name: node dictionary. (Godot's _get_child_nodes; in full:
      --  Godot.AnimationNode.Extension)
      Get_Child_Nodes :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      --  When inheriting from AnimationRootNode, implement this virtual method to return a list of the
      --  properties on this animation node. Parameters are custom local memory used for your animation nodes,
      --  given a resource can be reused in multiple trees. Format is similar to Object.Get_Property_List.
      --  (Godot's _get_parameter_list; in full: Godot.AnimationNode.Extension)
      Get_Parameter_List :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      --  When inheriting from AnimationRootNode, implement this virtual method to return a child animation
      --  node by its Name. (Godot's _get_child_by_name; in full: Godot.AnimationNode.Extension)
      Get_Child_By_Name :
        access function
          (Self : in out Extended;
           Name : Godot.StringName)
          return Godot.AnimationNode.AnimationNode'Class := null;
      --  When inheriting from AnimationRootNode, implement this virtual method to return the default value of
      --  a Parameter. Parameters are custom local memory used for your animation nodes, given a resource can
      --  be reused in multiple trees. (Godot's _get_parameter_default_value; in full:
      --  Godot.AnimationNode.Extension)
      Get_Parameter_Default_Value :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Godot.Variant := null;
      --  When inheriting from AnimationRootNode, implement this virtual method to return whether the
      --  Parameter is read-only. Parameters are custom local memory used for your animation nodes, given a
      --  resource can be reused in multiple trees. (Godot's _is_parameter_read_only; in full:
      --  Godot.AnimationNode.Extension)
      Is_Parameter_Read_Only :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Boolean := null;
      --  When inheriting from AnimationRootNode, implement this virtual method to run some code when this
      --  animation node is processed. The Time parameter is a relative delta, unless Seek is true, in which
      --  case it is absolute. (Godot's _process; in full: Godot.AnimationNode.Extension)
      Process :
        access function
          (Self                : in out Extended;
           Time                : Long_Float;
           Seek                : Boolean;
           Is_External_Seeking : Boolean;
           Test_Only           : Boolean)
          return Long_Float := null;
      --  When inheriting from AnimationRootNode, implement this virtual method to override the text caption
      --  for this animation node. (Godot's _get_caption; in full: Godot.AnimationNode.Extension)
      Get_Caption :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  When inheriting from AnimationRootNode, implement this virtual method to return whether the blend
      --  tree editor should display filter editing on this animation node. (Godot's _has_filter; in full:
      --  Godot.AnimationNode.Extension)
      Has_Filter :
        access function
          (Self : in out Extended)
          return Boolean := null;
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
        (Extended, Name, "AnimationNodeBlendSpace2D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon,
          Image,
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

end Godot.AnimationNodeBlendSpace2D;
