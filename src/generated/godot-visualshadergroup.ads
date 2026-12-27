--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
limited with Godot.VisualShaderNode;

package Godot.VisualShaderGroup is

   --  A reusable group of VisualShaderNodes similar to a function in programming.
   --
   --  A VisualShaderGroup encapsulates a graph of VisualShaderNodes into a reusable component. It defines its
   --  own input and output ports, which become the interface when the group is used as a VisualShaderNodeGroup
   --  node inside a VisualShader or another VisualShaderGroup.
   --  Since an actual shader function is created for each VisualShaderGroup, you can only use global built-in
   --  variables. Parameter and Varying related nodes are not allowed.
   --  If the group contains nodes that are incompatible with the shader context it is used in (e.g. particle
   --  nodes in a spatial shader), the group's outputs will silently fall back to default values.
   type VisualShaderGroup is new Godot.Resource.Resource with null record;

   --  A new VisualShaderGroup, like VisualShaderGroup.new () in GDScript.
   function Create return VisualShaderGroup'Class;

   --  The display name of this group. This name is shown as the caption of the VisualShaderNodeGroup node in the
   --  editor.
   procedure Set_Group_Name (Self : Godot.VisualShaderGroup.VisualShaderGroup; Name : Godot.GString);

   --  The display name of this group. This name is shown as the caption of the VisualShaderNodeGroup node in the
   --  editor.
   function Get_Group_Name (Self : Godot.VisualShaderGroup.VisualShaderGroup) return Godot.GString;

   --  Inserts an input port at the given Id with the specified Type_Value and Name.
   --  Returns the validated port name, which may differ from Name if a port with the same name already exists.
   --  Port names must be unique across both input and output ports.
   function Insert_Input_Port
     (Self       : Godot.VisualShaderGroup.VisualShaderGroup;
      Id         : Integer;
      Type_Value : Godot.VisualShaderNode.PortType;
      Name       : Godot.GString) return Godot.GString;

   --  Removes the input port at the given Id.
   procedure Remove_Input_Port (Self : Godot.VisualShaderGroup.VisualShaderGroup; Id : Integer);

   --  Moves the input port at index From to index To. Connections from input nodes inside the group will be
   --  updated accordingly.
   procedure Move_Input_Port
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      From : Integer;
      To   : Integer);

   --  Sets the name of the input port at the given Id.
   procedure Set_Input_Port_Name
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      Id   : Integer;
      Name : Godot.GString);

   --  Sets the type of the input port at the given Id.
   procedure Set_Input_Port_Type
     (Self       : Godot.VisualShaderGroup.VisualShaderGroup;
      Id         : Integer;
      Type_Value : Godot.VisualShaderNode.PortType);

   --  The number of input ports defined for this group. Shrinking the array removes the trailing ports along
   --  with any connections made to them.
   procedure Set_Input_Port_Count (Self : Godot.VisualShaderGroup.VisualShaderGroup; Count : Integer);

   --  The number of input ports defined for this group. Shrinking the array removes the trailing ports along
   --  with any connections made to them.
   function Get_Input_Port_Count (Self : Godot.VisualShaderGroup.VisualShaderGroup) return Integer;

   --  Returns the name of the input port at the given Id.
   function Get_Input_Port_Name (Self : Godot.VisualShaderGroup.VisualShaderGroup; Id : Integer) return Godot.GString;

   --  Returns the type of the input port at the given Id.
   function Get_Input_Port_Type
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      Id   : Integer) return Godot.VisualShaderNode.PortType;

   --  Inserts an output port at the given Id with the specified Type_Value and Name.
   --  Returns the validated port name, which may differ from Name if a port with the same name already exists.
   --  Port names must be unique across both input and output ports.
   function Insert_Output_Port
     (Self       : Godot.VisualShaderGroup.VisualShaderGroup;
      Id         : Integer;
      Type_Value : Godot.VisualShaderNode.PortType;
      Name       : Godot.GString) return Godot.GString;

   --  Removes the output port at the given Id.
   procedure Remove_Output_Port (Self : Godot.VisualShaderGroup.VisualShaderGroup; Id : Integer);

   --  Moves the output port at index From to index To. Connections to output nodes inside the group will be
   --  updated accordingly.
   procedure Move_Output_Port
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      From : Integer;
      To   : Integer);

   --  Sets the name of the output port at the given Id.
   procedure Set_Output_Port_Name
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      Id   : Integer;
      Name : Godot.GString);

   --  Sets the type of the output port at the given Id.
   procedure Set_Output_Port_Type
     (Self       : Godot.VisualShaderGroup.VisualShaderGroup;
      Id         : Integer;
      Type_Value : Godot.VisualShaderNode.PortType);

   --  The number of output ports defined for this group. Shrinking the array removes the trailing ports along
   --  with any connections made to them.
   procedure Set_Output_Port_Count (Self : Godot.VisualShaderGroup.VisualShaderGroup; Count : Integer);

   --  The number of output ports defined for this group. Shrinking the array removes the trailing ports along
   --  with any connections made to them.
   function Get_Output_Port_Count (Self : Godot.VisualShaderGroup.VisualShaderGroup) return Integer;

   --  Returns the name of the output port at the given Id.
   function Get_Output_Port_Name
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      Id   : Integer) return Godot.GString;

   --  Returns the type of the output port at the given Id.
   function Get_Output_Port_Type
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      Id   : Integer) return Godot.VisualShaderNode.PortType;

   --  Adds the specified Node to the group.
   procedure Add_Node
     (Self     : Godot.VisualShaderGroup.VisualShaderGroup;
      Node     : Godot.VisualShaderNode.VisualShaderNode'Class;
      Position : Godot.Vector2;
      Id       : Integer);

   --  Returns the shader node instance with the specified Id.
   function Get_Node
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      Id   : Integer) return Godot.VisualShaderNode.VisualShaderNode'Class;

   --  Sets the position of the specified node.
   procedure Set_Node_Position
     (Self     : Godot.VisualShaderGroup.VisualShaderGroup;
      Id       : Integer;
      Position : Godot.Vector2);

   --  Returns the position of the specified node within the shader graph.
   function Get_Node_Position (Self : Godot.VisualShaderGroup.VisualShaderGroup; Id : Integer) return Godot.Vector2;

   --  Returns the list of all nodes in the group.
   function Get_Node_List (Self : Godot.VisualShaderGroup.VisualShaderGroup) return Godot.PackedInt32Array;

   --  Returns the next valid node ID that can be added to the shader graph.
   function Get_Valid_Node_Id (Self : Godot.VisualShaderGroup.VisualShaderGroup) return Integer;

   --  Removes the specified node from the group.
   procedure Remove_Node (Self : Godot.VisualShaderGroup.VisualShaderGroup; Id : Integer);

   --  Replaces the specified node with a node of the new class type.
   procedure Replace_Node
     (Self      : Godot.VisualShaderGroup.VisualShaderGroup;
      Id        : Integer;
      New_Class : Godot.StringName);

   --  Returns true if the specified node and port connection exists.
   function Is_Node_Connection
     (Self      : Godot.VisualShaderGroup.VisualShaderGroup;
      From_Node : Integer;
      From_Port : Integer;
      To_Node   : Integer;
      To_Port   : Integer) return Boolean;

   --  Returns true if the specified nodes and ports can be connected.
   function Can_Connect_Nodes
     (Self      : Godot.VisualShaderGroup.VisualShaderGroup;
      From_Node : Integer;
      From_Port : Integer;
      To_Node   : Integer;
      To_Port   : Integer) return Boolean;

   --  Connects the specified nodes and ports.
   function Connect_Nodes
     (Self      : Godot.VisualShaderGroup.VisualShaderGroup;
      From_Node : Integer;
      From_Port : Integer;
      To_Node   : Integer;
      To_Port   : Integer) return Godot.Global_Scope.Error;

   --  Connect_Nodes, raising Godot_Error unless the result is OK.
   procedure Connect_Nodes
     (Self      : Godot.VisualShaderGroup.VisualShaderGroup;
      From_Node : Integer;
      From_Port : Integer;
      To_Node   : Integer;
      To_Port   : Integer);

   --  Disconnects the specified nodes and ports.
   procedure Disconnect_Nodes
     (Self      : Godot.VisualShaderGroup.VisualShaderGroup;
      From_Node : Integer;
      From_Port : Integer;
      To_Node   : Integer;
      To_Port   : Integer);

   --  Connects the specified nodes and ports, even if they can't be connected.
   procedure Connect_Nodes_Forced
     (Self      : Godot.VisualShaderGroup.VisualShaderGroup;
      From_Node : Integer;
      From_Port : Integer;
      To_Node   : Integer;
      To_Port   : Integer);

   --  Returns the list of connected nodes.
   --  Godot types: the result is Array[Dictionary].
   function Get_Node_Connections (Self : Godot.VisualShaderGroup.VisualShaderGroup) return Godot.GArray;

   --  Attaches the given node to the given frame.
   procedure Attach_Node_To_Frame
     (Self  : Godot.VisualShaderGroup.VisualShaderGroup;
      Id    : Integer;
      Frame : Integer);

   --  Detaches the given node from the frame it is attached to.
   procedure Detach_Node_From_Frame (Self : Godot.VisualShaderGroup.VisualShaderGroup; Id : Integer);

   --  Make Extended, an Ada type derived from VisualShaderGroup, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderGroup.VisualShaderGroup with private;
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
        (Extended, Name, "VisualShaderGroup", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.VisualShaderGroup;
