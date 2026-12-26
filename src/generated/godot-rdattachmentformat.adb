--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderingDevice;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
      return RDAttachmentFormat'Class (Runtime.Construct_Object ("RDAttachmentFormat", RDAttachmentFormat'Tag,
        Counted => True));
   end Create;

   Set_Format_Bind : Runtime.Method_Cache;

   procedure Set_Format
     (Self     : Godot.RDAttachmentFormat.RDAttachmentFormat;
      P_Member : Godot.RenderingDevice.DataFormat) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.DataFormat'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Format_Bind, "RDAttachmentFormat", "set_format", 565531219, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Format;

   Get_Format_Bind : Runtime.Method_Cache;

   function Get_Format (Self : Godot.RDAttachmentFormat.RDAttachmentFormat) return Godot.RenderingDevice.DataFormat is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Format_Bind, "RDAttachmentFormat", "get_format", 2235804183, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.DataFormat'Enum_Val (Result);
   end Get_Format;

   Set_Samples_Bind : Runtime.Method_Cache;

   procedure Set_Samples
     (Self     : Godot.RDAttachmentFormat.RDAttachmentFormat;
      P_Member : Godot.RenderingDevice.TextureSamples) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.TextureSamples'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Samples_Bind, "RDAttachmentFormat", "set_samples", 3774171498, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Samples;

   Get_Samples_Bind : Runtime.Method_Cache;

   function Get_Samples
     (Self : Godot.RDAttachmentFormat.RDAttachmentFormat) return Godot.RenderingDevice.TextureSamples is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Samples_Bind, "RDAttachmentFormat", "get_samples", 407791724, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.TextureSamples'Enum_Val (Result);
   end Get_Samples;

   Set_Usage_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Usage_Flags (Self : Godot.RDAttachmentFormat.RDAttachmentFormat; P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Usage_Flags_Bind, "RDAttachmentFormat", "set_usage_flags", 1286410249, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Usage_Flags;

   Get_Usage_Flags_Bind : Runtime.Method_Cache;

   function Get_Usage_Flags (Self : Godot.RDAttachmentFormat.RDAttachmentFormat) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Usage_Flags_Bind, "RDAttachmentFormat", "get_usage_flags", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Usage_Flags;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "RDAttachmentFormat", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDAttachmentFormat", Godot.RDAttachmentFormat.RDAttachmentFormat'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.RDAttachmentFormat;
