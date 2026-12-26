--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with System;
with Godot.Virtuals.OpenXRStructureBase;

package body Godot.OpenXRStructureBase is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRStructureBase.OpenXRStructureBase do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRStructureBase'Class is
   begin
      return OpenXRStructureBase'Class (Runtime.Construct_Object ("OpenXRStructureBase", OpenXRStructureBase'Tag));
   end Create;

   Get_Header_Bind : Runtime.Method_Cache;

   function Get_Header
     (Self : Godot.OpenXRStructureBase.OpenXRStructureBase;
      Next : Interfaces.Unsigned_64) return Interfaces.Unsigned_64 is
      Next_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Next);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Header_Bind, "OpenXRStructureBase", "get_header", 3744713108,
         Runtime.Not_Null (Godot.Handle (Self)), [Next_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Header;

   Get_Structure_Type_Bind : Runtime.Method_Cache;

   function Get_Structure_Type (Self : Godot.OpenXRStructureBase.OpenXRStructureBase) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Structure_Type_Bind, "OpenXRStructureBase", "get_structure_type", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Structure_Type;

   Set_Next_Bind : Runtime.Method_Cache;

   procedure Set_Next
     (Self   : Godot.OpenXRStructureBase.OpenXRStructureBase;
      Entity : Godot.OpenXRStructureBase.OpenXRStructureBase'Class) is
      Entity_Argument : aliased constant System.Address := Godot.Handle (Entity);
   begin
      Runtime.Call (Set_Next_Bind, "OpenXRStructureBase", "set_next", 334698771,
         Runtime.Not_Null (Godot.Handle (Self)), [Entity_Argument'Address], System.Null_Address);
   end Set_Next;

   Get_Next_Bind : Runtime.Method_Cache;

   function Get_Next
     (Self : Godot.OpenXRStructureBase.OpenXRStructureBase)
     return Godot.OpenXRStructureBase.OpenXRStructureBase'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Next_Bind, "OpenXRStructureBase", "get_next", 2798796760,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRStructureBase.OpenXRStructureBase'Class (Runtime.Wrap (Result,
         Godot.OpenXRStructureBase.OpenXRStructureBase'Tag, Owned => True));
   end Get_Next;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Header_Callback :
        access function
          (Self : in out Extended;
           Next : Interfaces.Unsigned_64)
          return Interfaces.Unsigned_64 := Get_Header;
      procedure Get_Header_Thunk
        is new Godot.Virtuals.OpenXRStructureBase.Get_Header
          (Extended, Get_Header_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Get_Header /= null then
            Shared.Add_Virtual ("_get_header", Get_Header_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("OpenXRStructureBase", Godot.OpenXRStructureBase.OpenXRStructureBase'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.OpenXRStructureBase;
