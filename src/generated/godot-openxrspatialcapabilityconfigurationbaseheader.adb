--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.OpenXRSpatialCapabilityConfigurationBaseHeader;

package body Godot.OpenXRSpatialCapabilityConfigurationBaseHeader is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result :
          Godot.OpenXRSpatialCapabilityConfigurationBaseHeader.OpenXRSpatialCapabilityConfigurationBaseHeader do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRSpatialCapabilityConfigurationBaseHeader'Class is
   begin
      return OpenXRSpatialCapabilityConfigurationBaseHeader'Class (Runtime.Construct_Object
        ("OpenXRSpatialCapabilityConfigurationBaseHeader", OpenXRSpatialCapabilityConfigurationBaseHeader'Tag,
        Counted => True));
   end Create;

   Has_Valid_Configuration_Bind : Runtime.Method_Cache;

   function Has_Valid_Configuration
     (Self : Godot.OpenXRSpatialCapabilityConfigurationBaseHeader.OpenXRSpatialCapabilityConfigurationBaseHeader)
     return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Valid_Configuration_Bind, "OpenXRSpatialCapabilityConfigurationBaseHeader",
         "has_valid_configuration", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Valid_Configuration;

   Get_Configuration_Bind : Runtime.Method_Cache;

   function Get_Configuration
     (Self : Godot.OpenXRSpatialCapabilityConfigurationBaseHeader.OpenXRSpatialCapabilityConfigurationBaseHeader)
     return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Configuration_Bind, "OpenXRSpatialCapabilityConfigurationBaseHeader", "get_configuration",
         2455072627, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Configuration;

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
      Has_Valid_Configuration_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Has_Valid_Configuration;
      procedure Has_Valid_Configuration_Thunk
        is new Godot.Virtuals.OpenXRSpatialCapabilityConfigurationBaseHeader.Has_Valid_Configuration
          (Extended, Has_Valid_Configuration_Callback);
      Get_Configuration_Callback :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_64 := Get_Configuration;
      procedure Get_Configuration_Thunk
        is new Godot.Virtuals.OpenXRSpatialCapabilityConfigurationBaseHeader.Get_Configuration
          (Extended, Get_Configuration_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "OpenXRSpatialCapabilityConfigurationBaseHeader",
           New_Instance'Unrestricted_Access, Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Has_Valid_Configuration /= null then
            Registry.Add_Virtual (Class, "_has_valid_configuration", Has_Valid_Configuration_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration /= null then
            Registry.Add_Virtual (Class, "_get_configuration", Get_Configuration_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("OpenXRSpatialCapabilityConfigurationBaseHeader",
        Godot.OpenXRSpatialCapabilityConfigurationBaseHeader.OpenXRSpatialCapabilityConfigurationBaseHeader'Tag,
        Make'Access);
   end Register;

begin
   Register;
end Godot.OpenXRSpatialCapabilityConfigurationBaseHeader;
