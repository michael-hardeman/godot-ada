--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.OpenXRStructureBase;

package body Godot.OpenXRSpatialContextPersistenceConfig is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRSpatialContextPersistenceConfig.OpenXRSpatialContextPersistenceConfig do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRSpatialContextPersistenceConfig'Class is
   begin
      return OpenXRSpatialContextPersistenceConfig'Class (Runtime.Construct_Object
        ("OpenXRSpatialContextPersistenceConfig", OpenXRSpatialContextPersistenceConfig'Tag, Counted => True));
   end Create;

   Add_Persistence_Context_Bind : Runtime.Method_Cache;

   procedure Add_Persistence_Context
     (Self                : Godot.OpenXRSpatialContextPersistenceConfig.OpenXRSpatialContextPersistenceConfig;
      Persistence_Context : Godot.RID) is
      Persistence_Context_Argument : aliased constant Godot.RID := Persistence_Context;
   begin
      Runtime.Call (Add_Persistence_Context_Bind, "OpenXRSpatialContextPersistenceConfig", "add_persistence_context",
         2722037293, Godot.Handle (Self), [Persistence_Context_Argument'Address], System.Null_Address);
   end Add_Persistence_Context;

   Remove_Persistence_Context_Bind : Runtime.Method_Cache;

   procedure Remove_Persistence_Context
     (Self                : Godot.OpenXRSpatialContextPersistenceConfig.OpenXRSpatialContextPersistenceConfig;
      Persistence_Context : Godot.RID) is
      Persistence_Context_Argument : aliased constant Godot.RID := Persistence_Context;
   begin
      Runtime.Call (Remove_Persistence_Context_Bind, "OpenXRSpatialContextPersistenceConfig",
         "remove_persistence_context", 2722037293, Godot.Handle (Self), [Persistence_Context_Argument'Address],
         System.Null_Address);
   end Remove_Persistence_Context;

   Get_Persistence_Contexts_Bind : Runtime.Method_Cache;

   function Get_Persistence_Contexts
     (Self : Godot.OpenXRSpatialContextPersistenceConfig.OpenXRSpatialContextPersistenceConfig) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Persistence_Contexts_Bind, "OpenXRSpatialContextPersistenceConfig",
         "get_persistence_contexts", 3995934104, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Persistence_Contexts;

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
         Class := Registry.New_Class (Name, "OpenXRSpatialContextPersistenceConfig", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("OpenXRSpatialContextPersistenceConfig",
        Godot.OpenXRSpatialContextPersistenceConfig.OpenXRSpatialContextPersistenceConfig'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.OpenXRSpatialContextPersistenceConfig;
