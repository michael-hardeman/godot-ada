--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
limited with Godot.RenderingDevice;

package Godot.RDPipelineColorBlendStateAttachment is

   type RDPipelineColorBlendStateAttachment is new Godot.RefCounted.RefCounted with null record;

   --  A new RDPipelineColorBlendStateAttachment, like RDPipelineColorBlendStateAttachment.new () in GDScript.
   function Create return RDPipelineColorBlendStateAttachment'Class;

   procedure Set_As_Mix (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment);

   procedure Set_Enable_Blend
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Boolean);

   function Get_Enable_Blend
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment) return Boolean;

   procedure Set_Src_Color_Blend_Factor
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Godot.RenderingDevice.BlendFactor);

   function Get_Src_Color_Blend_Factor
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment)
     return Godot.RenderingDevice.BlendFactor;

   procedure Set_Dst_Color_Blend_Factor
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Godot.RenderingDevice.BlendFactor);

   function Get_Dst_Color_Blend_Factor
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment)
     return Godot.RenderingDevice.BlendFactor;

   procedure Set_Color_Blend_Op
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Godot.RenderingDevice.BlendOperation);

   function Get_Color_Blend_Op
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment)
     return Godot.RenderingDevice.BlendOperation;

   procedure Set_Src_Alpha_Blend_Factor
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Godot.RenderingDevice.BlendFactor);

   function Get_Src_Alpha_Blend_Factor
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment)
     return Godot.RenderingDevice.BlendFactor;

   procedure Set_Dst_Alpha_Blend_Factor
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Godot.RenderingDevice.BlendFactor);

   function Get_Dst_Alpha_Blend_Factor
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment)
     return Godot.RenderingDevice.BlendFactor;

   procedure Set_Alpha_Blend_Op
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Godot.RenderingDevice.BlendOperation);

   function Get_Alpha_Blend_Op
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment)
     return Godot.RenderingDevice.BlendOperation;

   procedure Set_Write_R
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Boolean);

   function Get_Write_R
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment) return Boolean;

   procedure Set_Write_G
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Boolean);

   function Get_Write_G
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment) return Boolean;

   procedure Set_Write_B
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Boolean);

   function Get_Write_B
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment) return Boolean;

   procedure Set_Write_A
     (Self     : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment;
      P_Member : Boolean);

   function Get_Write_A
     (Self : Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment) return Boolean;

   --  Make Extended, an Ada type derived from RDPipelineColorBlendStateAttachment, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RDPipelineColorBlendStateAttachment.RDPipelineColorBlendStateAttachment with private;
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

end Godot.RDPipelineColorBlendStateAttachment;
