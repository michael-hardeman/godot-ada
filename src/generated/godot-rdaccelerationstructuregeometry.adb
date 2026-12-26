--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderingDevice;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.RDAccelerationStructureGeometry is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDAccelerationStructureGeometry'Class is
   begin
      return RDAccelerationStructureGeometry'Class (Runtime.Construct_Object ("RDAccelerationStructureGeometry",
        RDAccelerationStructureGeometry'Tag, Counted => True));
   end Create;

   Set_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Flags
     (Self     : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry;
      P_Member : Godot.RenderingDevice.AccelerationStructureGeometryFlagBits) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (P_Member));
   begin
      Runtime.Call (Set_Flags_Bind, "RDAccelerationStructureGeometry", "set_flags", 1046628555, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Flags;

   Get_Flags_Bind : Runtime.Method_Cache;

   function Get_Flags
     (Self : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry)
     return Godot.RenderingDevice.AccelerationStructureGeometryFlagBits is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Flags_Bind, "RDAccelerationStructureGeometry", "get_flags", 1694887119, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.AccelerationStructureGeometryFlagBits (Runtime.To_Unsigned_64 (Result));
   end Get_Flags;

   Set_Vertex_Buffer_Bind : Runtime.Method_Cache;

   procedure Set_Vertex_Buffer
     (Self     : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry;
      P_Member : Godot.RID) is
      P_Member_Argument : aliased constant Godot.RID := P_Member;
   begin
      Runtime.Call (Set_Vertex_Buffer_Bind, "RDAccelerationStructureGeometry", "set_vertex_buffer", 2722037293,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Vertex_Buffer;

   Get_Vertex_Buffer_Bind : Runtime.Method_Cache;

   function Get_Vertex_Buffer
     (Self : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Vertex_Buffer_Bind, "RDAccelerationStructureGeometry", "get_vertex_buffer", 2944877500,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Vertex_Buffer;

   Set_Vertex_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Vertex_Offset
     (Self     : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry;
      P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Vertex_Offset_Bind, "RDAccelerationStructureGeometry", "set_vertex_offset", 1286410249,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Vertex_Offset;

   Get_Vertex_Offset_Bind : Runtime.Method_Cache;

   function Get_Vertex_Offset
     (Self : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Vertex_Offset_Bind, "RDAccelerationStructureGeometry", "get_vertex_offset", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Vertex_Offset;

   Set_Vertex_Stride_Bind : Runtime.Method_Cache;

   procedure Set_Vertex_Stride
     (Self     : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry;
      P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Vertex_Stride_Bind, "RDAccelerationStructureGeometry", "set_vertex_stride", 1286410249,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Vertex_Stride;

   Get_Vertex_Stride_Bind : Runtime.Method_Cache;

   function Get_Vertex_Stride
     (Self : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Vertex_Stride_Bind, "RDAccelerationStructureGeometry", "get_vertex_stride", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Vertex_Stride;

   Set_Vertex_Count_Bind : Runtime.Method_Cache;

   procedure Set_Vertex_Count
     (Self     : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry;
      P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Vertex_Count_Bind, "RDAccelerationStructureGeometry", "set_vertex_count", 1286410249,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Vertex_Count;

   Get_Vertex_Count_Bind : Runtime.Method_Cache;

   function Get_Vertex_Count
     (Self : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Vertex_Count_Bind, "RDAccelerationStructureGeometry", "get_vertex_count", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Vertex_Count;

   Set_Vertex_Format_Bind : Runtime.Method_Cache;

   procedure Set_Vertex_Format
     (Self     : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry;
      P_Member : Godot.RenderingDevice.DataFormat) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.DataFormat'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Vertex_Format_Bind, "RDAccelerationStructureGeometry", "set_vertex_format", 565531219,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Vertex_Format;

   Get_Vertex_Format_Bind : Runtime.Method_Cache;

   function Get_Vertex_Format
     (Self : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry)
     return Godot.RenderingDevice.DataFormat is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Vertex_Format_Bind, "RDAccelerationStructureGeometry", "get_vertex_format", 2235804183,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.DataFormat'Enum_Val (Result);
   end Get_Vertex_Format;

   Set_Index_Buffer_Bind : Runtime.Method_Cache;

   procedure Set_Index_Buffer
     (Self     : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry;
      P_Member : Godot.RID) is
      P_Member_Argument : aliased constant Godot.RID := P_Member;
   begin
      Runtime.Call (Set_Index_Buffer_Bind, "RDAccelerationStructureGeometry", "set_index_buffer", 2722037293,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Index_Buffer;

   Get_Index_Buffer_Bind : Runtime.Method_Cache;

   function Get_Index_Buffer
     (Self : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Index_Buffer_Bind, "RDAccelerationStructureGeometry", "get_index_buffer", 2944877500,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Index_Buffer;

   Set_Index_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Index_Offset
     (Self     : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry;
      P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Index_Offset_Bind, "RDAccelerationStructureGeometry", "set_index_offset", 1286410249,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Index_Offset;

   Get_Index_Offset_Bind : Runtime.Method_Cache;

   function Get_Index_Offset
     (Self : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Index_Offset_Bind, "RDAccelerationStructureGeometry", "get_index_offset", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Index_Offset;

   Set_Index_Count_Bind : Runtime.Method_Cache;

   procedure Set_Index_Count
     (Self     : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry;
      P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Index_Count_Bind, "RDAccelerationStructureGeometry", "set_index_count", 1286410249,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Index_Count;

   Get_Index_Count_Bind : Runtime.Method_Cache;

   function Get_Index_Count
     (Self : Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Index_Count_Bind, "RDAccelerationStructureGeometry", "get_index_count", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Index_Count;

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
         Class := Registry.New_Class (Name, "RDAccelerationStructureGeometry", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDAccelerationStructureGeometry",
        Godot.RDAccelerationStructureGeometry.RDAccelerationStructureGeometry'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.RDAccelerationStructureGeometry;
