--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderingDevice;
with Godot.Runtime;
with Interfaces;
with System;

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
      return RDUniform'Class (Runtime.Construct_Object ("RDUniform", RDUniform'Tag));
   end Create;

   Set_Uniform_Type_Bind : Runtime.Method_Cache;

   procedure Set_Uniform_Type (Self : Godot.RDUniform.RDUniform; P_Member : Godot.RenderingDevice.UniformType) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.UniformType'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Uniform_Type_Bind, "RDUniform", "set_uniform_type", 1664894931,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Uniform_Type;

   Get_Uniform_Type_Bind : Runtime.Method_Cache;

   function Get_Uniform_Type (Self : Godot.RDUniform.RDUniform) return Godot.RenderingDevice.UniformType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Uniform_Type_Bind, "RDUniform", "get_uniform_type", 475470040,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.UniformType'Enum_Val (Result);
   end Get_Uniform_Type;

   Set_Binding_Bind : Runtime.Method_Cache;

   procedure Set_Binding (Self : Godot.RDUniform.RDUniform; P_Member : Integer) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Binding_Bind, "RDUniform", "set_binding", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Binding;

   Get_Binding_Bind : Runtime.Method_Cache;

   function Get_Binding (Self : Godot.RDUniform.RDUniform) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Binding_Bind, "RDUniform", "get_binding", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Binding;

   Add_Id_Bind : Runtime.Method_Cache;

   procedure Add_Id (Self : Godot.RDUniform.RDUniform; Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Add_Id_Bind, "RDUniform", "add_id", 2722037293, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address], System.Null_Address);
   end Add_Id;

   Clear_Ids_Bind : Runtime.Method_Cache;

   procedure Clear_Ids (Self : Godot.RDUniform.RDUniform) is
   begin
      Runtime.Call (Clear_Ids_Bind, "RDUniform", "clear_ids", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Ids;

   Get_Ids_Bind : Runtime.Method_Cache;

   function Get_Ids (Self : Godot.RDUniform.RDUniform) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Ids_Bind, "RDUniform", "get_ids", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Ids;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDUniform", Godot.RDUniform.RDUniform'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.RDUniform;
