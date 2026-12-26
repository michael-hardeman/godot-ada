--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
limited with Godot.RenderingDevice;

package Godot.RDTextureView is

   type RDTextureView is new Godot.RefCounted.RefCounted with null record;

   --  A new RDTextureView, like RDTextureView.new () in GDScript.
   function Create return RDTextureView'Class;

   procedure Set_Format_Override
     (Self     : Godot.RDTextureView.RDTextureView;
      P_Member : Godot.RenderingDevice.DataFormat);

   function Get_Format_Override (Self : Godot.RDTextureView.RDTextureView) return Godot.RenderingDevice.DataFormat;

   procedure Set_Swizzle_R
     (Self     : Godot.RDTextureView.RDTextureView;
      P_Member : Godot.RenderingDevice.TextureSwizzle);

   function Get_Swizzle_R (Self : Godot.RDTextureView.RDTextureView) return Godot.RenderingDevice.TextureSwizzle;

   procedure Set_Swizzle_G
     (Self     : Godot.RDTextureView.RDTextureView;
      P_Member : Godot.RenderingDevice.TextureSwizzle);

   function Get_Swizzle_G (Self : Godot.RDTextureView.RDTextureView) return Godot.RenderingDevice.TextureSwizzle;

   procedure Set_Swizzle_B
     (Self     : Godot.RDTextureView.RDTextureView;
      P_Member : Godot.RenderingDevice.TextureSwizzle);

   function Get_Swizzle_B (Self : Godot.RDTextureView.RDTextureView) return Godot.RenderingDevice.TextureSwizzle;

   procedure Set_Swizzle_A
     (Self     : Godot.RDTextureView.RDTextureView;
      P_Member : Godot.RenderingDevice.TextureSwizzle);

   function Get_Swizzle_A (Self : Godot.RDTextureView.RDTextureView) return Godot.RenderingDevice.TextureSwizzle;

   --  Make Extended, an Ada type derived from RDTextureView, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RDTextureView.RDTextureView with private;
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

end Godot.RDTextureView;
