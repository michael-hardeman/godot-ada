--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.RDFramebufferPass is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDFramebufferPass.RDFramebufferPass do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDFramebufferPass'Class is
   begin
      return RDFramebufferPass'Class (Runtime.Construct_Object ("RDFramebufferPass", RDFramebufferPass'Tag,
        Counted => True));
   end Create;

   Set_Color_Attachments_Bind : Runtime.Method_Cache;

   procedure Set_Color_Attachments
     (Self     : Godot.RDFramebufferPass.RDFramebufferPass;
      P_Member : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Color_Attachments_Bind, "RDFramebufferPass", "set_color_attachments", 3614634198,
         Godot.Handle (Self), [P_Member.Value.Native'Address], System.Null_Address);
   end Set_Color_Attachments;

   Get_Color_Attachments_Bind : Runtime.Method_Cache;

   function Get_Color_Attachments (Self : Godot.RDFramebufferPass.RDFramebufferPass) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Color_Attachments_Bind, "RDFramebufferPass", "get_color_attachments", 1930428628,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Color_Attachments;

   Set_Input_Attachments_Bind : Runtime.Method_Cache;

   procedure Set_Input_Attachments
     (Self     : Godot.RDFramebufferPass.RDFramebufferPass;
      P_Member : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Input_Attachments_Bind, "RDFramebufferPass", "set_input_attachments", 3614634198,
         Godot.Handle (Self), [P_Member.Value.Native'Address], System.Null_Address);
   end Set_Input_Attachments;

   Get_Input_Attachments_Bind : Runtime.Method_Cache;

   function Get_Input_Attachments (Self : Godot.RDFramebufferPass.RDFramebufferPass) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Input_Attachments_Bind, "RDFramebufferPass", "get_input_attachments", 1930428628,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Input_Attachments;

   Set_Resolve_Attachments_Bind : Runtime.Method_Cache;

   procedure Set_Resolve_Attachments
     (Self     : Godot.RDFramebufferPass.RDFramebufferPass;
      P_Member : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Resolve_Attachments_Bind, "RDFramebufferPass", "set_resolve_attachments", 3614634198,
         Godot.Handle (Self), [P_Member.Value.Native'Address], System.Null_Address);
   end Set_Resolve_Attachments;

   Get_Resolve_Attachments_Bind : Runtime.Method_Cache;

   function Get_Resolve_Attachments (Self : Godot.RDFramebufferPass.RDFramebufferPass) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Resolve_Attachments_Bind, "RDFramebufferPass", "get_resolve_attachments", 1930428628,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Resolve_Attachments;

   Set_Preserve_Attachments_Bind : Runtime.Method_Cache;

   procedure Set_Preserve_Attachments
     (Self     : Godot.RDFramebufferPass.RDFramebufferPass;
      P_Member : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Preserve_Attachments_Bind, "RDFramebufferPass", "set_preserve_attachments", 3614634198,
         Godot.Handle (Self), [P_Member.Value.Native'Address], System.Null_Address);
   end Set_Preserve_Attachments;

   Get_Preserve_Attachments_Bind : Runtime.Method_Cache;

   function Get_Preserve_Attachments (Self : Godot.RDFramebufferPass.RDFramebufferPass) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Preserve_Attachments_Bind, "RDFramebufferPass", "get_preserve_attachments", 1930428628,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Preserve_Attachments;

   Set_Depth_Attachment_Bind : Runtime.Method_Cache;

   procedure Set_Depth_Attachment (Self : Godot.RDFramebufferPass.RDFramebufferPass; P_Member : Integer) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Depth_Attachment_Bind, "RDFramebufferPass", "set_depth_attachment", 1286410249,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Depth_Attachment;

   Get_Depth_Attachment_Bind : Runtime.Method_Cache;

   function Get_Depth_Attachment (Self : Godot.RDFramebufferPass.RDFramebufferPass) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Depth_Attachment_Bind, "RDFramebufferPass", "get_depth_attachment", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Depth_Attachment;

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
         Class := Registry.New_Class (Name, "RDFramebufferPass", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDFramebufferPass", Godot.RDFramebufferPass.RDFramebufferPass'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.RDFramebufferPass;
