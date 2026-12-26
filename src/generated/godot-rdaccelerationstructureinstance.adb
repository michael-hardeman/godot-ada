--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderingDevice;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.RDAccelerationStructureInstance is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDAccelerationStructureInstance'Class is
   begin
      return RDAccelerationStructureInstance'Class (Runtime.Construct_Object ("RDAccelerationStructureInstance",
        RDAccelerationStructureInstance'Tag, Counted => True));
   end Create;

   Set_Transform_Bind : Runtime.Method_Cache;

   procedure Set_Transform
     (Self     : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance;
      P_Member : Godot.Transform3D) is
      P_Member_Argument : aliased constant Godot.Transform3D := P_Member;
   begin
      Runtime.Call (Set_Transform_Bind, "RDAccelerationStructureInstance", "set_transform", 2952846383,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Transform;

   Get_Transform_Bind : Runtime.Method_Cache;

   function Get_Transform
     (Self : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Transform_Bind, "RDAccelerationStructureInstance", "get_transform", 3229777777,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Transform;

   Set_Id_Bind : Runtime.Method_Cache;

   procedure Set_Id
     (Self     : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance;
      P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Id_Bind, "RDAccelerationStructureInstance", "set_id", 1286410249, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Id;

   Get_Id_Bind : Runtime.Method_Cache;

   function Get_Id
     (Self : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Id_Bind, "RDAccelerationStructureInstance", "get_id", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Id;

   Set_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Mask
     (Self     : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance;
      P_Member : Interfaces.Unsigned_8) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Mask_Bind, "RDAccelerationStructureInstance", "set_mask", 1286410249, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Mask;

   Get_Mask_Bind : Runtime.Method_Cache;

   function Get_Mask
     (Self : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance) return Interfaces.Unsigned_8 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mask_Bind, "RDAccelerationStructureInstance", "get_mask", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_8 (Result);
   end Get_Mask;

   Set_Hit_Sbt_Range_Bind : Runtime.Method_Cache;

   procedure Set_Hit_Sbt_Range
     (Self     : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance;
      P_Member : Long_Long_Integer) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Hit_Sbt_Range_Bind, "RDAccelerationStructureInstance", "set_hit_sbt_range", 1286410249,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Hit_Sbt_Range;

   Get_Hit_Sbt_Range_Bind : Runtime.Method_Cache;

   function Get_Hit_Sbt_Range
     (Self : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Hit_Sbt_Range_Bind, "RDAccelerationStructureInstance", "get_hit_sbt_range", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Hit_Sbt_Range;

   Set_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Flags
     (Self     : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance;
      P_Member : Godot.RenderingDevice.AccelerationStructureInstanceFlagBits) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (P_Member));
   begin
      Runtime.Call (Set_Flags_Bind, "RDAccelerationStructureInstance", "set_flags", 2971840141, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Flags;

   Get_Flags_Bind : Runtime.Method_Cache;

   function Get_Flags
     (Self : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance)
     return Godot.RenderingDevice.AccelerationStructureInstanceFlagBits is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Flags_Bind, "RDAccelerationStructureInstance", "get_flags", 2410182637, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.AccelerationStructureInstanceFlagBits (Runtime.To_Unsigned_64 (Result));
   end Get_Flags;

   Set_Blas_Bind : Runtime.Method_Cache;

   procedure Set_Blas
     (Self     : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance;
      P_Member : Godot.RID) is
      P_Member_Argument : aliased constant Godot.RID := P_Member;
   begin
      Runtime.Call (Set_Blas_Bind, "RDAccelerationStructureInstance", "set_blas", 2722037293, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Blas;

   Get_Blas_Bind : Runtime.Method_Cache;

   function Get_Blas (Self : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Blas_Bind, "RDAccelerationStructureInstance", "get_blas", 2944877500, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Blas;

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
         Class := Registry.New_Class (Name, "RDAccelerationStructureInstance", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDAccelerationStructureInstance",
        Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.RDAccelerationStructureInstance;
