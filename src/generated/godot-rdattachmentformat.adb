--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderingDevice;
with Godot.Runtime;
with System;

package body Godot.RDAttachmentFormat is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDAttachmentFormat.RDAttachmentFormat do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDAttachmentFormat'Class is
   begin
      return RDAttachmentFormat'Class (Runtime.Construct_Object ("RDAttachmentFormat", RDAttachmentFormat'Tag));
   end Create;

   Set_Format_Bind : Runtime.Method_Cache;

   procedure Set_Format
     (Self     : Godot.RDAttachmentFormat.RDAttachmentFormat;
      P_Member : Godot.RenderingDevice.DataFormat) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.DataFormat'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Format_Bind, "RDAttachmentFormat", "set_format", 565531219,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Format;

   Get_Format_Bind : Runtime.Method_Cache;

   function Get_Format (Self : Godot.RDAttachmentFormat.RDAttachmentFormat) return Godot.RenderingDevice.DataFormat is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Format_Bind, "RDAttachmentFormat", "get_format", 2235804183,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.DataFormat'Enum_Val (Result);
   end Get_Format;

   Set_Samples_Bind : Runtime.Method_Cache;

   procedure Set_Samples
     (Self     : Godot.RDAttachmentFormat.RDAttachmentFormat;
      P_Member : Godot.RenderingDevice.TextureSamples) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.TextureSamples'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Samples_Bind, "RDAttachmentFormat", "set_samples", 3774171498,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Samples;

   Get_Samples_Bind : Runtime.Method_Cache;

   function Get_Samples
     (Self : Godot.RDAttachmentFormat.RDAttachmentFormat) return Godot.RenderingDevice.TextureSamples is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Samples_Bind, "RDAttachmentFormat", "get_samples", 407791724,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.TextureSamples'Enum_Val (Result);
   end Get_Samples;

   Set_Usage_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Usage_Flags (Self : Godot.RDAttachmentFormat.RDAttachmentFormat; P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Usage_Flags_Bind, "RDAttachmentFormat", "set_usage_flags", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Usage_Flags;

   Get_Usage_Flags_Bind : Runtime.Method_Cache;

   function Get_Usage_Flags (Self : Godot.RDAttachmentFormat.RDAttachmentFormat) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Usage_Flags_Bind, "RDAttachmentFormat", "get_usage_flags", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Usage_Flags;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDAttachmentFormat", Godot.RDAttachmentFormat.RDAttachmentFormat'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.RDAttachmentFormat;
