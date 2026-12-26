--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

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
        "NavigationServer3DManager"), NavigationServer3DManager'Tag, Owned => False));
   end Singleton;

   function Create return NavigationServer3DManager'Class is
   begin
      return NavigationServer3DManager'Class (Runtime.Construct_Object ("NavigationServer3DManager",
        NavigationServer3DManager'Tag));
   end Create;

   Register_Server_Bind : Runtime.Method_Cache;

   procedure Register_Server
     (Self            : Godot.NavigationServer3DManager.NavigationServer3DManager;
      Name            : Godot.GString;
      Create_Callback : Godot.Callable) is
   begin
      Runtime.Call (Register_Server_Bind, "NavigationServer3DManager", "register_server", 2137474292,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Create_Callback.Value.Native'Address],
         System.Null_Address);
   end Register_Server;

   Set_Default_Server_Bind : Runtime.Method_Cache;

   procedure Set_Default_Server
     (Self     : Godot.NavigationServer3DManager.NavigationServer3DManager;
      Name     : Godot.GString;
      Priority : Integer) is
      Priority_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Priority);
   begin
      Runtime.Call (Set_Default_Server_Bind, "NavigationServer3DManager", "set_default_server", 2956805083,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Priority_Argument'Address],
         System.Null_Address);
   end Set_Default_Server;

   procedure Register_Server (Name : Godot.GString; Create_Callback : Godot.Callable) is
   begin
      Register_Server (Singleton, Name => Name, Create_Callback => Create_Callback);
   end Register_Server;

   procedure Set_Default_Server (Name : Godot.GString; Priority : Integer) is
   begin
      Set_Default_Server (Singleton, Name => Name, Priority => Priority);
   end Set_Default_Server;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("NavigationServer3DManager",
        Godot.NavigationServer3DManager.NavigationServer3DManager'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.NavigationServer3DManager;
