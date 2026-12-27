--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.GeometryInstance3D;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
limited with Godot.ArrayMesh;
limited with Godot.InputEvent;
limited with Godot.Material;
limited with Godot.Mesh;
limited with Godot.MeshConvexDecompositionSettings;
limited with Godot.Skin;
limited with Godot.SkinReference;

package Godot.MeshInstance3D is

   --  Node that instances meshes into a scenario.
   --
   --  MeshInstance3D is a node that takes a Mesh resource and adds it to the current scenario by creating an
   --  instance of it. This is the class most often used to render 3D geometry and can be used to instance a
   --  single Mesh in many places. This allows reusing geometry, which can save on resources. When a Mesh has to
   --  be instantiated more than thousands of times at close proximity, consider using a MultiMesh in a
   --  MultiMeshInstance3D instead.
   type MeshInstance3D is new Godot.GeometryInstance3D.GeometryInstance3D with null record;

   --  A new MeshInstance3D, like MeshInstance3D.new () in GDScript.
   function Create return MeshInstance3D'Class;

   --  The Mesh resource for the instance.
   procedure Set_Mesh (Self : Godot.MeshInstance3D.MeshInstance3D; Mesh_Value : Godot.Mesh.Mesh'Class);

   --  The Mesh resource for the instance.
   function Get_Mesh (Self : Godot.MeshInstance3D.MeshInstance3D) return Godot.Mesh.Mesh'Class;

   --  NodePath to the Skeleton3D associated with the instance.
   --  Note: The default value of this property has changed in Godot 4.6. Enable
   --  ProjectSettings.animation/compatibility/default_parent_skeleton_in_mesh_instance_3d if the old behavior is
   --  needed for compatibility.
   procedure Set_Skeleton_Path (Self : Godot.MeshInstance3D.MeshInstance3D; Skeleton_Path : Godot.NodePath);

   --  NodePath to the Skeleton3D associated with the instance.
   --  Note: The default value of this property has changed in Godot 4.6. Enable
   --  ProjectSettings.animation/compatibility/default_parent_skeleton_in_mesh_instance_3d if the old behavior is
   --  needed for compatibility.
   function Get_Skeleton_Path (Self : Godot.MeshInstance3D.MeshInstance3D) return Godot.NodePath;

   --  The Skin to be used by this instance.
   procedure Set_Skin (Self : Godot.MeshInstance3D.MeshInstance3D; Skin_Value : Godot.Skin.Skin'Class);

   --  The Skin to be used by this instance.
   function Get_Skin (Self : Godot.MeshInstance3D.MeshInstance3D) return Godot.Skin.Skin'Class;

   --  Returns the internal SkinReference containing the skeleton's RID attached to this RID. See also
   --  Resource.Get_Rid, SkinReference.Get_Skeleton, and RenderingServer.Instance_Attach_Skeleton.
   function Get_Skin_Reference
     (Self : Godot.MeshInstance3D.MeshInstance3D) return Godot.SkinReference.SkinReference'Class;

   --  Returns the number of surface override materials. This is equivalent to Mesh.Get_Surface_Count. See also
   --  Get_Surface_Override_Material.
   function Get_Surface_Override_Material_Count (Self : Godot.MeshInstance3D.MeshInstance3D) return Integer;

   --  Sets the override Material for the specified Surface of the Mesh resource. This material is associated
   --  with this MeshInstance3D rather than with mesh.
   --  Note: This assigns the Material associated to the MeshInstance3D's Surface Material Override properties,
   --  not the material within the Mesh resource. To set the material within the Mesh resource, use
   --  Mesh.Surface_Set_Material instead.
   procedure Set_Surface_Override_Material
     (Self           : Godot.MeshInstance3D.MeshInstance3D;
      Surface        : Integer;
      Material_Value : Godot.Material.Material'Class);

   --  Returns the override Material for the specified Surface of the Mesh resource. See also
   --  Get_Surface_Override_Material_Count.
   --  Note: This returns the Material associated to the MeshInstance3D's Surface Material Override properties,
   --  not the material within the Mesh resource. To get the material within the Mesh resource, use
   --  Mesh.Surface_Get_Material instead.
   function Get_Surface_Override_Material
     (Self    : Godot.MeshInstance3D.MeshInstance3D;
      Surface : Integer) return Godot.Material.Material'Class;

   --  Returns the Material that will be used by the Mesh when drawing. This can return the
   --  GeometryInstance3D.material_override, the surface override Material defined in this MeshInstance3D, or the
   --  surface Material defined in the mesh. For example, if GeometryInstance3D.material_override is used, all
   --  surfaces will return the override material.
   --  Returns null if no material is active, including when mesh is null.
   function Get_Active_Material
     (Self    : Godot.MeshInstance3D.MeshInstance3D;
      Surface : Integer) return Godot.Material.Material'Class;

   --  This helper creates a StaticBody3D child node with a ConcavePolygonShape3D collision shape calculated from
   --  the mesh geometry. It's mainly used for testing.
   procedure Create_Trimesh_Collision (Self : Godot.MeshInstance3D.MeshInstance3D);

   --  This helper creates a StaticBody3D child node with a ConvexPolygonShape3D collision shape calculated from
   --  the mesh geometry. It's mainly used for testing.
   --  If Clean is true (default), duplicate and interior vertices are removed automatically. You can set it to
   --  false to make the process faster if not needed.
   --  If Simplify is true, the geometry can be further simplified to reduce the number of vertices. Disabled by
   --  default.
   procedure Create_Convex_Collision
     (Self     : Godot.MeshInstance3D.MeshInstance3D;
      Clean    : Boolean := True;
      Simplify : Boolean := False);

   --  This helper creates a StaticBody3D child node with multiple ConvexPolygonShape3D collision shapes
   --  calculated from the mesh geometry via convex decomposition. The convex decomposition operation can be
   --  controlled with parameters from the optional Settings.
   procedure Create_Multiple_Convex_Collisions
     (Self     : Godot.MeshInstance3D.MeshInstance3D;
      Settings : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings'Class);

   --  Create_Multiple_Convex_Collisions with Settings at its default.
   procedure Create_Multiple_Convex_Collisions (Self : Godot.MeshInstance3D.MeshInstance3D);

   --  Returns the number of blend shapes available. Produces an error if mesh is null.
   function Get_Blend_Shape_Count (Self : Godot.MeshInstance3D.MeshInstance3D) return Integer;

   --  Returns the index of the blend shape with the given Name. Returns -1 if no blend shape with this name
   --  exists, including when mesh is null.
   function Find_Blend_Shape_By_Name
     (Self : Godot.MeshInstance3D.MeshInstance3D;
      Name : Godot.StringName) return Integer;

   --  Returns the value of the blend shape at the given Blend_Shape_Idx. Returns 0.0 and produces an error if
   --  mesh is null or doesn't have a blend shape at that index.
   function Get_Blend_Shape_Value
     (Self            : Godot.MeshInstance3D.MeshInstance3D;
      Blend_Shape_Idx : Integer) return Float;

   --  Sets the value of the blend shape at Blend_Shape_Idx to Value. Produces an error if mesh is null or
   --  doesn't have a blend shape at that index.
   procedure Set_Blend_Shape_Value
     (Self            : Godot.MeshInstance3D.MeshInstance3D;
      Blend_Shape_Idx : Integer;
      Value           : Float);

   --  This helper creates a MeshInstance3D child node with gizmos at every vertex calculated from the mesh
   --  geometry. It's mainly used for testing.
   procedure Create_Debug_Tangents (Self : Godot.MeshInstance3D.MeshInstance3D);

   --  Takes a snapshot from the current ArrayMesh with all blend shapes applied according to their current
   --  weights and bakes it to the provided Existing mesh. If no Existing mesh is provided a new ArrayMesh is
   --  created, baked and returned. Mesh surface materials are not copied.
   --  Performance: Mesh data needs to be received from the GPU, stalling the RenderingServer in the process.
   function Bake_Mesh_From_Current_Blend_Shape_Mix
     (Self     : Godot.MeshInstance3D.MeshInstance3D;
      Existing : Godot.ArrayMesh.ArrayMesh'Class) return Godot.ArrayMesh.ArrayMesh'Class;

   --  Bake_Mesh_From_Current_Blend_Shape_Mix with Existing at its default.
   function Bake_Mesh_From_Current_Blend_Shape_Mix
     (Self : Godot.MeshInstance3D.MeshInstance3D) return Godot.ArrayMesh.ArrayMesh'Class;

   --  Takes a snapshot of the current animated skeleton pose of the skinned mesh and bakes it to the provided
   --  Existing mesh. If no Existing mesh is provided a new ArrayMesh is created, baked, and returned. Requires a
   --  skeleton with a registered skin to work. Blendshapes are ignored. Mesh surface materials are not copied.
   --  Performance: Mesh data needs to be retrieved from the GPU, stalling the RenderingServer in the process.
   function Bake_Mesh_From_Current_Skeleton_Pose
     (Self     : Godot.MeshInstance3D.MeshInstance3D;
      Existing : Godot.ArrayMesh.ArrayMesh'Class) return Godot.ArrayMesh.ArrayMesh'Class;

   --  Bake_Mesh_From_Current_Skeleton_Pose with Existing at its default.
   function Bake_Mesh_From_Current_Skeleton_Pose
     (Self : Godot.MeshInstance3D.MeshInstance3D) return Godot.ArrayMesh.ArrayMesh'Class;

   --  Make Extended, an Ada type derived from MeshInstance3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MeshInstance3D.MeshInstance3D with private;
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
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
      --  Called on each idle frame, prior to rendering, and after physics ticks have been processed.
      --  Delta_Value is the time between frames in seconds. (Godot's _process; in full: Godot.Node.Extension)
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called once on each physics tick, and allows Nodes to synchronize their logic with physics ticks.
      --  Delta_Value is the logical time between physics ticks in seconds and is equal to Engine.time_scale /
      --  Engine.physics_ticks_per_second. (Godot's _physics_process; in full: Godot.Node.Extension)
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called when the node enters the SceneTree (e.g. upon instantiating, scene changing, or after calling
      --  Add_Child in a script). If the node has children, its Enter_Tree callback will be called first, and
      --  then that of the children. (Godot's _enter_tree; in full: Godot.Node.Extension)
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is about to leave the SceneTree (e.g. upon freeing, scene changing, or after
      --  calling Remove_Child in a script). If the node has children, its Exit_Tree callback will be called
      --  last, after all its children have left the tree. (Godot's _exit_tree; in full: Godot.Node.Extension)
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is "ready", i.e. when both the node and its children have entered the scene
      --  tree. If the node has children, their Ready callbacks get triggered first, and the parent node will
      --  receive the ready notification afterwards. (Godot's _ready; in full: Godot.Node.Extension)
      Ready :
        access procedure
          (Self : in out Extended) := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script. (Godot's _get_configuration_warnings; in full:
      --  Godot.Node.Extension)
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script, and accessibility warnings are enabled in the editor
      --  settings. (Godot's _get_accessibility_configuration_warnings; in full: Godot.Node.Extension)
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Called when there is an input event. The input event propagates up through the node tree until a
      --  node consumes it. (Godot's _input; in full: Godot.Node.Extension)
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey, InputEventShortcut, or InputEventJoypadButton hasn't been consumed by
      --  Input or any GUI Control item. It is called before Unhandled_Key_Input and Unhandled_Input. The
      --  input event propagates up through the node tree until a node consumes it. (Godot's _shortcut_input;
      --  in full: Godot.Node.Extension)
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEvent hasn't been consumed by Input or any GUI Control item. It is called after
      --  Shortcut_Input and after Unhandled_Key_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_input; in full: Godot.Node.Extension)
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey hasn't been consumed by Input or any GUI Control item. It is called
      --  after Shortcut_Input but before Unhandled_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_key_input; in full: Godot.Node.Extension)
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called during accessibility information updates to determine the currently focused sub-element,
      --  should return a sub-element RID or the value returned by Get_Accessibility_Element. (Godot's
      --  _get_focused_accessibility_element; in full: Godot.Node.Extension)
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "MeshInstance3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.MeshInstance3D;
