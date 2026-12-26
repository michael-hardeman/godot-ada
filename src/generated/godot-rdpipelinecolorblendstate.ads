--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
limited with Godot.RenderingDevice;

package Godot.RDPipelineColorBlendState is

   type RDPipelineColorBlendState is new Godot.RefCounted.RefCounted with null record;

   --  A new RDPipelineColorBlendState, like RDPipelineColorBlendState.new () in GDScript.
   function Create return RDPipelineColorBlendState'Class;

   procedure Set_Enable_Logic_Op
     (Self     : Godot.RDPipelineColorBlendState.RDPipelineColorBlendState;
      P_Member : Boolean);

   function Get_Enable_Logic_Op (Self : Godot.RDPipelineColorBlendState.RDPipelineColorBlendState) return Boolean;

   procedure Set_Logic_Op
     (Self     : Godot.RDPipelineColorBlendState.RDPipelineColorBlendState;
      P_Member : Godot.RenderingDevice.LogicOperation);

   function Get_Logic_Op
     (Self : Godot.RDPipelineColorBlendState.RDPipelineColorBlendState) return Godot.RenderingDevice.LogicOperation;

   procedure Set_Blend_Constant
     (Self     : Godot.RDPipelineColorBlendState.RDPipelineColorBlendState;
      P_Member : Godot.Color);

   function Get_Blend_Constant (Self : Godot.RDPipelineColorBlendState.RDPipelineColorBlendState) return Godot.Color;

   procedure Set_Attachments
     (Self        : Godot.RDPipelineColorBlendState.RDPipelineColorBlendState;
      Attachments : Godot.GArray);

   function Get_Attachments (Self : Godot.RDPipelineColorBlendState.RDPipelineColorBlendState) return Godot.GArray;

   --  Make Extended, an Ada type derived from RDPipelineColorBlendState, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RDPipelineColorBlendState.RDPipelineColorBlendState with private;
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

end Godot.RDPipelineColorBlendState;
