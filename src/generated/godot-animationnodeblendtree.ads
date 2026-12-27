--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AnimationNode;
with Godot.AnimationRootNode;
with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;

package Godot.AnimationNodeBlendTree is

   --  A sub-tree of many type AnimationNodes used for complex animations. Used by AnimationTree.
   --
   --  This animation node may contain a sub-tree of any other type animation nodes, such as
   --  AnimationNodeTransition, AnimationNodeBlend2, AnimationNodeBlend3, AnimationNodeOneShot, etc. This is one
   --  of the most commonly used animation node roots.
   --  An AnimationNodeOutput node named output is created by default.
   type AnimationNodeBlendTree is new Godot.AnimationRootNode.AnimationRootNode with null record;

   --  The connection was successful.
   CONNECTION_OK : constant := 0;
   --  The input node is null.
   CONNECTION_ERROR_NO_INPUT : constant := 1;
   --  The specified input port is out of range.
   CONNECTION_ERROR_NO_INPUT_INDEX : constant := 2;
   --  The output node is null.
   CONNECTION_ERROR_NO_OUTPUT : constant := 3;
   --  Input and output nodes are the same.
   CONNECTION_ERROR_SAME_NODE : constant := 4;
   --  The specified connection already exists.
   CONNECTION_ERROR_CONNECTION_EXISTS : constant := 5;

   --  A new AnimationNodeBlendTree, like AnimationNodeBlendTree.new () in GDScript.
   function Create return AnimationNodeBlendTree'Class;

   --  Adds an AnimationNode at the given Position. The Name is used to identify the created sub animation node
   --  later.
   procedure Add_Node
     (Self     : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree;
      Name     : Godot.StringName;
      Node     : Godot.AnimationNode.AnimationNode'Class;
      Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   --  Returns the sub animation node with the specified Name.
   function Get_Node
     (Self : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree;
      Name : Godot.StringName) return Godot.AnimationNode.AnimationNode'Class;

   --  Removes a sub animation node.
   procedure Remove_Node (Self : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree; Name : Godot.StringName);

   --  Changes the name of a sub animation node.
   procedure Rename_Node
     (Self     : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree;
      Name     : Godot.StringName;
      New_Name : Godot.StringName);

   --  Returns true if a sub animation node with specified Name exists.
   function Has_Node
     (Self : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree;
      Name : Godot.StringName) return Boolean;

   --  Connects the output of an AnimationNode as input for another AnimationNode, at the input port specified by
   --  Input_Index.
   procedure Connect_Node
     (Self        : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree;
      Input_Node  : Godot.StringName;
      Input_Index : Integer;
      Output_Node : Godot.StringName);

   --  Disconnects the animation node connected to the specified input.
   procedure Disconnect_Node
     (Self        : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree;
      Input_Node  : Godot.StringName;
      Input_Index : Integer);

   --  Returns a list containing the names of all sub animation nodes in this blend tree.
   --  Godot types: the result is Array[StringName].
   function Get_Node_List (Self : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree) return Godot.GArray;

   --  Modifies the position of a sub animation node.
   procedure Set_Node_Position
     (Self     : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree;
      Name     : Godot.StringName;
      Position : Godot.Vector2);

   --  Returns the position of the sub animation node with the specified Name.
   function Get_Node_Position
     (Self : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree;
      Name : Godot.StringName) return Godot.Vector2;

   --  The global offset of all sub animation nodes.
   procedure Set_Graph_Offset (Self : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree; Offset : Godot.Vector2);

   --  The global offset of all sub animation nodes.
   function Get_Graph_Offset (Self : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree) return Godot.Vector2;

   --  Make Extended, an Ada type derived from AnimationNodeBlendTree, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationNodeBlendTree.AnimationNodeBlendTree with private;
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
        (Extended, Name, "AnimationNodeBlendTree", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.AnimationNodeBlendTree;
