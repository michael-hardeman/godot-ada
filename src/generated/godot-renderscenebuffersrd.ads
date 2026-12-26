--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderSceneBuffers;
with Interfaces;
limited with Godot.RDTextureFormat;
limited with Godot.RDTextureView;
limited with Godot.RenderingDevice;
limited with Godot.RenderingServer;

package Godot.RenderSceneBuffersRD is

   type RenderSceneBuffersRD is new Godot.RenderSceneBuffers.RenderSceneBuffers with null record;

   --  A new RenderSceneBuffersRD, like RenderSceneBuffersRD.new () in GDScript.
   function Create return RenderSceneBuffersRD'Class;

   function Has_Texture
     (Self    : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context : Godot.StringName;
      Name    : Godot.StringName) return Boolean;

   function Create_Texture
     (Self            : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context         : Godot.StringName;
      Name            : Godot.StringName;
      Data_Format     : Godot.RenderingDevice.DataFormat;
      Usage_Bits      : Interfaces.Unsigned_32;
      Texture_Samples : Godot.RenderingDevice.TextureSamples;
      Size            : Godot.Vector2i;
      Layers          : Interfaces.Unsigned_32;
      Mipmaps         : Interfaces.Unsigned_32;
      Unique          : Boolean;
      Discardable     : Boolean) return Godot.RID;

   function Create_Texture_From_Format
     (Self    : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context : Godot.StringName;
      Name    : Godot.StringName;
      Format  : Godot.RDTextureFormat.RDTextureFormat'Class;
      View    : Godot.RDTextureView.RDTextureView'Class;
      Unique  : Boolean) return Godot.RID;

   function Create_Texture_View
     (Self      : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context   : Godot.StringName;
      Name      : Godot.StringName;
      View_Name : Godot.StringName;
      View      : Godot.RDTextureView.RDTextureView'Class) return Godot.RID;

   function Get_Texture
     (Self    : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context : Godot.StringName;
      Name    : Godot.StringName) return Godot.RID;

   function Get_Texture_Format
     (Self    : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context : Godot.StringName;
      Name    : Godot.StringName) return Godot.RDTextureFormat.RDTextureFormat'Class;

   function Get_Texture_Slice
     (Self    : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context : Godot.StringName;
      Name    : Godot.StringName;
      Layer   : Interfaces.Unsigned_32;
      Mipmap  : Interfaces.Unsigned_32;
      Layers  : Interfaces.Unsigned_32;
      Mipmaps : Interfaces.Unsigned_32) return Godot.RID;

   function Get_Texture_Slice_View
     (Self    : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context : Godot.StringName;
      Name    : Godot.StringName;
      Layer   : Interfaces.Unsigned_32;
      Mipmap  : Interfaces.Unsigned_32;
      Layers  : Interfaces.Unsigned_32;
      Mipmaps : Interfaces.Unsigned_32;
      View    : Godot.RDTextureView.RDTextureView'Class) return Godot.RID;

   function Get_Texture_Slice_Size
     (Self    : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context : Godot.StringName;
      Name    : Godot.StringName;
      Mipmap  : Interfaces.Unsigned_32) return Godot.Vector2i;

   procedure Clear_Context (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD; Context : Godot.StringName);

   function Get_Color_Texture
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Msaa : Boolean := False) return Godot.RID;

   function Get_Color_Layer
     (Self  : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Layer : Interfaces.Unsigned_32;
      Msaa  : Boolean := False) return Godot.RID;

   function Get_Depth_Texture
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Msaa : Boolean := False) return Godot.RID;

   function Get_Depth_Layer
     (Self  : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Layer : Interfaces.Unsigned_32;
      Msaa  : Boolean := False) return Godot.RID;

   function Get_Velocity_Texture
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Msaa : Boolean := False) return Godot.RID;

   function Get_Velocity_Layer
     (Self  : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Layer : Interfaces.Unsigned_32;
      Msaa  : Boolean := False) return Godot.RID;

   function Get_Render_Target (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.RID;

   function Get_View_Count (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Interfaces.Unsigned_32;

   function Get_Internal_Size (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.Vector2i;

   function Get_Target_Size (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.Vector2i;

   function Get_Scaling_3d_Mode
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.RenderingServer.ViewportScaling3DMode;

   function Get_Fsr_Sharpness (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Float;

   function Get_Msaa_3d
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.RenderingServer.ViewportMSAA;

   function Get_Texture_Samples
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.RenderingDevice.TextureSamples;

   function Get_Screen_Space_Aa
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.RenderingServer.ViewportScreenSpaceAA;

   function Get_Use_Taa (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Boolean;

   function Get_Use_Debanding (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Boolean;

   --  Make Extended, an Ada type derived from RenderSceneBuffersRD, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RenderSceneBuffersRD.RenderSceneBuffersRD with private;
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

end Godot.RenderSceneBuffersRD;
