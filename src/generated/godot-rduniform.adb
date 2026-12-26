--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderingDevice;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.RDUniform is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDUniform.RDUniform do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDUniform'Class is
   begin
      return RDUniform'Class (Runtime.Construct_Object ("RDUniform", RDUniform'Tag, Counted => True));
   end Create;

   Set_Uniform_Type_Bind : Runtime.Method_Cache;

   procedure Set_Uniform_Type (Self : Godot.RDUniform.RDUniform; P_Member : Godot.RenderingDevice.UniformType) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.UniformType'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Uniform_Type_Bind, "RDUniform", "set_uniform_type", 1664894931, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Uniform_Type;

   Get_Uniform_Type_Bind : Runtime.Method_Cache;

   function Get_Uniform_Type (Self : Godot.RDUniform.RDUniform) return Godot.RenderingDevice.UniformType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Uniform_Type_Bind, "RDUniform", "get_uniform_type", 475470040, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.UniformType'Enum_Val (Result);
   end Get_Uniform_Type;

   Set_Binding_Bind : Runtime.Method_Cache;

   procedure Set_Binding (Self : Godot.RDUniform.RDUniform; P_Member : Integer) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Binding_Bind, "RDUniform", "set_binding", 1286410249, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Binding;

   Get_Binding_Bind : Runtime.Method_Cache;

   function Get_Binding (Self : Godot.RDUniform.RDUniform) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Binding_Bind, "RDUniform", "get_binding", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Binding;

   Add_Id_Bind : Runtime.Method_Cache;

   procedure Add_Id (Self : Godot.RDUniform.RDUniform; Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Add_Id_Bind, "RDUniform", "add_id", 2722037293, Godot.Handle (Self), [Id_Argument'Address],
         System.Null_Address);
   end Add_Id;

   Clear_Ids_Bind : Runtime.Method_Cache;

   procedure Clear_Ids (Self : Godot.RDUniform.RDUniform) is
   begin
      Runtime.Call (Clear_Ids_Bind, "RDUniform", "clear_ids", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Clear_Ids;

   Get_Ids_Bind : Runtime.Method_Cache;

   function Get_Ids (Self : Godot.RDUniform.RDUniform) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Ids_Bind, "RDUniform", "get_ids", 3995934104, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Ids;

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
         Class := Registry.New_Class (Name, "RDUniform", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDUniform", Godot.RDUniform.RDUniform'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.RDUniform;
