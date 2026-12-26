--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;
limited with Godot.RenderingDevice;

package Godot.RDPipelineDepthStencilState is

   type RDPipelineDepthStencilState is new Godot.RefCounted.RefCounted with null record;

   --  A new RDPipelineDepthStencilState, like RDPipelineDepthStencilState.new () in GDScript.
   function Create return RDPipelineDepthStencilState'Class;

   procedure Set_Enable_Depth_Test
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Boolean);

   function Get_Enable_Depth_Test
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Boolean;

   procedure Set_Enable_Depth_Write
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Boolean);

   function Get_Enable_Depth_Write
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Boolean;

   procedure Set_Depth_Compare_Operator
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Godot.RenderingDevice.CompareOperator);

   function Get_Depth_Compare_Operator
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState)
     return Godot.RenderingDevice.CompareOperator;

   procedure Set_Enable_Depth_Range
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Boolean);

   function Get_Enable_Depth_Range
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Boolean;

   procedure Set_Depth_Range_Min
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Float);

   function Get_Depth_Range_Min (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Float;

   procedure Set_Depth_Range_Max
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Float);

   function Get_Depth_Range_Max (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Float;

   procedure Set_Enable_Stencil
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Boolean);

   function Get_Enable_Stencil (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Boolean;

   procedure Set_Front_Op_Fail
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Godot.RenderingDevice.StencilOperation);

   function Get_Front_Op_Fail
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState)
     return Godot.RenderingDevice.StencilOperation;

   procedure Set_Front_Op_Pass
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Godot.RenderingDevice.StencilOperation);

   function Get_Front_Op_Pass
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState)
     return Godot.RenderingDevice.StencilOperation;

   procedure Set_Front_Op_Depth_Fail
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Godot.RenderingDevice.StencilOperation);

   function Get_Front_Op_Depth_Fail
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState)
     return Godot.RenderingDevice.StencilOperation;

   procedure Set_Front_Op_Compare
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Godot.RenderingDevice.CompareOperator);

   function Get_Front_Op_Compare
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState)
     return Godot.RenderingDevice.CompareOperator;

   procedure Set_Front_Op_Compare_Mask
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Interfaces.Unsigned_32);

   function Get_Front_Op_Compare_Mask
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Interfaces.Unsigned_32;

   procedure Set_Front_Op_Write_Mask
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Interfaces.Unsigned_32);

   function Get_Front_Op_Write_Mask
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Interfaces.Unsigned_32;

   procedure Set_Front_Op_Reference
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Interfaces.Unsigned_32);

   function Get_Front_Op_Reference
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Interfaces.Unsigned_32;

   procedure Set_Back_Op_Fail
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Godot.RenderingDevice.StencilOperation);

   function Get_Back_Op_Fail
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState)
     return Godot.RenderingDevice.StencilOperation;

   procedure Set_Back_Op_Pass
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Godot.RenderingDevice.StencilOperation);

   function Get_Back_Op_Pass
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState)
     return Godot.RenderingDevice.StencilOperation;

   procedure Set_Back_Op_Depth_Fail
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Godot.RenderingDevice.StencilOperation);

   function Get_Back_Op_Depth_Fail
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState)
     return Godot.RenderingDevice.StencilOperation;

   procedure Set_Back_Op_Compare
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Godot.RenderingDevice.CompareOperator);

   function Get_Back_Op_Compare
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState)
     return Godot.RenderingDevice.CompareOperator;

   procedure Set_Back_Op_Compare_Mask
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Interfaces.Unsigned_32);

   function Get_Back_Op_Compare_Mask
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Interfaces.Unsigned_32;

   procedure Set_Back_Op_Write_Mask
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Interfaces.Unsigned_32);

   function Get_Back_Op_Write_Mask
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Interfaces.Unsigned_32;

   procedure Set_Back_Op_Reference
     (Self     : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState;
      P_Member : Interfaces.Unsigned_32);

   function Get_Back_Op_Reference
     (Self : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState) return Interfaces.Unsigned_32;

   --  Make Extended, an Ada type derived from RDPipelineDepthStencilState, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.RDPipelineDepthStencilState;
