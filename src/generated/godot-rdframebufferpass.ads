--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.RDFramebufferPass is

   type RDFramebufferPass is new Godot.RefCounted.RefCounted with null record;

   ATTACHMENT_UNUSED : constant := -1;

   --  A new RDFramebufferPass, like RDFramebufferPass.new () in GDScript.
   function Create return RDFramebufferPass'Class;

   procedure Set_Color_Attachments
     (Self     : Godot.RDFramebufferPass.RDFramebufferPass;
      P_Member : Godot.PackedInt32Array);

   function Get_Color_Attachments (Self : Godot.RDFramebufferPass.RDFramebufferPass) return Godot.PackedInt32Array;

   procedure Set_Input_Attachments
     (Self     : Godot.RDFramebufferPass.RDFramebufferPass;
      P_Member : Godot.PackedInt32Array);

   function Get_Input_Attachments (Self : Godot.RDFramebufferPass.RDFramebufferPass) return Godot.PackedInt32Array;

   procedure Set_Resolve_Attachments
     (Self     : Godot.RDFramebufferPass.RDFramebufferPass;
      P_Member : Godot.PackedInt32Array);

   function Get_Resolve_Attachments (Self : Godot.RDFramebufferPass.RDFramebufferPass) return Godot.PackedInt32Array;

   procedure Set_Preserve_Attachments
     (Self     : Godot.RDFramebufferPass.RDFramebufferPass;
      P_Member : Godot.PackedInt32Array);

   function Get_Preserve_Attachments (Self : Godot.RDFramebufferPass.RDFramebufferPass) return Godot.PackedInt32Array;

   procedure Set_Depth_Attachment (Self : Godot.RDFramebufferPass.RDFramebufferPass; P_Member : Integer);

   function Get_Depth_Attachment (Self : Godot.RDFramebufferPass.RDFramebufferPass) return Integer;

   --  Make Extended, an Ada type derived from RDFramebufferPass, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RDFramebufferPass.RDFramebufferPass with private;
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

end Godot.RDFramebufferPass;
