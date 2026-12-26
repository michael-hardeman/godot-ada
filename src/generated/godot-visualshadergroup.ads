--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Resource;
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

   function Get_Node_Connections (Self : Godot.VisualShaderGroup.VisualShaderGroup) return Godot.GArray;

   procedure Attach_Node_To_Frame
     (Self  : Godot.VisualShaderGroup.VisualShaderGroup;
      Id    : Integer;
      Frame : Integer);

   procedure Detach_Node_From_Frame (Self : Godot.VisualShaderGroup.VisualShaderGroup; Id : Integer);

   --  Make Extended, an Ada type derived from VisualShaderGroup, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderGroup.VisualShaderGroup with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.VisualShaderGroup;
