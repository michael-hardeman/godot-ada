--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Resource;
with Godot.Signals;
limited with Godot.VisualShaderNode;

package Godot.VisualShaderGroup is

   type VisualShaderGroup is new Godot.Resource.Resource with null record;

   --  A new VisualShaderGroup, like VisualShaderGroup.new () in GDScript.
   function Create return VisualShaderGroup'Class;

   procedure Set_Group_Name (Self : Godot.VisualShaderGroup.VisualShaderGroup; Name : Godot.GString);

   function Get_Group_Name (Self : Godot.VisualShaderGroup.VisualShaderGroup) return Godot.GString;

   function Insert_Input_Port
     (Self       : Godot.VisualShaderGroup.VisualShaderGroup;
      Id         : Integer;
      Type_Value : Godot.VisualShaderNode.PortType;
      Name       : Godot.GString) return Godot.GString;

   procedure Remove_Input_Port (Self : Godot.VisualShaderGroup.VisualShaderGroup; Id : Integer);

   procedure Move_Input_Port
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      From : Integer;
      To   : Integer);

   procedure Set_Input_Port_Name
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      Id   : Integer;
      Name : Godot.GString);

   procedure Set_Input_Port_Type
     (Self       : Godot.VisualShaderGroup.VisualShaderGroup;
      Id         : Integer;
      Type_Value : Godot.VisualShaderNode.PortType);

   procedure Set_Input_Port_Count (Self : Godot.VisualShaderGroup.VisualShaderGroup; Count : Integer);

   function Get_Input_Port_Count (Self : Godot.VisualShaderGroup.VisualShaderGroup) return Integer;

   function Get_Input_Port_Name (Self : Godot.VisualShaderGroup.VisualShaderGroup; Id : Integer) return Godot.GString;

   function Get_Input_Port_Type
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      Id   : Integer) return Godot.VisualShaderNode.PortType;

   function Insert_Output_Port
     (Self       : Godot.VisualShaderGroup.VisualShaderGroup;
      Id         : Integer;
      Type_Value : Godot.VisualShaderNode.PortType;
      Name       : Godot.GString) return Godot.GString;

   procedure Remove_Output_Port (Self : Godot.VisualShaderGroup.VisualShaderGroup; Id : Integer);

   procedure Move_Output_Port
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      From : Integer;
      To   : Integer);

   procedure Set_Output_Port_Name
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      Id   : Integer;
      Name : Godot.GString);

   procedure Set_Output_Port_Type
     (Self       : Godot.VisualShaderGroup.VisualShaderGroup;
      Id         : Integer;
      Type_Value : Godot.VisualShaderNode.PortType);

   procedure Set_Output_Port_Count (Self : Godot.VisualShaderGroup.VisualShaderGroup; Count : Integer);

   function Get_Output_Port_Count (Self : Godot.VisualShaderGroup.VisualShaderGroup) return Integer;

   function Get_Output_Port_Name
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      Id   : Integer) return Godot.GString;

   function Get_Output_Port_Type
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      Id   : Integer) return Godot.VisualShaderNode.PortType;

   procedure Add_Node
     (Self     : Godot.VisualShaderGroup.VisualShaderGroup;
      Node     : Godot.VisualShaderNode.VisualShaderNode'Class;
      Position : Godot.Vector2;
      Id       : Integer);

   function Get_Node
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      Id   : Integer) return Godot.VisualShaderNode.VisualShaderNode'Class;

   procedure Set_Node_Position
     (Self     : Godot.VisualShaderGroup.VisualShaderGroup;
      Id       : Integer;
      Position : Godot.Vector2);

   function Get_Node_Position (Self : Godot.VisualShaderGroup.VisualShaderGroup; Id : Integer) return Godot.Vector2;

   function Get_Node_List (Self : Godot.VisualShaderGroup.VisualShaderGroup) return Godot.PackedInt32Array;

   function Get_Valid_Node_Id (Self : Godot.VisualShaderGroup.VisualShaderGroup) return Integer;

   procedure Remove_Node (Self : Godot.VisualShaderGroup.VisualShaderGroup; Id : Integer);

   procedure Replace_Node
     (Self      : Godot.VisualShaderGroup.VisualShaderGroup;
      Id        : Integer;
      New_Class : Godot.StringName);

   function Is_Node_Connection
     (Self      : Godot.VisualShaderGroup.VisualShaderGroup;
      From_Node : Integer;
      From_Port : Integer;
      To_Node   : Integer;
      To_Port   : Integer) return Boolean;

   function Can_Connect_Nodes
     (Self      : Godot.VisualShaderGroup.VisualShaderGroup;
      From_Node : Integer;
      From_Port : Integer;
      To_Node   : Integer;
      To_Port   : Integer) return Boolean;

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

   procedure Disconnect_Nodes
     (Self      : Godot.VisualShaderGroup.VisualShaderGroup;
      From_Node : Integer;
      From_Port : Integer;
      To_Node   : Integer;
      To_Port   : Integer);

   procedure Connect_Nodes_Forced
     (Self      : Godot.VisualShaderGroup.VisualShaderGroup;
      From_Node : Integer;
      From_Port : Integer;
      To_Node   : Integer;
      To_Port   : Integer);

   --  Godot types: the result is Array[Dictionary].
   function Get_Node_Connections (Self : Godot.VisualShaderGroup.VisualShaderGroup) return Godot.GArray;

   procedure Attach_Node_To_Frame
     (Self  : Godot.VisualShaderGroup.VisualShaderGroup;
      Id    : Integer;
      Frame : Integer);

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
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.VisualShaderGroup;
