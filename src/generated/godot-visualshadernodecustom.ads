--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.VisualShaderNode;
limited with Godot.Shader;
limited with Godot.VisualShader;

package Godot.VisualShaderNodeCustom is

   --  Virtual class to define custom VisualShaderNodes for use in the Visual Shader Editor.
   --
   --  By inheriting this class you can create a custom VisualShader script addon which will be automatically
   --  added to the Visual Shader Editor. The VisualShaderNode's behavior is defined by overriding the provided
   --  virtual methods.
   --  In order for the node to be registered as an editor addon, you must use the @tool annotation and provide a
   --  class_name for your custom script. For example:
   --
   --    @tool
   --    extends VisualShaderNodeCustom
   --    class_name VisualShaderNodeNoise
   type VisualShaderNodeCustom is new Godot.VisualShaderNode.VisualShaderNode with null record;

   --  A new VisualShaderNodeCustom, like VisualShaderNodeCustom.new () in GDScript.
   function Create return VisualShaderNodeCustom'Class;

   --  Returns the selected index of the drop-down list option within a graph. You may use this function to
   --  define the specific behavior in the Get_Code or Get_Global_Code.
   function Get_Option_Index
     (Self   : Godot.VisualShaderNodeCustom.VisualShaderNodeCustom;
      Option : Integer) return Integer;

   --  Make Extended, an Ada type derived from VisualShaderNodeCustom, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeCustom.VisualShaderNodeCustom with private;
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
      --  Override this method to define the name of the associated custom node in the Visual Shader Editor's
      --  members dialog and graph.
      --  Defining this method is optional, but recommended. If not overridden, the node will be named as
      --  "Unnamed".
      Get_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Override this method to define the description of the associated custom node in the Visual Shader
      --  Editor's members dialog.
      --  Defining this method is optional.
      Get_Description :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Override this method to define the path to the associated custom node in the Visual Shader Editor's
      --  members dialog. The path may look like "MyGame/MyFunctions/Noise".
      --  Defining this method is optional. If not overridden, the node will be filed under the "Addons"
      --  category.
      Get_Category :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Override this method to define the return icon of the associated custom node in the Visual Shader
      --  Editor's members dialog.
      --  Defining this method is optional. If not overridden, no return icon is shown.
      Get_Return_Icon_Type :
        access function
          (Self : in out Extended)
          return Godot.VisualShaderNode.PortType := null;
      --  Override this method to define the number of input ports of the associated custom node.
      --  Defining this method is required. If not overridden, the node has no input ports.
      Get_Input_Port_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Override this method to define the returned type of each input port of the associated custom node.
      --  Defining this method is optional, but recommended. If not overridden, input ports will return the
      --  VisualShaderNode.PORT_TYPE_SCALAR type.
      Get_Input_Port_Type :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.VisualShaderNode.PortType := null;
      --  Override this method to define the names of input ports of the associated custom node. The names are
      --  used both for the input slots in the editor and as identifiers in the shader code, and are passed in
      --  the input_vars array in Get_Code.
      --  Defining this method is optional, but recommended. If not overridden, input ports are named as "in"
      --  + str(port).
      Get_Input_Port_Name :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.GString := null;
      --  Override this method to define the default value for the specified input port. Prefer use this over
      --  VisualShaderNode.Set_Input_Port_Default_Value.
      --  Defining this method is required. If not overridden, the node has no default values for their input
      --  ports.
      Get_Input_Port_Default_Value :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.Variant := null;
      --  Override this method to define the input port which should be connected by default when this node is
      --  created as a result of dragging a connection from an existing node to the empty space on the graph.
      --  Defining this method is optional. If not overridden, the connection will be created to the first
      --  valid port.
      Get_Default_Input_Port :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.VisualShaderNode.PortType)
          return Integer := null;
      --  Override this method to define the number of output ports of the associated custom node.
      --  Defining this method is required. If not overridden, the node has no output ports.
      Get_Output_Port_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Override this method to define the returned type of each output port of the associated custom node.
      --  Defining this method is optional, but recommended. If not overridden, output ports will return the
      --  VisualShaderNode.PORT_TYPE_SCALAR type.
      Get_Output_Port_Type :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.VisualShaderNode.PortType := null;
      --  Override this method to define the names of output ports of the associated custom node. The names
      --  are used both for the output slots in the editor and as identifiers in the shader code, and are
      --  passed in the output_vars array in Get_Code.
      --  Defining this method is optional, but recommended. If not overridden, output ports are named as
      --  "out" + str(port).
      Get_Output_Port_Name :
        access function
          (Self : in out Extended;
           Port : Integer)
          return Godot.GString := null;
      --  Override this method to define the number of the properties.
      --  Defining this method is optional.
      Get_Property_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Override this method to define the names of the property of the associated custom node.
      --  Defining this method is optional.
      Get_Property_Name :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GString := null;
      --  Override this method to define the default index of the property of the associated custom node.
      --  Defining this method is optional.
      Get_Property_Default_Index :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := null;
      --  Override this method to define the options inside the drop-down list property of the associated
      --  custom node.
      --  Defining this method is optional.
      Get_Property_Options :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.PackedStringArray := null;
      --  Override this method to define the actual shader code of the associated custom node. The shader code
      --  should be returned as a string, which can have multiple lines (the """ multiline string construct
      --  can be used for convenience).
      --  The Input_Vars and Output_Vars arrays contain the string names of the various input and output
      --  variables, as defined by _get_input_* and _get_output_* virtual methods in this class.
      --  The output ports can be assigned values in the shader code. For example, return output_vars[0] + " =
      --  " + input_vars[0] + ";".
      --  You can customize the generated code based on the shader Mode and/or Type_Value.
      --  Defining this method is required.
      Get_Code :
        access function
          (Self        : in out Extended;
           Input_Vars  : Godot.GArray;
           Output_Vars : Godot.GArray;
           Mode_Value  : Godot.Shader.Mode;
           Type_Value  : Godot.VisualShader.Type_Kind)
          return Godot.GString := null;
      --  Override this method to add a shader code to the beginning of each shader function (once). The
      --  shader code should be returned as a string, which can have multiple lines (the """ multiline string
      --  construct can be used for convenience).
      --  If there are multiple custom nodes of different types which use this feature the order of each
      --  insertion is undefined.
      --  You can customize the generated code based on the shader Mode and/or Type_Value.
      --  Defining this method is optional.
      Get_Func_Code :
        access function
          (Self       : in out Extended;
           Mode_Value : Godot.Shader.Mode;
           Type_Value : Godot.VisualShader.Type_Kind)
          return Godot.GString := null;
      --  Override this method to add shader code on top of the global shader, to define your own standard
      --  library of reusable methods, varyings, constants, uniforms, etc. The shader code should be returned
      --  as a string, which can have multiple lines (the """ multiline string construct can be used for
      --  convenience).
      --  Be careful with this functionality as it can cause name conflicts with other custom nodes, so be
      --  sure to give the defined entities unique names.
      --  You can customize the generated code based on the shader Mode.
      --  Defining this method is optional.
      Get_Global_Code :
        access function
          (Self       : in out Extended;
           Mode_Value : Godot.Shader.Mode)
          return Godot.GString := null;
      --  Override this method to enable the high-end mark in the Visual Shader Editor's members dialog. This
      --  should return true for nodes that only work when using the Forward+ and Mobile renderers.
      --  Defining this method is optional. If not overridden, it's false, which indicates this node works
      --  with all renderers (including Compatibility).
      Is_Highend :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Override this method to prevent the node to be visible in the member dialog for the certain Mode
      --  and/or Type_Value.
      --  Defining this method is optional. If not overridden, it's true.
      Is_Available :
        access function
          (Self       : in out Extended;
           Mode_Value : Godot.Shader.Mode;
           Type_Value : Godot.VisualShader.Type_Kind)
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
        (Extended, Name, "VisualShaderNodeCustom", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.VisualShaderNodeCustom;
