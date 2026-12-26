--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
limited with Godot.RenderingDevice;

package Godot.RDPipelineMultisampleState is

   type RDPipelineMultisampleState is new Godot.RefCounted.RefCounted with null record;

   --  A new RDPipelineMultisampleState, like RDPipelineMultisampleState.new () in GDScript.
   function Create return RDPipelineMultisampleState'Class;

   procedure Set_Sample_Count
     (Self     : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState;
      P_Member : Godot.RenderingDevice.TextureSamples);

   function Get_Sample_Count
     (Self : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState) return Godot.RenderingDevice.TextureSamples;

   procedure Set_Enable_Sample_Shading
     (Self     : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState;
      P_Member : Boolean);

   function Get_Enable_Sample_Shading
     (Self : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState) return Boolean;

   procedure Set_Min_Sample_Shading
     (Self     : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState;
      P_Member : Float);

   function Get_Min_Sample_Shading (Self : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState) return Float;

   procedure Set_Enable_Alpha_To_Coverage
     (Self     : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState;
      P_Member : Boolean);

   function Get_Enable_Alpha_To_Coverage
     (Self : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState) return Boolean;

   procedure Set_Enable_Alpha_To_One
     (Self     : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState;
      P_Member : Boolean);

   function Get_Enable_Alpha_To_One
     (Self : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState) return Boolean;

   procedure Set_Sample_Masks
     (Self  : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState;
      Masks : Godot.GArray);

   function Get_Sample_Masks (Self : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState) return Godot.GArray;

   --  Make Extended, an Ada type derived from RDPipelineMultisampleState, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RDPipelineMultisampleState.RDPipelineMultisampleState with private;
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

end Godot.RDPipelineMultisampleState;
