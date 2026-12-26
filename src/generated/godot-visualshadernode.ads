--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;

package Godot.VisualShaderNode is

   type VisualShaderNode is new Godot.Resource.Resource with null record;

   type PortType is
     (PORT_TYPE_SCALAR,
      PORT_TYPE_SCALAR_INT,
      PORT_TYPE_SCALAR_UINT,
      PORT_TYPE_VECTOR_2D,
      PORT_TYPE_VECTOR_3D,
      PORT_TYPE_VECTOR_4D,
      PORT_TYPE_BOOLEAN,
      PORT_TYPE_TRANSFORM,
      PORT_TYPE_SAMPLER,
      PORT_TYPE_MAX);
   for PortType use
     (PORT_TYPE_SCALAR => 0,
      PORT_TYPE_SCALAR_INT => 1,
      PORT_TYPE_SCALAR_UINT => 2,
      PORT_TYPE_VECTOR_2D => 3,
      PORT_TYPE_VECTOR_3D => 4,
      PORT_TYPE_VECTOR_4D => 5,
      PORT_TYPE_BOOLEAN => 6,
      PORT_TYPE_TRANSFORM => 7,
      PORT_TYPE_SAMPLER => 8,
      PORT_TYPE_MAX => 9);
   for PortType'Size use 64;

   function Get_Default_Input_Port
     (Self       : Godot.VisualShaderNode.VisualShaderNode;
      Type_Value : Godot.VisualShaderNode.PortType) return Integer;

   procedure Set_Output_Port_For_Preview (Self : Godot.VisualShaderNode.VisualShaderNode; Port : Integer);

   function Get_Output_Port_For_Preview (Self : Godot.VisualShaderNode.VisualShaderNode) return Integer;

   procedure Set_Input_Port_Default_Value
     (Self       : Godot.VisualShaderNode.VisualShaderNode;
      Port       : Integer;
      Value      : Godot.Variant;
      Prev_Value : Godot.Variant := Godot.NIL);

   function Get_Input_Port_Default_Value
     (Self : Godot.VisualShaderNode.VisualShaderNode;
      Port : Integer) return Godot.Variant;

   procedure Remove_Input_Port_Default_Value (Self : Godot.VisualShaderNode.VisualShaderNode; Port : Integer);

   procedure Clear_Default_Input_Values (Self : Godot.VisualShaderNode.VisualShaderNode);

   procedure Set_Default_Input_Values (Self : Godot.VisualShaderNode.VisualShaderNode; Values : Godot.GArray);

   function Get_Default_Input_Values (Self : Godot.VisualShaderNode.VisualShaderNode) return Godot.GArray;

   procedure Set_Frame (Self : Godot.VisualShaderNode.VisualShaderNode; Frame : Integer);

   function Get_Frame (Self : Godot.VisualShaderNode.VisualShaderNode) return Integer;

   --  Make Extended, an Ada type derived from VisualShaderNode, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNode.VisualShaderNode with private;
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

end Godot.VisualShaderNode;
