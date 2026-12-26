--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;
limited with Godot.RenderingDevice;

package Godot.RDAttachmentFormat is

   type RDAttachmentFormat is new Godot.RefCounted.RefCounted with null record;

   --  A new RDAttachmentFormat, like RDAttachmentFormat.new () in GDScript.
   function Create return RDAttachmentFormat'Class;

   procedure Set_Format
     (Self     : Godot.RDAttachmentFormat.RDAttachmentFormat;
      P_Member : Godot.RenderingDevice.DataFormat);

   function Get_Format (Self : Godot.RDAttachmentFormat.RDAttachmentFormat) return Godot.RenderingDevice.DataFormat;

   procedure Set_Samples
     (Self     : Godot.RDAttachmentFormat.RDAttachmentFormat;
      P_Member : Godot.RenderingDevice.TextureSamples);

   function Get_Samples
     (Self : Godot.RDAttachmentFormat.RDAttachmentFormat) return Godot.RenderingDevice.TextureSamples;

   procedure Set_Usage_Flags (Self : Godot.RDAttachmentFormat.RDAttachmentFormat; P_Member : Interfaces.Unsigned_32);

   function Get_Usage_Flags (Self : Godot.RDAttachmentFormat.RDAttachmentFormat) return Interfaces.Unsigned_32;

   --  Make Extended, an Ada type derived from RDAttachmentFormat, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RDAttachmentFormat.RDAttachmentFormat with private;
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

end Godot.RDAttachmentFormat;
