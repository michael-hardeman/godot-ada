--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderingDevice;
with Godot.Runtime;
with System;

package body Godot.RDVertexAttribute is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDVertexAttribute.RDVertexAttribute do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDVertexAttribute'Class is
   begin
      return RDVertexAttribute'Class (Runtime.Construct_Object ("RDVertexAttribute", RDVertexAttribute'Tag));
   end Create;

   Set_Binding_Bind : Runtime.Method_Cache;

   procedure Set_Binding (Self : Godot.RDVertexAttribute.RDVertexAttribute; P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Binding_Bind, "RDVertexAttribute", "set_binding", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Binding;

   Get_Binding_Bind : Runtime.Method_Cache;

   function Get_Binding (Self : Godot.RDVertexAttribute.RDVertexAttribute) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Binding_Bind, "RDVertexAttribute", "get_binding", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Binding;

   Set_Location_Bind : Runtime.Method_Cache;

   procedure Set_Location (Self : Godot.RDVertexAttribute.RDVertexAttribute; P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Location_Bind, "RDVertexAttribute", "set_location", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Location;

   Get_Location_Bind : Runtime.Method_Cache;

   function Get_Location (Self : Godot.RDVertexAttribute.RDVertexAttribute) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Location_Bind, "RDVertexAttribute", "get_location", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Location;

   Set_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Offset (Self : Godot.RDVertexAttribute.RDVertexAttribute; P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Offset_Bind, "RDVertexAttribute", "set_offset", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Offset;

   Get_Offset_Bind : Runtime.Method_Cache;

   function Get_Offset (Self : Godot.RDVertexAttribute.RDVertexAttribute) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Offset_Bind, "RDVertexAttribute", "get_offset", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Offset;

   Set_Format_Bind : Runtime.Method_Cache;

   procedure Set_Format
     (Self     : Godot.RDVertexAttribute.RDVertexAttribute;
      P_Member : Godot.RenderingDevice.DataFormat) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.DataFormat'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Format_Bind, "RDVertexAttribute", "set_format", 565531219,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Format;

   Get_Format_Bind : Runtime.Method_Cache;

   function Get_Format (Self : Godot.RDVertexAttribute.RDVertexAttribute) return Godot.RenderingDevice.DataFormat is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Format_Bind, "RDVertexAttribute", "get_format", 2235804183,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.DataFormat'Enum_Val (Result);
   end Get_Format;

   Set_Stride_Bind : Runtime.Method_Cache;

   procedure Set_Stride (Self : Godot.RDVertexAttribute.RDVertexAttribute; P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Stride_Bind, "RDVertexAttribute", "set_stride", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Stride;

   Get_Stride_Bind : Runtime.Method_Cache;

   function Get_Stride (Self : Godot.RDVertexAttribute.RDVertexAttribute) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Stride_Bind, "RDVertexAttribute", "get_stride", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Stride;

   Set_Frequency_Bind : Runtime.Method_Cache;

   procedure Set_Frequency
     (Self     : Godot.RDVertexAttribute.RDVertexAttribute;
      P_Member : Godot.RenderingDevice.VertexFrequency) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.VertexFrequency'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Frequency_Bind, "RDVertexAttribute", "set_frequency", 522141836,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Frequency;

   Get_Frequency_Bind : Runtime.Method_Cache;

   function Get_Frequency
     (Self : Godot.RDVertexAttribute.RDVertexAttribute) return Godot.RenderingDevice.VertexFrequency is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Frequency_Bind, "RDVertexAttribute", "get_frequency", 4154106413,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.VertexFrequency'Enum_Val (Result);
   end Get_Frequency;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDVertexAttribute", Godot.RDVertexAttribute.RDVertexAttribute'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.RDVertexAttribute;
