--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;
limited with Godot.RenderingServer;

package Godot.RenderSceneBuffersConfiguration is

   type RenderSceneBuffersConfiguration is new Godot.RefCounted.RefCounted with null record;

   --  A new RenderSceneBuffersConfiguration, like RenderSceneBuffersConfiguration.new () in GDScript.
   function Create return RenderSceneBuffersConfiguration'Class;

   function Get_Render_Target
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration) return Godot.RID;

   procedure Set_Render_Target
     (Self          : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Render_Target : Godot.RID);

   function Get_Internal_Size
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration) return Godot.Vector2i;

   procedure Set_Internal_Size
     (Self          : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Internal_Size : Godot.Vector2i);

   function Get_Target_Size
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration) return Godot.Vector2i;

   procedure Set_Target_Size
     (Self        : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Target_Size : Godot.Vector2i);

   function Get_View_Count
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration) return Interfaces.Unsigned_32;

   procedure Set_View_Count
     (Self       : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      View_Count : Interfaces.Unsigned_32);

   function Get_Scaling_3d_Mode
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration)
     return Godot.RenderingServer.ViewportScaling3DMode;

   procedure Set_Scaling_3d_Mode
     (Self            : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Scaling_3d_Mode : Godot.RenderingServer.ViewportScaling3DMode);

   function Get_Msaa_3d
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration)
     return Godot.RenderingServer.ViewportMSAA;

   procedure Set_Msaa_3d
     (Self    : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Msaa_3d : Godot.RenderingServer.ViewportMSAA);

   function Get_Screen_Space_Aa
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration)
     return Godot.RenderingServer.ViewportScreenSpaceAA;

   procedure Set_Screen_Space_Aa
     (Self            : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Screen_Space_Aa : Godot.RenderingServer.ViewportScreenSpaceAA);

   function Get_Fsr_Sharpness
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration) return Float;

   procedure Set_Fsr_Sharpness
     (Self          : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Fsr_Sharpness : Float);

   function Get_Texture_Mipmap_Bias
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration) return Float;

   procedure Set_Texture_Mipmap_Bias
     (Self                : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Texture_Mipmap_Bias : Float);

   function Get_Anisotropic_Filtering_Level
     (Self : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration)
     return Godot.RenderingServer.ViewportAnisotropicFiltering;

   procedure Set_Anisotropic_Filtering_Level
     (Self                        : Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration;
      Anisotropic_Filtering_Level : Godot.RenderingServer.ViewportAnisotropicFiltering);

   --  Make Extended, an Ada type derived from RenderSceneBuffersConfiguration, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RenderSceneBuffersConfiguration.RenderSceneBuffersConfiguration with private;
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

end Godot.RenderSceneBuffersConfiguration;
