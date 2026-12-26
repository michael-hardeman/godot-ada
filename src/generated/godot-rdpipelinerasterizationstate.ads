--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;
limited with Godot.RenderingDevice;

package Godot.RDPipelineRasterizationState is

   type RDPipelineRasterizationState is new Godot.RefCounted.RefCounted with null record;

   --  A new RDPipelineRasterizationState, like RDPipelineRasterizationState.new () in GDScript.
   function Create return RDPipelineRasterizationState'Class;

   procedure Set_Enable_Depth_Clamp
     (Self     : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState;
      P_Member : Boolean);

   function Get_Enable_Depth_Clamp
     (Self : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState) return Boolean;

   procedure Set_Discard_Primitives
     (Self     : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState;
      P_Member : Boolean);

   function Get_Discard_Primitives
     (Self : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState) return Boolean;

   procedure Set_Wireframe
     (Self     : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState;
      P_Member : Boolean);

   function Get_Wireframe (Self : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState) return Boolean;

   procedure Set_Cull_Mode
     (Self     : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState;
      P_Member : Godot.RenderingDevice.PolygonCullMode);

   function Get_Cull_Mode
     (Self : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState)
     return Godot.RenderingDevice.PolygonCullMode;

   procedure Set_Front_Face
     (Self     : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState;
      P_Member : Godot.RenderingDevice.PolygonFrontFace);

   function Get_Front_Face
     (Self : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState)
     return Godot.RenderingDevice.PolygonFrontFace;

   procedure Set_Depth_Bias_Enabled
     (Self     : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState;
      P_Member : Boolean);

   function Get_Depth_Bias_Enabled
     (Self : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState) return Boolean;

   procedure Set_Depth_Bias_Constant_Factor
     (Self     : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState;
      P_Member : Float);

   function Get_Depth_Bias_Constant_Factor
     (Self : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState) return Float;

   procedure Set_Depth_Bias_Clamp
     (Self     : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState;
      P_Member : Float);

   function Get_Depth_Bias_Clamp
     (Self : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState) return Float;

   procedure Set_Depth_Bias_Slope_Factor
     (Self     : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState;
      P_Member : Float);

   function Get_Depth_Bias_Slope_Factor
     (Self : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState) return Float;

   procedure Set_Line_Width
     (Self     : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState;
      P_Member : Float);

   function Get_Line_Width (Self : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState) return Float;

   procedure Set_Patch_Control_Points
     (Self     : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState;
      P_Member : Interfaces.Unsigned_32);

   function Get_Patch_Control_Points
     (Self : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState) return Interfaces.Unsigned_32;

   --  Make Extended, an Ada type derived from RDPipelineRasterizationState, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RDPipelineRasterizationState.RDPipelineRasterizationState with private;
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

end Godot.RDPipelineRasterizationState;
