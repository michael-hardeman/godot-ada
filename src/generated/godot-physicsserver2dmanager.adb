--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.PhysicsServer2DManager is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicsServer2DManager.PhysicsServer2DManager do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return PhysicsServer2DManager is
   begin
      return PhysicsServer2DManager (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "PhysicsServer2DManager"),
        PhysicsServer2DManager'Tag, Owned => False));
   end Singleton;

   function Create return PhysicsServer2DManager'Class is
   begin
      return PhysicsServer2DManager'Class (Runtime.Construct_Object ("PhysicsServer2DManager",
        PhysicsServer2DManager'Tag));
   end Create;

   Register_Server_Bind : Runtime.Method_Cache;

   procedure Register_Server
     (Self            : Godot.PhysicsServer2DManager.PhysicsServer2DManager;
      Name            : Godot.GString;
      Create_Callback : Godot.Callable) is
   begin
      Runtime.Call (Register_Server_Bind, "PhysicsServer2DManager", "register_server", 2137474292,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Create_Callback.Value.Native'Address],
         System.Null_Address);
   end Register_Server;

   Set_Default_Server_Bind : Runtime.Method_Cache;

   procedure Set_Default_Server
     (Self     : Godot.PhysicsServer2DManager.PhysicsServer2DManager;
      Name     : Godot.GString;
      Priority : Integer) is
      Priority_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Priority);
   begin
      Runtime.Call (Set_Default_Server_Bind, "PhysicsServer2DManager", "set_default_server", 2956805083,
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
      Runtime.Register_Class ("PhysicsServer2DManager", Godot.PhysicsServer2DManager.PhysicsServer2DManager'Tag,
        Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.PhysicsServer2DManager;
