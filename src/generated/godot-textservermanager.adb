--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.TextServer;
with Interfaces;
with System;

package body Godot.TextServerManager is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TextServerManager.TextServerManager do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return TextServerManager is
   begin
      return TextServerManager (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "TextServerManager"),
        TextServerManager'Tag, Owned => False));
   end Singleton;

   function Create return TextServerManager'Class is
   begin
      return TextServerManager'Class (Runtime.Construct_Object ("TextServerManager", TextServerManager'Tag));
   end Create;

   Add_Interface_Bind : Runtime.Method_Cache;

   procedure Add_Interface
     (Self            : Godot.TextServerManager.TextServerManager;
      Interface_Value : Godot.TextServer.TextServer'Class) is
      Interface_Value_Argument : aliased constant System.Address := Godot.Handle (Interface_Value);
   begin
      Runtime.Call (Add_Interface_Bind, "TextServerManager", "add_interface", 1799689403,
         Runtime.Not_Null (Godot.Handle (Self)), [Interface_Value_Argument'Address], System.Null_Address);
   end Add_Interface;

   Get_Interface_Count_Bind : Runtime.Method_Cache;

   function Get_Interface_Count (Self : Godot.TextServerManager.TextServerManager) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Interface_Count_Bind, "TextServerManager", "get_interface_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Interface_Count;

   Remove_Interface_Bind : Runtime.Method_Cache;

   procedure Remove_Interface
     (Self            : Godot.TextServerManager.TextServerManager;
      Interface_Value : Godot.TextServer.TextServer'Class) is
      Interface_Value_Argument : aliased constant System.Address := Godot.Handle (Interface_Value);
   begin
      Runtime.Call (Remove_Interface_Bind, "TextServerManager", "remove_interface", 1799689403,
         Runtime.Not_Null (Godot.Handle (Self)), [Interface_Value_Argument'Address], System.Null_Address);
   end Remove_Interface;

   Get_Interface_Bind : Runtime.Method_Cache;

   function Get_Interface
     (Self : Godot.TextServerManager.TextServerManager;
      Idx  : Integer) return Godot.TextServer.TextServer'Class is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Interface_Bind, "TextServerManager", "get_interface", 1672475555,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Godot.TextServer.TextServer'Class (Runtime.Wrap (Result, Godot.TextServer.TextServer'Tag, Owned => True));
   end Get_Interface;

   Get_Interfaces_Bind : Runtime.Method_Cache;

   function Get_Interfaces (Self : Godot.TextServerManager.TextServerManager) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Interfaces_Bind, "TextServerManager", "get_interfaces", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Interfaces;

   Find_Interface_Bind : Runtime.Method_Cache;

   function Find_Interface
     (Self : Godot.TextServerManager.TextServerManager;
      Name : Godot.GString) return Godot.TextServer.TextServer'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Find_Interface_Bind, "TextServerManager", "find_interface", 2240905781,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Godot.TextServer.TextServer'Class (Runtime.Wrap (Result, Godot.TextServer.TextServer'Tag, Owned => True));
   end Find_Interface;

   Set_Primary_Interface_Bind : Runtime.Method_Cache;

   procedure Set_Primary_Interface
     (Self  : Godot.TextServerManager.TextServerManager;
      Index : Godot.TextServer.TextServer'Class) is
      Index_Argument : aliased constant System.Address := Godot.Handle (Index);
   begin
      Runtime.Call (Set_Primary_Interface_Bind, "TextServerManager", "set_primary_interface", 1799689403,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], System.Null_Address);
   end Set_Primary_Interface;

   Get_Primary_Interface_Bind : Runtime.Method_Cache;

   function Get_Primary_Interface
     (Self : Godot.TextServerManager.TextServerManager) return Godot.TextServer.TextServer'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Primary_Interface_Bind, "TextServerManager", "get_primary_interface", 905850878,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.TextServer'Class (Runtime.Wrap (Result, Godot.TextServer.TextServer'Tag, Owned => True));
   end Get_Primary_Interface;

   procedure Add_Interface (Interface_Value : Godot.TextServer.TextServer'Class) is
   begin
      Add_Interface (Singleton, Interface_Value => Interface_Value);
   end Add_Interface;

   function Get_Interface_Count return Integer is
   begin
      return Get_Interface_Count (Singleton);
   end Get_Interface_Count;

   procedure Remove_Interface (Interface_Value : Godot.TextServer.TextServer'Class) is
   begin
      Remove_Interface (Singleton, Interface_Value => Interface_Value);
   end Remove_Interface;

   function Get_Interface (Idx : Integer) return Godot.TextServer.TextServer'Class is
   begin
      return Get_Interface (Singleton, Idx => Idx);
   end Get_Interface;

   function Get_Interfaces return Godot.GArray is
   begin
      return Get_Interfaces (Singleton);
   end Get_Interfaces;

   function Find_Interface (Name : Godot.GString) return Godot.TextServer.TextServer'Class is
   begin
      return Find_Interface (Singleton, Name => Name);
   end Find_Interface;

   procedure Set_Primary_Interface (Index : Godot.TextServer.TextServer'Class) is
   begin
      Set_Primary_Interface (Singleton, Index => Index);
   end Set_Primary_Interface;

   function Get_Primary_Interface return Godot.TextServer.TextServer'Class is
   begin
      return Get_Primary_Interface (Singleton);
   end Get_Primary_Interface;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("TextServerManager", Godot.TextServerManager.TextServerManager'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.TextServerManager;
