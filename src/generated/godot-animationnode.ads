--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
with Interfaces;
limited with Godot.Animation;

package Godot.AnimationNode is

   --  Base class for AnimationTree nodes. Not related to scene nodes.
   --
   --  Base resource for AnimationTree nodes. In general, it's not used directly, but you can create custom ones
   --  with custom blending formulas.
   --  Inherit this when creating animation nodes mainly for use in AnimationNodeBlendTree, otherwise
   --  AnimationRootNode should be used instead.
   --  You can access the time information as read-only parameter which is processed and stored in the previous
   --  frame for all nodes except AnimationNodeOutput.
   --  Note: If multiple inputs exist in the AnimationNode, which time information takes precedence depends on
   --  the type of AnimationNode.
   --
   --    var current_length = $AnimationTree["parameters/AnimationNodeName/current_length"]
   --    var current_position = $AnimationTree["parameters/AnimationNodeName/current_position"]
   --    var current_delta = $AnimationTree["parameters/AnimationNodeName/current_delta"]
   type AnimationNode is new Godot.Resource.Resource with null record;

   type FilterAction is
      --  Do not use filtering.
     (FILTER_IGNORE,
      --  Paths matching the filter will be allowed to pass.
      FILTER_PASS,
      --  Paths matching the filter will be discarded.
      FILTER_STOP,
      --  Paths matching the filter will be blended (by the blend value).
      FILTER_BLEND);
   for FilterAction use
     (FILTER_IGNORE => 0,
      FILTER_PASS => 1,
      FILTER_STOP => 2,
      FILTER_BLEND => 3);
   for FilterAction'Size use 64;

   --  A new AnimationNode, like AnimationNode.new () in GDScript.
   function Create return AnimationNode'Class;

   --  Adds an input to the animation node. This is only useful for animation nodes created for use in an
   --  AnimationNodeBlendTree. If the addition fails, returns false.
   function Add_Input (Self : Godot.AnimationNode.AnimationNode; Name : Godot.GString) return Boolean;

   --  Removes an input, call this only when inactive.
   procedure Remove_Input (Self : Godot.AnimationNode.AnimationNode; Index : Integer);

   --  Sets the name of the input at the given Input index. If the setting fails, returns false.
   function Set_Input_Name
     (Self  : Godot.AnimationNode.AnimationNode;
      Input : Integer;
      Name  : Godot.GString) return Boolean;

   --  Gets the name of an input by index.
   function Get_Input_Name (Self : Godot.AnimationNode.AnimationNode; Input : Integer) return Godot.GString;

   --  Amount of inputs in this animation node, only useful for animation nodes that go into
   --  AnimationNodeBlendTree.
   function Get_Input_Count (Self : Godot.AnimationNode.AnimationNode) return Integer;

   --  Returns the input index which corresponds to Name. If not found, returns -1.
   function Find_Input (Self : Godot.AnimationNode.AnimationNode; Name : Godot.GString) return Integer;

   --  Adds or removes a path for the filter.
   procedure Set_Filter_Path
     (Self   : Godot.AnimationNode.AnimationNode;
      Path   : Godot.NodePath;
      Enable : Boolean);

   --  Returns true if the given path is filtered.
   function Is_Path_Filtered (Self : Godot.AnimationNode.AnimationNode; Path : Godot.NodePath) return Boolean;

   --  If true, filtering is enabled.
   procedure Set_Filter_Enabled (Self : Godot.AnimationNode.AnimationNode; Enable : Boolean);

   --  If true, filtering is enabled.
   function Is_Filter_Enabled (Self : Godot.AnimationNode.AnimationNode) return Boolean;

   --  Returns the object id of the AnimationTree that owns this node.
   --  Note: This method should only be called from within the AnimationNodeExtension.Process_Animation_Node
   --  method, and will return an invalid id otherwise.
   function Get_Processing_Animation_Tree_Instance_Id
     (Self : Godot.AnimationNode.AnimationNode) return Interfaces.Unsigned_64;

   --  Returns true if this animation node is being processed in test-only mode.
   function Is_Process_Testing (Self : Godot.AnimationNode.AnimationNode) return Boolean;

   --  Blends an animation by Blend amount (name must be valid in the linked AnimationPlayer). A Time and
   --  Delta_Value may be passed, as well as whether Seeked happened.
   --  A Looped_Flag is used by internal processing immediately after the loop.
   procedure Blend_Animation
     (Self                : Godot.AnimationNode.AnimationNode;
      Animation_Value     : Godot.StringName;
      Time                : Long_Float;
      Delta_Value         : Long_Float;
      Seeked              : Boolean;
      Is_External_Seeking : Boolean;
      Blend               : Float;
      Looped_Flag         : Godot.Animation.LoopedFlag);

   --  Blend_Animation with Looped_Flag at its default.
   procedure Blend_Animation
     (Self                : Godot.AnimationNode.AnimationNode;
      Animation_Value     : Godot.StringName;
      Time                : Long_Float;
      Delta_Value         : Long_Float;
      Seeked              : Boolean;
      Is_External_Seeking : Boolean;
      Blend               : Float);

   --  Blend another animation node (in case this animation node contains child animation nodes). This function
   --  is only useful if you inherit from AnimationRootNode instead, otherwise editors will not display your
   --  animation node for addition.
   function Blend_Node
     (Self                : Godot.AnimationNode.AnimationNode;
      Name                : Godot.StringName;
      Node                : Godot.AnimationNode.AnimationNode'Class;
      Time                : Long_Float;
      Seek                : Boolean;
      Is_External_Seeking : Boolean;
      Blend               : Float;
      Filter              : Godot.AnimationNode.FilterAction := Godot.AnimationNode.FILTER_IGNORE;
      Sync                : Boolean := True;
      Test_Only           : Boolean := False) return Long_Float;

   --  Blends an input. This is only useful for animation nodes created for an AnimationNodeBlendTree. The Time
   --  parameter is a relative delta, unless Seek is true, in which case it is absolute. A filter mode may be
   --  optionally passed.
   function Blend_Input
     (Self                : Godot.AnimationNode.AnimationNode;
      Input_Index         : Integer;
      Time                : Long_Float;
      Seek                : Boolean;
      Is_External_Seeking : Boolean;
      Blend               : Float;
      Filter              : Godot.AnimationNode.FilterAction := Godot.AnimationNode.FILTER_IGNORE;
      Sync                : Boolean := True;
      Test_Only           : Boolean := False) return Long_Float;

   --  Sets a custom parameter. These are used as local memory, because resources can be reused across the tree
   --  or scenes.
   procedure Set_Parameter
     (Self  : Godot.AnimationNode.AnimationNode;
      Name  : Godot.StringName;
      Value : Godot.Variant);

   --  Gets the value of a parameter. Parameters are custom local memory used for your animation nodes, given a
   --  resource can be reused in multiple trees.
   function Get_Parameter (Self : Godot.AnimationNode.AnimationNode; Name : Godot.StringName) return Godot.Variant;

   --  Make Extended, an Ada type derived from AnimationNode, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationNode.AnimationNode with private;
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
      --  nodes in order as a name: node dictionary.
      Get_Child_Nodes :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      --  When inheriting from AnimationRootNode, implement this virtual method to return a list of the
      --  properties on this animation node. Parameters are custom local memory used for your animation nodes,
      --  given a resource can be reused in multiple trees. Format is similar to Object.Get_Property_List.
      Get_Parameter_List :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      --  When inheriting from AnimationRootNode, implement this virtual method to return a child animation
      --  node by its Name.
      Get_Child_By_Name :
        access function
          (Self : in out Extended;
           Name : Godot.StringName)
          return Godot.AnimationNode.AnimationNode'Class := null;
      --  When inheriting from AnimationRootNode, implement this virtual method to return the default value of
      --  a Parameter. Parameters are custom local memory used for your animation nodes, given a resource can
      --  be reused in multiple trees.
      Get_Parameter_Default_Value :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Godot.Variant := null;
      --  When inheriting from AnimationRootNode, implement this virtual method to return whether the
      --  Parameter is read-only. Parameters are custom local memory used for your animation nodes, given a
      --  resource can be reused in multiple trees.
      Is_Parameter_Read_Only :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Boolean := null;
      --  When inheriting from AnimationRootNode, implement this virtual method to run some code when this
      --  animation node is processed. The Time parameter is a relative delta, unless Seek is true, in which
      --  case it is absolute.
      --  Here, call the Blend_Input, Blend_Node or Blend_Animation functions. You can also use Get_Parameter
      --  and Set_Parameter to modify local memory.
      --  This function should return the delta.
      Process :
        access function
          (Self                : in out Extended;
           Time                : Long_Float;
           Seek                : Boolean;
           Is_External_Seeking : Boolean;
           Test_Only           : Boolean)
          return Long_Float := null;
      --  When inheriting from AnimationRootNode, implement this virtual method to override the text caption
      --  for this animation node.
      Get_Caption :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  When inheriting from AnimationRootNode, implement this virtual method to return whether the blend
      --  tree editor should display filter editing on this animation node.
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
        (Extended, Name, "AnimationNode", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.AnimationNode;
