--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.PackedScene;

package Godot.SceneState is

   --  Provides access to a scene file's information.
   --
   --  Maintains a list of resources, nodes, exported and overridden properties, and built-in scripts associated
   --  with a scene. They cannot be modified from a SceneState, only accessed. Useful for peeking into what a
   --  PackedScene contains without instantiating it.
   --  This class cannot be instantiated directly, it is retrieved for a given scene as the result of
   --  PackedScene.Get_State.
   type SceneState is new Godot.RefCounted.RefCounted with null record;

   type GenEditState is
      --  If passed to PackedScene.Instantiate, blocks edits to the scene state.
     (GEN_EDIT_STATE_DISABLED,
      --  If passed to PackedScene.Instantiate, provides inherited scene resources to the local scene.
      --  Note: Only available in editor builds.
      GEN_EDIT_STATE_INSTANCE,
      --  If passed to PackedScene.Instantiate, provides local scene resources to the local scene. Only the
      --  main scene should receive the main edit state.
      --  Note: Only available in editor builds.
      GEN_EDIT_STATE_MAIN,
      --  If passed to PackedScene.Instantiate, it's similar to GEN_EDIT_STATE_MAIN, but for the case where
      --  the scene is being instantiated to be the base of another one.
      --  Note: Only available in editor builds.
      GEN_EDIT_STATE_MAIN_INHERITED);
   for GenEditState use
     (GEN_EDIT_STATE_DISABLED => 0,
      GEN_EDIT_STATE_INSTANCE => 1,
      GEN_EDIT_STATE_MAIN => 2,
      GEN_EDIT_STATE_MAIN_INHERITED => 3);
   for GenEditState'Size use 64;

   --  Returns the resource path to the represented PackedScene.
   function Get_Path (Self : Godot.SceneState.SceneState) return Godot.GString;

   --  Returns the SceneState of the scene that this scene inherits from, or null if it doesn't inherit from any
   --  scene.
   function Get_Base_Scene_State (Self : Godot.SceneState.SceneState) return Godot.SceneState.SceneState'Class;

   --  Returns the number of nodes in the scene.
   --  The idx argument used to query node data in other get_node_* methods in the interval [0, get_node_count()
   --  - 1].
   function Get_Node_Count (Self : Godot.SceneState.SceneState) return Integer;

   --  Returns the type of the node at Idx.
   function Get_Node_Type (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.StringName;

   --  Returns the name of the node at Idx.
   function Get_Node_Name (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.StringName;

   --  Returns the path to the node at Idx.
   --  If For_Parent is true, returns the path of the Idx node's parent instead.
   function Get_Node_Path
     (Self       : Godot.SceneState.SceneState;
      Idx        : Integer;
      For_Parent : Boolean := False) return Godot.NodePath;

   --  Returns the path to the owner of the node at Idx, relative to the root node.
   function Get_Node_Owner_Path (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.NodePath;

   --  Returns true if the node at Idx is an InstancePlaceholder.
   function Is_Node_Instance_Placeholder (Self : Godot.SceneState.SceneState; Idx : Integer) return Boolean;

   --  Returns the path to the represented scene file if the node at Idx is an InstancePlaceholder.
   function Get_Node_Instance_Placeholder (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.GString;

   --  Returns a PackedScene for the node at Idx (i.e. the whole branch starting at this node, with its child
   --  nodes and resources), or null if the node is not an instance.
   function Get_Node_Instance
     (Self : Godot.SceneState.SceneState;
      Idx  : Integer) return Godot.PackedScene.PackedScene'Class;

   --  Returns the list of group names associated with the node at Idx.
   function Get_Node_Groups (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.PackedStringArray;

   --  Returns the node's index, which is its position relative to its siblings. This is only relevant and saved
   --  in scenes for cases where new nodes are added to an instantiated or inherited scene among siblings from
   --  the base scene. Despite the name, this index is not related to the Idx argument used here and in other
   --  methods.
   function Get_Node_Index (Self : Godot.SceneState.SceneState; Idx : Integer) return Integer;

   --  Returns the number of exported or overridden properties for the node at Idx.
   --  The prop_idx argument used to query node property data in other get_node_property_* methods in the
   --  interval [0, get_node_property_count() - 1].
   function Get_Node_Property_Count (Self : Godot.SceneState.SceneState; Idx : Integer) return Integer;

   --  Returns the name of the property at Prop_Idx for the node at Idx.
   function Get_Node_Property_Name
     (Self     : Godot.SceneState.SceneState;
      Idx      : Integer;
      Prop_Idx : Integer) return Godot.StringName;

   --  Returns the value of the property at Prop_Idx for the node at Idx.
   function Get_Node_Property_Value
     (Self     : Godot.SceneState.SceneState;
      Idx      : Integer;
      Prop_Idx : Integer) return Godot.Variant;

   --  Returns the number of signal connections in the scene.
   --  The idx argument used to query connection metadata in other get_connection_* methods in the interval [0,
   --  get_connection_count() - 1].
   function Get_Connection_Count (Self : Godot.SceneState.SceneState) return Integer;

   --  Returns the path to the node that owns the signal at Idx, relative to the root node.
   function Get_Connection_Source (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.NodePath;

   --  Returns the name of the signal at Idx.
   function Get_Connection_Signal (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.StringName;

   --  Returns the path to the node that owns the method connected to the signal at Idx, relative to the root
   --  node.
   function Get_Connection_Target (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.NodePath;

   --  Returns the method connected to the signal at Idx.
   function Get_Connection_Method (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.StringName;

   --  Returns the connection flags for the signal at Idx. See Object.ConnectFlags constants.
   function Get_Connection_Flags (Self : Godot.SceneState.SceneState; Idx : Integer) return Integer;

   --  Returns the list of bound parameters for the signal at Idx.
   function Get_Connection_Binds (Self : Godot.SceneState.SceneState; Idx : Integer) return Godot.GArray;

   --  Returns the number of unbound parameters for the signal at Idx.
   function Get_Connection_Unbinds (Self : Godot.SceneState.SceneState; Idx : Integer) return Integer;

   --  Make Extended, an Ada type derived from SceneState, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SceneState.SceneState with private;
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
        (Extended, Name, "SceneState", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.SceneState;
