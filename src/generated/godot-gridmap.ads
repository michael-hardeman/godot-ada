--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node3D;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.MeshLibrary;
limited with Godot.PhysicsMaterial;
limited with Godot.Resource;

package Godot.GridMap is

   --  Node for 3D tile-based maps.
   --
   --  GridMap lets you place meshes on a grid interactively. It works both from the editor and from scripts,
   --  which can help you create in-game level editors.
   --  GridMaps use a MeshLibrary which contains a list of tiles. Each tile is a mesh with materials plus
   --  optional collision and navigation shapes.
   --  A GridMap contains a collection of cells. Each grid cell refers to a tile in the MeshLibrary. All cells in
   --  the map have the same dimensions.
   --  Internally, a GridMap is split into a sparse collection of octants for efficient rendering and physics
   --  processing. Every octant has the same dimensions and can contain several cells.
   --  Note: GridMap doesn't extend VisualInstance3D and therefore can't be hidden or cull masked based on
   --  VisualInstance3D.layers. If you make a light not affect the first layer, the whole GridMap won't be lit by
   --  the light in question.
   type GridMap is new Godot.Node3D.Node3D with null record;

   --  Invalid cell item that can be used in Set_Cell_Item to clear cells (or represent an empty cell in
   --  Get_Cell_Item).
   INVALID_CELL_ITEM : constant := -1;

   type DebugVisibilityMode is
      --  Hide the collisions debug shapes in the editor, and use the debug settings to determine their
      --  visibility in game (i.e. SceneTree.debug_collisions_hint or SceneTree.debug_navigation_hint).
     (DEBUG_VISIBILITY_MODE_DEFAULT,
      --  Always show the collisions debug shapes.
      DEBUG_VISIBILITY_MODE_FORCE_SHOW,
      --  Always hide the collisions debug shapes.
      DEBUG_VISIBILITY_MODE_FORCE_HIDE);
   for DebugVisibilityMode use
     (DEBUG_VISIBILITY_MODE_DEFAULT => 0,
      DEBUG_VISIBILITY_MODE_FORCE_SHOW => 1,
      DEBUG_VISIBILITY_MODE_FORCE_HIDE => 2);
   for DebugVisibilityMode'Size use 64;

   --  A new GridMap, like GridMap.new () in GDScript.
   function Create return GridMap'Class;

   --  The physics layers this GridMap is in.
   --  GridMaps act as static bodies, meaning they aren't affected by gravity or other forces. They only affect
   --  other physics bodies that collide with them.
   procedure Set_Collision_Layer (Self : Godot.GridMap.GridMap; Layer : Interfaces.Unsigned_32);

   --  The physics layers this GridMap is in.
   --  GridMaps act as static bodies, meaning they aren't affected by gravity or other forces. They only affect
   --  other physics bodies that collide with them.
   function Get_Collision_Layer (Self : Godot.GridMap.GridMap) return Interfaces.Unsigned_32;

   --  The physics layers this GridMap detects collisions in. See Collision layers and masks
   --  ($DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks) in the documentation
   --  for more information.
   procedure Set_Collision_Mask (Self : Godot.GridMap.GridMap; Mask : Interfaces.Unsigned_32);

   --  The physics layers this GridMap detects collisions in. See Collision layers and masks
   --  ($DOCS_URL/tutorials/physics/physics_introduction.html#collision-layers-and-masks) in the documentation
   --  for more information.
   function Get_Collision_Mask (Self : Godot.GridMap.GridMap) return Interfaces.Unsigned_32;

   --  Based on Value, enables or disables the specified layer in the collision_mask, given a Layer_Number
   --  between 1 and 32.
   procedure Set_Collision_Mask_Value
     (Self         : Godot.GridMap.GridMap;
      Layer_Number : Integer;
      Value        : Boolean);

   --  Returns whether or not the specified layer of the collision_mask is enabled, given a Layer_Number between
   --  1 and 32.
   function Get_Collision_Mask_Value (Self : Godot.GridMap.GridMap; Layer_Number : Integer) return Boolean;

   --  Based on Value, enables or disables the specified layer in the collision_layer, given a Layer_Number
   --  between 1 and 32.
   procedure Set_Collision_Layer_Value
     (Self         : Godot.GridMap.GridMap;
      Layer_Number : Integer;
      Value        : Boolean);

   --  Returns whether or not the specified layer of the collision_layer is enabled, given a Layer_Number between
   --  1 and 32.
   function Get_Collision_Layer_Value (Self : Godot.GridMap.GridMap; Layer_Number : Integer) return Boolean;

   --  The priority used to solve colliding when occurring penetration. The higher the priority is, the lower the
   --  penetration into the object will be. This can for example be used to prevent the player from breaking
   --  through the boundaries of a level.
   procedure Set_Collision_Priority (Self : Godot.GridMap.GridMap; Priority : Float);

   --  The priority used to solve colliding when occurring penetration. The higher the priority is, the lower the
   --  penetration into the object will be. This can for example be used to prevent the player from breaking
   --  through the boundaries of a level.
   function Get_Collision_Priority (Self : Godot.GridMap.GridMap) return Float;

   --  Show or hide the GridMap's collision shapes. If set to DEBUG_VISIBILITY_MODE_DEFAULT, this depends on the
   --  show collision debug settings.
   procedure Set_Collision_Visibility_Mode
     (Self            : Godot.GridMap.GridMap;
      Visibility_Mode : Godot.GridMap.DebugVisibilityMode);

   --  Show or hide the GridMap's collision shapes. If set to DEBUG_VISIBILITY_MODE_DEFAULT, this depends on the
   --  show collision debug settings.
   function Get_Collision_Visibility_Mode (Self : Godot.GridMap.GridMap) return Godot.GridMap.DebugVisibilityMode;

   --  Overrides the default friction and bounce physics properties for the whole GridMap.
   procedure Set_Physics_Material
     (Self     : Godot.GridMap.GridMap;
      Material : Godot.PhysicsMaterial.PhysicsMaterial'Class);

   --  Overrides the default friction and bounce physics properties for the whole GridMap.
   function Get_Physics_Material (Self : Godot.GridMap.GridMap) return Godot.PhysicsMaterial.PhysicsMaterial'Class;

   --  If true, this GridMap creates a navigation region for each cell that uses a mesh_library item with a
   --  navigation mesh. The created navigation region will use the navigation layers bitmask assigned to the
   --  MeshLibrary's item.
   procedure Set_Bake_Navigation (Self : Godot.GridMap.GridMap; Bake_Navigation : Boolean);

   --  If true, this GridMap creates a navigation region for each cell that uses a mesh_library item with a
   --  navigation mesh. The created navigation region will use the navigation layers bitmask assigned to the
   --  MeshLibrary's item.
   function Is_Baking_Navigation (Self : Godot.GridMap.GridMap) return Boolean;

   --  Sets the RID of the navigation map this GridMap node should use for its cell baked navigation meshes.
   procedure Set_Navigation_Map (Self : Godot.GridMap.GridMap; Navigation_Map : Godot.RID);

   --  Returns the RID of the navigation map this GridMap node uses for its cell baked navigation meshes.
   --  This function returns always the map set on the GridMap node and not the map on the NavigationServer. If
   --  the map is changed directly with the NavigationServer API the GridMap node will not be aware of the map
   --  change.
   function Get_Navigation_Map (Self : Godot.GridMap.GridMap) return Godot.RID;

   --  The assigned MeshLibrary.
   procedure Set_Mesh_Library (Self : Godot.GridMap.GridMap; Mesh_Library : Godot.MeshLibrary.MeshLibrary'Class);

   --  The assigned MeshLibrary.
   function Get_Mesh_Library (Self : Godot.GridMap.GridMap) return Godot.MeshLibrary.MeshLibrary'Class;

   --  The dimensions of the grid's cells.
   --  This does not affect the size of the meshes. See cell_scale.
   procedure Set_Cell_Size (Self : Godot.GridMap.GridMap; Size : Godot.Vector3);

   --  The dimensions of the grid's cells.
   --  This does not affect the size of the meshes. See cell_scale.
   function Get_Cell_Size (Self : Godot.GridMap.GridMap) return Godot.Vector3;

   --  The scale of the cell items.
   --  This does not affect the size of the grid cells themselves, only the items in them. This can be used to
   --  make cell items overlap their neighbors.
   procedure Set_Cell_Scale (Self : Godot.GridMap.GridMap; Scale : Float);

   --  The scale of the cell items.
   --  This does not affect the size of the grid cells themselves, only the items in them. This can be used to
   --  make cell items overlap their neighbors.
   function Get_Cell_Scale (Self : Godot.GridMap.GridMap) return Float;

   --  The size of each octant measured in number of cells. This applies to all three axis.
   procedure Set_Octant_Size (Self : Godot.GridMap.GridMap; Size : Integer);

   --  The size of each octant measured in number of cells. This applies to all three axis.
   function Get_Octant_Size (Self : Godot.GridMap.GridMap) return Integer;

   --  Sets the mesh index for the cell referenced by its grid coordinates.
   --  A negative item index such as INVALID_CELL_ITEM will clear the cell.
   --  Optionally, the item's orientation can be passed. For valid orientation values, see
   --  Get_Orthogonal_Index_From_Basis.
   procedure Set_Cell_Item
     (Self        : Godot.GridMap.GridMap;
      Position    : Godot.Vector3i;
      Item        : Integer;
      Orientation : Integer := 0);

   --  The MeshLibrary item index located at the given grid coordinates. If the cell is empty, INVALID_CELL_ITEM
   --  will be returned.
   function Get_Cell_Item (Self : Godot.GridMap.GridMap; Position : Godot.Vector3i) return Integer;

   --  The orientation of the cell at the given grid coordinates. -1 is returned if the cell is empty.
   function Get_Cell_Item_Orientation (Self : Godot.GridMap.GridMap; Position : Godot.Vector3i) return Integer;

   --  Returns the basis that gives the specified cell its orientation.
   function Get_Cell_Item_Basis (Self : Godot.GridMap.GridMap; Position : Godot.Vector3i) return Godot.Basis;

   --  Returns one of 24 possible rotations that lie along the vectors (x,y,z) with each component being either
   --  -1, 0, or 1. For further details, refer to the Godot source code.
   function Get_Basis_With_Orthogonal_Index (Self : Godot.GridMap.GridMap; Index : Integer) return Godot.Basis;

   --  This function considers a discretization of rotations into 24 points on unit sphere, lying along the
   --  vectors (x,y,z) with each component being either -1, 0, or 1, and returns the index (in the range from 0
   --  to 23) of the point best representing the orientation of the object. For further details, refer to the
   --  Godot source code.
   function Get_Orthogonal_Index_From_Basis (Self : Godot.GridMap.GridMap; Basis_Value : Godot.Basis) return Integer;

   --  Returns the map coordinates of the cell containing the given Local_Position. If Local_Position is in
   --  global coordinates, consider using Node3D.To_Local before passing it to this method. See also
   --  Map_To_Local.
   function Local_To_Map (Self : Godot.GridMap.GridMap; Local_Position : Godot.Vector3) return Godot.Vector3i;

   --  Returns the position of a grid cell in the GridMap's local coordinate space. The returned position is
   --  centered according to the values of cell_center_x, cell_center_y, and cell_center_z. To convert the
   --  returned value into global coordinates, use Node3D.To_Global. See also Local_To_Map.
   function Map_To_Local (Self : Godot.GridMap.GridMap; Map_Position : Godot.Vector3i) return Godot.Vector3;

   --  This method does nothing.
   procedure Resource_Changed (Self : Godot.GridMap.GridMap; Resource_Value : Godot.Resource.Resource'Class);

   --  If true, grid items are centered on the X axis.
   procedure Set_Center_X (Self : Godot.GridMap.GridMap; Enable : Boolean);

   --  If true, grid items are centered on the X axis.
   function Get_Center_X (Self : Godot.GridMap.GridMap) return Boolean;

   --  If true, grid items are centered on the Y axis.
   procedure Set_Center_Y (Self : Godot.GridMap.GridMap; Enable : Boolean);

   --  If true, grid items are centered on the Y axis.
   function Get_Center_Y (Self : Godot.GridMap.GridMap) return Boolean;

   --  If true, grid items are centered on the Z axis.
   procedure Set_Center_Z (Self : Godot.GridMap.GridMap; Enable : Boolean);

   --  If true, grid items are centered on the Z axis.
   function Get_Center_Z (Self : Godot.GridMap.GridMap) return Boolean;

   --  Clear all cells.
   procedure Clear (Self : Godot.GridMap.GridMap);

   --  Returns an array of Vector3 with the non-empty cell coordinates in the grid map.
   --  Godot types: the result is Array[Vector3i].
   function Get_Used_Cells (Self : Godot.GridMap.GridMap) return Godot.GArray;

   --  Returns an array of all cells with the given item index specified in Item.
   --  Godot types: the result is Array[Vector3i].
   function Get_Used_Cells_By_Item (Self : Godot.GridMap.GridMap; Item : Integer) return Godot.GArray;

   --  Returns an array of Vector3is with the octant coordinates of the non-empty octants in the grid map.
   --  Godot types: the result is Array[Vector3i].
   function Get_Used_Octants (Self : Godot.GridMap.GridMap) return Godot.GArray;

   --  Returns an array of Vector3is with the octant coordinates of the octants that use the specified Item in
   --  the grid map.
   --  Godot types: the result is Array[Vector3i].
   function Get_Used_Octants_By_Item (Self : Godot.GridMap.GridMap; Item : Integer) return Godot.GArray;

   --  Returns an array of Vector3is with the cell coordinates of non-empty cells inside the octant at
   --  Octant_Coords.
   --  Godot types: the result is Array[Vector3i].
   function Get_Used_Cells_In_Octant
     (Self          : Godot.GridMap.GridMap;
      Octant_Coords : Godot.Vector3i) return Godot.GArray;

   --  Returns an array of Vector3is with the cell coordinates of cells inside the octant at Octant_Coords that
   --  use the specified cell Item.
   --  Godot types: the result is Array[Vector3i].
   function Get_Used_Cells_In_Octant_By_Item
     (Self          : Godot.GridMap.GridMap;
      Octant_Coords : Godot.Vector3i;
      Item          : Integer) return Godot.GArray;

   --  Returns an array of Vector3i octant coordinates that are inside the given Bounds, including octants that
   --  have no cells in use.
   --  Godot types: the result is Array[Vector3i].
   function Get_Octants_In_Bounds (Self : Godot.GridMap.GridMap; Bounds : Godot.AABB) return Godot.GArray;

   --  Returns an array of Vector3is with the octant coordinates of non-empty octants that are inside the local
   --  Bounds.
   --  Godot types: the result is Array[Vector3i].
   function Get_Used_Octants_In_Bounds (Self : Godot.GridMap.GridMap; Bounds : Godot.AABB) return Godot.GArray;

   --  Returns the Vector3i octant coordinates of the octant that the cell at Cell_Coords belongs to.
   function Get_Octant_Coords_From_Cell_Coords
     (Self        : Godot.GridMap.GridMap;
      Cell_Coords : Godot.Vector3i) return Godot.Vector3i;

   --  Returns an array of Transform3D and Mesh references corresponding to the non-empty cells in the grid. The
   --  transforms are specified in local space. Even indices contain Transform3Ds, while odd indices contain
   --  Meshes related to the Transform3D in the index preceding it.
   function Get_Meshes (Self : Godot.GridMap.GridMap) return Godot.GArray;

   --  Returns an array of ArrayMeshes and Transform3D references of all bake meshes that exist within the
   --  current GridMap. Even indices contain ArrayMeshes, while odd indices contain Transform3Ds that are always
   --  equal to Transform3D.IDENTITY.
   --  This method relies on the output of Make_Baked_Meshes, which will be called with gen_lightmap_uv set to
   --  true and lightmap_uv_texel_size set to 0.1 if it hasn't been called yet.
   function Get_Bake_Meshes (Self : Godot.GridMap.GridMap) return Godot.GArray;

   --  Returns RID of a baked mesh with the given Idx.
   function Get_Bake_Mesh_Instance (Self : Godot.GridMap.GridMap; Idx : Integer) return Godot.RID;

   --  Clears all baked meshes. See Make_Baked_Meshes.
   procedure Clear_Baked_Meshes (Self : Godot.GridMap.GridMap);

   --  Generates a baked mesh that represents all meshes in the assigned MeshLibrary for use with LightmapGI. If
   --  Gen_Lightmap_Uv is true, UV2 data will be generated for each mesh currently used in the GridMap.
   --  Otherwise, only meshes that already have UV2 data present will be able to use baked lightmaps. When
   --  generating UV2, Lightmap_Uv_Texel_Size controls the texel density for lightmaps, with lower values
   --  resulting in more detailed lightmaps. Lightmap_Uv_Texel_Size is ignored if Gen_Lightmap_Uv is false. See
   --  also Get_Bake_Meshes, which relies on the output of this method.
   --  Note: Calling this method will not actually bake lightmaps, as lightmap baking is performed using the
   --  LightmapGI node.
   procedure Make_Baked_Meshes
     (Self                   : Godot.GridMap.GridMap;
      Gen_Lightmap_Uv        : Boolean := False;
      Lightmap_Uv_Texel_Size : Float := 0.1);

   --  If true, shows debug visuals for octants.
   procedure Set_Debug_Show_Octants (Self : Godot.GridMap.GridMap; Enable : Boolean);

   --  If true, shows debug visuals for octants.
   function Get_Debug_Show_Octants (Self : Godot.GridMap.GridMap) return Boolean;

   --  The Color used for rendering octant debug visuals when debug_show_octants is enabled.
   procedure Set_Debug_Octant_Color (Self : Godot.GridMap.GridMap; Color_Value : Godot.Color);

   --  The Color used for rendering octant debug visuals when debug_show_octants is enabled.
   function Get_Debug_Octant_Color (Self : Godot.GridMap.GridMap) return Godot.Color;

   --  Make Extended, an Ada type derived from GridMap, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GridMap.GridMap with private;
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
        (Extended, Name, "GridMap", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.GridMap;
