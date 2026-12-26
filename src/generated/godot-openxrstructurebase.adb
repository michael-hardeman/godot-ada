--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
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
      return OpenXRStructureBase'Class (Runtime.Construct_Object ("OpenXRStructureBase", OpenXRStructureBase'Tag,
        Counted => True));
   end Create;

   Get_Header_Bind : Runtime.Method_Cache;

   function Get_Header
     (Self : Godot.OpenXRStructureBase.OpenXRStructureBase;
      Next : Interfaces.Unsigned_64) return Interfaces.Unsigned_64 is
      Next_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Next);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Header_Bind, "OpenXRStructureBase", "get_header", 3744713108, Godot.Handle (Self),
         [Next_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Header;

   Get_Structure_Type_Bind : Runtime.Method_Cache;

   function Get_Structure_Type (Self : Godot.OpenXRStructureBase.OpenXRStructureBase) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Structure_Type_Bind, "OpenXRStructureBase", "get_structure_type", 2455072627,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Structure_Type;

   Set_Next_Bind : Runtime.Method_Cache;

   procedure Set_Next
     (Self   : Godot.OpenXRStructureBase.OpenXRStructureBase;
      Entity : Godot.OpenXRStructureBase.OpenXRStructureBase'Class) is
      Entity_Argument : aliased constant System.Address := Godot.Handle (Entity);
   begin
      Runtime.Call (Set_Next_Bind, "OpenXRStructureBase", "set_next", 334698771, Godot.Handle (Self),
         [Entity_Argument'Address], System.Null_Address);
   end Set_Next;

   Get_Next_Bind : Runtime.Method_Cache;

   function Get_Next
     (Self : Godot.OpenXRStructureBase.OpenXRStructureBase)
     return Godot.OpenXRStructureBase.OpenXRStructureBase'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Next_Bind, "OpenXRStructureBase", "get_next", 2798796760, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRStructureBase.OpenXRStructureBase'Class (Runtime.Wrap (Result,
         Godot.OpenXRStructureBase.OpenXRStructureBase'Tag, Counted => True, Owned => True));
   end Get_Next;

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
         Class := Registry.New_Class (Name, "OpenXRStructureBase", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Header /= null then
            Registry.Add_Virtual (Class, "_get_header", Get_Header_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("OpenXRStructureBase", Godot.OpenXRStructureBase.OpenXRStructureBase'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.OpenXRStructureBase;
