--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
limited with Godot.RenderingDevice;

package Godot.RDSamplerState is

   type RDSamplerState is new Godot.RefCounted.RefCounted with null record;

   --  A new RDSamplerState, like RDSamplerState.new () in GDScript.
   function Create return RDSamplerState'Class;

   procedure Set_Mag_Filter
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.SamplerFilter);

   function Get_Mag_Filter (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.SamplerFilter;

   procedure Set_Min_Filter
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.SamplerFilter);

   function Get_Min_Filter (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.SamplerFilter;

   procedure Set_Mip_Filter
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.SamplerFilter);

   function Get_Mip_Filter (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.SamplerFilter;

   procedure Set_Repeat_U
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.SamplerRepeatMode);

   function Get_Repeat_U (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.SamplerRepeatMode;

   procedure Set_Repeat_V
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.SamplerRepeatMode);

   function Get_Repeat_V (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.SamplerRepeatMode;

   procedure Set_Repeat_W
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.SamplerRepeatMode);

   function Get_Repeat_W (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.SamplerRepeatMode;

   procedure Set_Lod_Bias (Self : Godot.RDSamplerState.RDSamplerState; P_Member : Float);

   function Get_Lod_Bias (Self : Godot.RDSamplerState.RDSamplerState) return Float;

   procedure Set_Use_Anisotropy (Self : Godot.RDSamplerState.RDSamplerState; P_Member : Boolean);

   function Get_Use_Anisotropy (Self : Godot.RDSamplerState.RDSamplerState) return Boolean;

   procedure Set_Anisotropy_Max (Self : Godot.RDSamplerState.RDSamplerState; P_Member : Float);

   function Get_Anisotropy_Max (Self : Godot.RDSamplerState.RDSamplerState) return Float;

   procedure Set_Enable_Compare (Self : Godot.RDSamplerState.RDSamplerState; P_Member : Boolean);

   function Get_Enable_Compare (Self : Godot.RDSamplerState.RDSamplerState) return Boolean;

   procedure Set_Compare_Op
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.CompareOperator);

   function Get_Compare_Op (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.CompareOperator;

   procedure Set_Min_Lod (Self : Godot.RDSamplerState.RDSamplerState; P_Member : Float);

   function Get_Min_Lod (Self : Godot.RDSamplerState.RDSamplerState) return Float;

   procedure Set_Max_Lod (Self : Godot.RDSamplerState.RDSamplerState; P_Member : Float);

   function Get_Max_Lod (Self : Godot.RDSamplerState.RDSamplerState) return Float;

   procedure Set_Border_Color
     (Self     : Godot.RDSamplerState.RDSamplerState;
      P_Member : Godot.RenderingDevice.SamplerBorderColor);

   function Get_Border_Color
     (Self : Godot.RDSamplerState.RDSamplerState) return Godot.RenderingDevice.SamplerBorderColor;

   procedure Set_Unnormalized_Uvw (Self : Godot.RDSamplerState.RDSamplerState; P_Member : Boolean);

   function Get_Unnormalized_Uvw (Self : Godot.RDSamplerState.RDSamplerState) return Boolean;

   --  Make Extended, an Ada type derived from RDSamplerState, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RDSamplerState.RDSamplerState with private;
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

end Godot.RDSamplerState;
