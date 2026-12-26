--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.NavigationServer3DManager is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.NavigationServer3DManager.NavigationServer3DManager do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return NavigationServer3DManager is
   begin
      return NavigationServer3DManager (Runtime.Wrap (Runtime.Singleton (Singleton_Object,
        "NavigationServer3DManager"), NavigationServer3DManager'Tag, Counted => False, Owned => False));
   end Singleton;

   function Create return NavigationServer3DManager'Class is
   begin
      return NavigationServer3DManager'Class (Runtime.Construct_Object ("NavigationServer3DManager",
        NavigationServer3DManager'Tag, Counted => False));
   end Create;

   Register_Server_Bind : Runtime.Method_Cache;

   procedure Register_Server
     (Self            : Godot.NavigationServer3DManager.NavigationServer3DManager;
      Name            : Godot.GString;
      Create_Callback : Godot.Callable) is
   begin
      Runtime.Call (Register_Server_Bind, "NavigationServer3DManager", "register_server", 2137474292,
         Godot.Handle (Self), [Name.Value.Native'Address, Create_Callback.Value.Native'Address], System.Null_Address);
   end Register_Server;

   Set_Default_Server_Bind : Runtime.Method_Cache;

   procedure Set_Default_Server
     (Self     : Godot.NavigationServer3DManager.NavigationServer3DManager;
      Name     : Godot.GString;
      Priority : Integer) is
      Priority_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Priority);
   begin
      Runtime.Call (Set_Default_Server_Bind, "NavigationServer3DManager", "set_default_server", 2956805083,
         Godot.Handle (Self), [Name.Value.Native'Address, Priority_Argument'Address], System.Null_Address);
   end Set_Default_Server;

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
         Class := Registry.New_Class (Name, "NavigationServer3DManager", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("NavigationServer3DManager",
        Godot.NavigationServer3DManager.NavigationServer3DManager'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.NavigationServer3DManager;
