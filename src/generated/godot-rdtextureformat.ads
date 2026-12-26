--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;
limited with Godot.RenderingDevice;

package Godot.RDTextureFormat is

   type RDTextureFormat is new Godot.RefCounted.RefCounted with null record;

   --  A new RDTextureFormat, like RDTextureFormat.new () in GDScript.
   function Create return RDTextureFormat'Class;

   procedure Set_Format (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Godot.RenderingDevice.DataFormat);

   function Get_Format (Self : Godot.RDTextureFormat.RDTextureFormat) return Godot.RenderingDevice.DataFormat;

   procedure Set_Width (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Interfaces.Unsigned_32);

   function Get_Width (Self : Godot.RDTextureFormat.RDTextureFormat) return Interfaces.Unsigned_32;

   procedure Set_Height (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Interfaces.Unsigned_32);

   function Get_Height (Self : Godot.RDTextureFormat.RDTextureFormat) return Interfaces.Unsigned_32;

   procedure Set_Depth (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Interfaces.Unsigned_32);

   function Get_Depth (Self : Godot.RDTextureFormat.RDTextureFormat) return Interfaces.Unsigned_32;

   procedure Set_Array_Layers (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Interfaces.Unsigned_32);

   function Get_Array_Layers (Self : Godot.RDTextureFormat.RDTextureFormat) return Interfaces.Unsigned_32;

   procedure Set_Mipmaps (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Interfaces.Unsigned_32);

   function Get_Mipmaps (Self : Godot.RDTextureFormat.RDTextureFormat) return Interfaces.Unsigned_32;

   procedure Set_Texture_Type
     (Self     : Godot.RDTextureFormat.RDTextureFormat;
      P_Member : Godot.RenderingDevice.TextureType);

   function Get_Texture_Type (Self : Godot.RDTextureFormat.RDTextureFormat) return Godot.RenderingDevice.TextureType;

   procedure Set_Samples
     (Self     : Godot.RDTextureFormat.RDTextureFormat;
      P_Member : Godot.RenderingDevice.TextureSamples);

   function Get_Samples (Self : Godot.RDTextureFormat.RDTextureFormat) return Godot.RenderingDevice.TextureSamples;

   procedure Set_Usage_Bits
     (Self     : Godot.RDTextureFormat.RDTextureFormat;
      P_Member : Godot.RenderingDevice.TextureUsageBits);

   function Get_Usage_Bits
     (Self : Godot.RDTextureFormat.RDTextureFormat) return Godot.RenderingDevice.TextureUsageBits;

   procedure Set_Is_Resolve_Buffer (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Boolean);

   function Get_Is_Resolve_Buffer (Self : Godot.RDTextureFormat.RDTextureFormat) return Boolean;

   procedure Set_Is_Discardable (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Boolean);

   function Get_Is_Discardable (Self : Godot.RDTextureFormat.RDTextureFormat) return Boolean;

   procedure Add_Shareable_Format
     (Self   : Godot.RDTextureFormat.RDTextureFormat;
      Format : Godot.RenderingDevice.DataFormat);

   procedure Remove_Shareable_Format
     (Self   : Godot.RDTextureFormat.RDTextureFormat;
      Format : Godot.RenderingDevice.DataFormat);

   --  Make Extended, an Ada type derived from RDTextureFormat, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RDTextureFormat.RDTextureFormat with private;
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

end Godot.RDTextureFormat;
