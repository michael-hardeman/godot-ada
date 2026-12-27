--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Shader;
with Godot.Signals;
limited with Godot.VisualShaderNode;

package Godot.VisualShader is

   --  A custom shader program with a visual editor.
   --
   --  This class provides a graph-like visual editor for creating a Shader. Although VisualShaders do not
   --  require coding, they share the same logic with script shaders. They use VisualShaderNodes that can be
   --  connected to each other to control the flow of the shader. The visual shader graph is converted to a
   --  script shader behind the scenes.
   type VisualShader is new Godot.Shader.Shader with null record;

   --  Indicates an invalid VisualShader node.
   NODE_ID_INVALID : constant := -1;
   --  Indicates an output node of VisualShader.
   NODE_ID_OUTPUT : constant := 0;

   type Type_Kind is
      --  A vertex shader, operating on vertices.
     (TYPE_VERTEX,
      --  A fragment shader, operating on fragments (pixels).
      TYPE_FRAGMENT,
      --  A shader for light calculations.
      TYPE_LIGHT,
      --  A function for the "start" stage of particle shader.
      TYPE_START,
      --  A function for the "process" stage of particle shader.
      TYPE_PROCESS,
      --  A function for the "collide" stage (particle collision handler) of particle shader.
      TYPE_COLLIDE,
      --  A function for the "start" stage of particle shader, with customized output.
      TYPE_START_CUSTOM,
      --  A function for the "process" stage of particle shader, with customized output.
      TYPE_PROCESS_CUSTOM,
      --  A shader for 3D environment's sky.
      TYPE_SKY,
      --  A compute shader that runs for each froxel of the volumetric fog map.
      TYPE_FOG,
      --  A shader used to process blit calls to a DrawableTexture.
      TYPE_TEXTURE_BLIT,
      --  Represents the size of the Type enum.
      TYPE_MAX);
   for Type_Kind use
     (TYPE_VERTEX => 0,
      TYPE_FRAGMENT => 1,
      TYPE_LIGHT => 2,
      TYPE_START => 3,
      TYPE_PROCESS => 4,
      TYPE_COLLIDE => 5,
      TYPE_START_CUSTOM => 6,
      TYPE_PROCESS_CUSTOM => 7,
      TYPE_SKY => 8,
      TYPE_FOG => 9,
      TYPE_TEXTURE_BLIT => 10,
      TYPE_MAX => 11);
   for Type_Kind'Size use 64;

   type VaryingMode is
      --  Varying is passed from Vertex function to Fragment and Light functions.
     (VARYING_MODE_VERTEX_TO_FRAG_LIGHT,
      --  Varying is passed from Fragment function to Light function.
      VARYING_MODE_FRAG_TO_LIGHT,
      --  Represents the size of the VaryingMode enum.
      VARYING_MODE_MAX);
   for VaryingMode use
     (VARYING_MODE_VERTEX_TO_FRAG_LIGHT => 0,
      VARYING_MODE_FRAG_TO_LIGHT => 1,
      VARYING_MODE_MAX => 2);
   for VaryingMode'Size use 64;

   type VaryingType is
      --  Varying is of type float.
     (VARYING_TYPE_FLOAT,
      --  Varying is of type int.
      VARYING_TYPE_INT,
      --  Varying is of type unsigned int.
      VARYING_TYPE_UINT,
      --  Varying is of type Vector2.
      VARYING_TYPE_VECTOR_2D,
      --  Varying is of type Vector3.
      VARYING_TYPE_VECTOR_3D,
      --  Varying is of type Vector4.
      VARYING_TYPE_VECTOR_4D,
      --  Varying is of type bool.
      VARYING_TYPE_BOOLEAN,
      --  Varying is of type Transform3D.
      VARYING_TYPE_TRANSFORM,
      --  Represents the size of the VaryingType enum.
      VARYING_TYPE_MAX);
   for VaryingType use
     (VARYING_TYPE_FLOAT => 0,
      VARYING_TYPE_INT => 1,
      VARYING_TYPE_UINT => 2,
      VARYING_TYPE_VECTOR_2D => 3,
      VARYING_TYPE_VECTOR_3D => 4,
      VARYING_TYPE_VECTOR_4D => 5,
      VARYING_TYPE_BOOLEAN => 6,
      VARYING_TYPE_TRANSFORM => 7,
      VARYING_TYPE_MAX => 8);
   for VaryingType'Size use 64;

   --  A new VisualShader, like VisualShader.new () in GDScript.
   function Create return VisualShader'Class;

   --  Sets the mode of this shader.
   procedure Set_Mode (Self : Godot.VisualShader.VisualShader; Mode_Value : Godot.Shader.Mode);

   --  Adds the specified Node to the shader.
   procedure Add_Node
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      Node       : Godot.VisualShaderNode.VisualShaderNode'Class;
      Position   : Godot.Vector2;
      Id         : Integer);

   --  Returns the shader node instance with specified Type_Value and Id.
   function Get_Node
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      Id         : Integer) return Godot.VisualShaderNode.VisualShaderNode'Class;

   --  Sets the position of the specified node.
   procedure Set_Node_Position
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      Id         : Integer;
      Position   : Godot.Vector2);

   --  Returns the position of the specified node within the shader graph.
   function Get_Node_Position
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      Id         : Integer) return Godot.Vector2;

   --  Returns the list of all nodes in the shader with the specified type.
   function Get_Node_List
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind) return Godot.PackedInt32Array;

   --  Returns next valid node ID that can be added to the shader graph.
   function Get_Valid_Node_Id
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind) return Integer;

   --  Removes the specified node from the shader.
   procedure Remove_Node
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      Id         : Integer);

   --  Replaces the specified node with a node of new class type.
   procedure Replace_Node
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      Id         : Integer;
      New_Class  : Godot.StringName);

   --  Returns true if the specified node and port connection exists.
   function Is_Node_Connection
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      From_Node  : Integer;
      From_Port  : Integer;
      To_Node    : Integer;
      To_Port    : Integer) return Boolean;

   --  Returns true if the specified nodes and ports can be connected together.
   function Can_Connect_Nodes
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      From_Node  : Integer;
      From_Port  : Integer;
      To_Node    : Integer;
      To_Port    : Integer) return Boolean;

   --  Connects the specified nodes and ports.
   function Connect_Nodes
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      From_Node  : Integer;
      From_Port  : Integer;
      To_Node    : Integer;
      To_Port    : Integer) return Godot.Global_Scope.Error;

   --  Connect_Nodes, raising Godot_Error unless the result is OK.
   procedure Connect_Nodes
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      From_Node  : Integer;
      From_Port  : Integer;
      To_Node    : Integer;
      To_Port    : Integer);

   --  Connects the specified nodes and ports.
   procedure Disconnect_Nodes
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      From_Node  : Integer;
      From_Port  : Integer;
      To_Node    : Integer;
      To_Port    : Integer);

   --  Connects the specified nodes and ports, even if they can't be connected. Such connection is invalid and
   --  will not function properly.
   procedure Connect_Nodes_Forced
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      From_Node  : Integer;
      From_Port  : Integer;
      To_Node    : Integer;
      To_Port    : Integer);

   --  Returns the list of connected nodes with the specified type.
   --  Godot types: the result is Array[Dictionary].
   function Get_Node_Connections
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind) return Godot.GArray;

   --  Attaches the given node to the given frame.
   procedure Attach_Node_To_Frame
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      Id         : Integer;
      Frame      : Integer);

   --  Detaches the given node from the frame it is attached to.
   procedure Detach_Node_From_Frame
     (Self       : Godot.VisualShader.VisualShader;
      Type_Value : Godot.VisualShader.Type_Kind;
      Id         : Integer);

   --  Adds a new varying value node to the shader.
   procedure Add_Varying
     (Self       : Godot.VisualShader.VisualShader;
      Name       : Godot.GString;
      Mode       : Godot.VisualShader.VaryingMode;
      Type_Value : Godot.VisualShader.VaryingType);

   --  Removes a varying value node with the given Name. Prints an error if a node with this name is not found.
   procedure Remove_Varying (Self : Godot.VisualShader.VisualShader; Name : Godot.GString);

   --  Returns true if the shader has a varying with the given Name.
   function Has_Varying (Self : Godot.VisualShader.VisualShader; Name : Godot.GString) return Boolean;

   --  Deprecated.
   procedure Set_Graph_Offset (Self : Godot.VisualShader.VisualShader; Offset : Godot.Vector2);

   --  Deprecated.
   function Get_Graph_Offset (Self : Godot.VisualShader.VisualShader) return Godot.Vector2;

   --  Make Extended, an Ada type derived from VisualShader, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShader.VisualShader with private;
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
        (Extended, Name, "VisualShader", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.VisualShader;
