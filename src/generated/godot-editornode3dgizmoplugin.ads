--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
limited with Godot.Camera3D;
limited with Godot.EditorNode3DGizmo;
limited with Godot.Node3D;
limited with Godot.StandardMaterial3D;
limited with Godot.Texture2D;

package Godot.EditorNode3DGizmoPlugin is

   --  A class used by the editor to define Node3D gizmo types.
   --
   --  EditorNode3DGizmoPlugin allows you to define a new type of Gizmo. There are two main ways to do so:
   --  extending EditorNode3DGizmoPlugin for the simpler gizmos, or creating a new EditorNode3DGizmo type. See
   --  the tutorial in the documentation for more info.
   --  To use EditorNode3DGizmoPlugin, register it using the EditorPlugin.Add_Node_3d_Gizmo_Plugin method first.
   type EditorNode3DGizmoPlugin is new Godot.Resource.Resource with null record;

   --  A new EditorNode3DGizmoPlugin, like EditorNode3DGizmoPlugin.new () in GDScript.
   function Create return EditorNode3DGizmoPlugin'Class;

   --  Creates an unshaded material with its variants (selected and/or editable) and adds them to the internal
   --  material list. They can then be accessed with Get_Material and used in EditorNode3DGizmo.Add_Mesh and
   --  EditorNode3DGizmo.Add_Lines. Should not be overridden.
   procedure Create_Material
     (Self             : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name             : Godot.GString;
      Color_Value      : Godot.Color;
      Billboard        : Boolean := False;
      On_Top           : Boolean := False;
      Use_Vertex_Color : Boolean := False);

   --  Creates an icon material with its variants (selected and/or editable) and adds them to the internal
   --  material list. They can then be accessed with Get_Material and used in
   --  EditorNode3DGizmo.Add_Unscaled_Billboard. Should not be overridden.
   procedure Create_Icon_Material
     (Self        : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name        : Godot.GString;
      Texture     : Godot.Texture2D.Texture2D'Class;
      On_Top      : Boolean := False;
      Color_Value : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0));

   --  Creates a handle material with its variants (selected and/or editable) and adds them to the internal
   --  material list. They can then be accessed with Get_Material and used in EditorNode3DGizmo.Add_Handles.
   --  Should not be overridden.
   --  You can optionally provide a texture to use instead of the default icon.
   procedure Create_Handle_Material
     (Self      : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name      : Godot.GString;
      Billboard : Boolean := False;
      Texture   : Godot.Texture2D.Texture2D'Class);

   --  Create_Handle_Material with Texture at its default.
   procedure Create_Handle_Material
     (Self      : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name      : Godot.GString;
      Billboard : Boolean := False);

   --  Adds a new material to the internal material list for the plugin. It can then be accessed with
   --  Get_Material. Should not be overridden.
   procedure Add_Material
     (Self     : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name     : Godot.GString;
      Material : Godot.StandardMaterial3D.StandardMaterial3D'Class);

   --  Gets material from the internal list of materials. If an EditorNode3DGizmo is provided, it will try to get
   --  the corresponding variant (selected and/or editable).
   function Get_Material
     (Self  : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name  : Godot.GString;
      Gizmo : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class)
     return Godot.StandardMaterial3D.StandardMaterial3D'Class;

   --  Get_Material with Gizmo at its default.
   function Get_Material
     (Self : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name : Godot.GString) return Godot.StandardMaterial3D.StandardMaterial3D'Class;

   --  Make Extended, an Ada type derived from EditorNode3DGizmoPlugin, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin with private;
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
      --  Override this method to define which Node3D nodes have a gizmo from this plugin. Whenever a Node3D
      --  node is added to a scene this method is called, if it returns true the node gets a generic
      --  EditorNode3DGizmo assigned and is added to this plugin's list of active gizmos.
      Has_Gizmo :
        access function
          (Self        : in out Extended;
           For_Node_3d : Godot.Node3D.Node3D'Class)
          return Boolean := null;
      --  Override this method to return a custom EditorNode3DGizmo for the 3D nodes of your choice, return
      --  null for the rest of nodes. See also Has_Gizmo.
      Create_Gizmo :
        access function
          (Self        : in out Extended;
           For_Node_3d : Godot.Node3D.Node3D'Class)
          return Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class := null;
      --  Override this method to provide the name that will appear in the gizmo visibility menu.
      Get_Gizmo_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Override this method to set the gizmo's priority. Gizmos with higher priority will have precedence
      --  when processing inputs like handles or subgizmos selection.
      --  All built-in editor gizmos return a priority of -1. If not overridden, this method will return 0,
      --  which means custom gizmos will automatically get higher priority than built-in gizmos.
      Get_Priority :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Override this method to define whether the gizmos handled by this plugin can be hidden or not.
      --  Returns true if not overridden.
      Can_Be_Hidden :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Override this method to define whether Node3D with this gizmo should be selectable even when the
      --  gizmo is hidden.
      Is_Selectable_When_Hidden :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Override this method to define whether the gizmos should commit when the final handle position is
      --  the same as the initial one. Returns false if not overridden.
      Can_Commit_Handle_On_Click :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Override this method to add all the gizmo elements whenever a gizmo update is requested. It's common
      --  to call EditorNode3DGizmo.Clear at the beginning of this method and then add visual elements
      --  depending on the node's properties.
      Redraw :
        access procedure
          (Self  : in out Extended;
           Gizmo : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class) := null;
      --  Override this method to provide gizmo's handle names. The Secondary argument is true when the
      --  requested handle is secondary (see EditorNode3DGizmo.Add_Handles for more information). Called for
      --  this plugin's active gizmos.
      Get_Handle_Name :
        access function
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean)
          return Godot.GString := null;
      --  Override this method to return true whenever to given handle should be highlighted in the editor.
      --  The Secondary argument is true when the requested handle is secondary (see
      --  EditorNode3DGizmo.Add_Handles for more information). Called for this plugin's active gizmos.
      Is_Handle_Highlighted :
        access function
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean)
          return Boolean := null;
      --  Override this method to return the current value of a handle. This value will be requested at the
      --  start of an edit and used as the restore argument in Commit_Handle.
      --  The Secondary argument is true when the requested handle is secondary (see
      --  EditorNode3DGizmo.Add_Handles for more information).
      --  Called for this plugin's active gizmos.
      Get_Handle_Value :
        access function
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean)
          return Godot.Variant := null;
      Begin_Handle_Action :
        access procedure
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean) := null;
      --  Override this method to update the node's properties when the user drags a gizmo handle (previously
      --  added with EditorNode3DGizmo.Add_Handles). The provided Screen_Pos is the mouse position in screen
      --  coordinates and the Camera can be used to convert it to raycasts.
      --  The Secondary argument is true when the edited handle is secondary (see
      --  EditorNode3DGizmo.Add_Handles for more information).
      --  Called for this plugin's active gizmos.
      Set_Handle :
        access procedure
          (Self       : in out Extended;
           Gizmo      : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id  : Integer;
           Secondary  : Boolean;
           Camera     : Godot.Camera3D.Camera3D'Class;
           Screen_Pos : Godot.Vector2) := null;
      --  Override this method to commit a handle being edited (handles must have been previously added by
      --  EditorNode3DGizmo.Add_Handles during Redraw). This usually means creating an UndoRedo action for the
      --  change, using the current handle value as "do" and the Restore argument as "undo".
      --  If the Cancel argument is true, the Restore value should be directly set, without any UndoRedo
      --  action.
      --  The Secondary argument is true when the committed handle is secondary (see
      --  EditorNode3DGizmo.Add_Handles for more information).
      --  Called for this plugin's active gizmos.
      Commit_Handle :
        access procedure
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean;
           Restore   : Godot.Variant;
           Cancel    : Boolean) := null;
      --  Override this method to allow selecting subgizmos using mouse clicks. Given a Camera and a
      --  Screen_Pos in screen coordinates, this method should return which subgizmo should be selected. The
      --  returned value should be a unique subgizmo identifier, which can have any non-negative value and
      --  will be used in other virtual methods like Get_Subgizmo_Transform or Commit_Subgizmos. Called for
      --  this plugin's active gizmos.
      Subgizmos_Intersect_Ray :
        access function
          (Self       : in out Extended;
           Gizmo      : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Camera     : Godot.Camera3D.Camera3D'Class;
           Screen_Pos : Godot.Vector2)
          return Integer := null;
      --  Override this method to allow selecting subgizmos using mouse drag box selection. Given a Camera and
      --  Frustum_Planes, this method should return which subgizmos are contained within the frustums. The
      --  Frustum_Planes argument consists of an array with all the Planes that make up the selection frustum.
      --  The returned value should contain a list of unique subgizmo identifiers, these identifiers can have
      --  any non-negative value and will be used in other virtual methods like Get_Subgizmo_Transform or
      --  Commit_Subgizmos. Called for this plugin's active gizmos.
      Subgizmos_Intersect_Frustum :
        access function
          (Self           : in out Extended;
           Gizmo          : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Camera         : Godot.Camera3D.Camera3D'Class;
           Frustum_Planes : Godot.GArray)
          return Godot.PackedInt32Array := null;
      --  Override this method to return the current transform of a subgizmo. As with all subgizmo methods,
      --  the transform should be in local space respect to the gizmo's Node3D. This transform will be
      --  requested at the start of an edit and used in the restore argument in Commit_Subgizmos. Called for
      --  this plugin's active gizmos.
      Get_Subgizmo_Transform :
        access function
          (Self        : in out Extended;
           Gizmo       : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Subgizmo_Id : Integer)
          return Godot.Transform3D := null;
      --  Override this method to update the node properties during subgizmo editing (see
      --  Subgizmos_Intersect_Ray and Subgizmos_Intersect_Frustum). The Transform is given in the Node3D's
      --  local coordinate system. Called for this plugin's active gizmos.
      Set_Subgizmo_Transform :
        access procedure
          (Self        : in out Extended;
           Gizmo       : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Subgizmo_Id : Integer;
           Transform   : Godot.Transform3D) := null;
      --  Override this method to commit a group of subgizmos being edited (see Subgizmos_Intersect_Ray and
      --  Subgizmos_Intersect_Frustum). This usually means creating an UndoRedo action for the change, using
      --  the current transforms as "do" and the Restores transforms as "undo".
      --  If the Cancel argument is true, the Restores transforms should be directly set, without any UndoRedo
      --  action. As with all subgizmo methods, transforms are given in local space respect to the gizmo's
      --  Node3D. Called for this plugin's active gizmos.
      Commit_Subgizmos :
        access procedure
          (Self     : in out Extended;
           Gizmo    : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Ids      : Godot.PackedInt32Array;
           Restores : Godot.GArray;
           Cancel   : Boolean) := null;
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
        (Extended, Name, "EditorNode3DGizmoPlugin", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.EditorNode3DGizmoPlugin;
