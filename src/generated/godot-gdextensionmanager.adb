--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.GDExtension;
with Godot.Runtime;
with Interfaces;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.GDExtensionManager is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GDExtensionManager.GDExtensionManager do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return GDExtensionManager is
   begin
      return GDExtensionManager (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "GDExtensionManager"),
        GDExtensionManager'Tag, Counted => False, Owned => False));
   end Singleton;

   Load_Extension_Bind : Runtime.Method_Cache;

   function Load_Extension
     (Self : Godot.GDExtensionManager.GDExtensionManager;
      Path : Godot.GString) return Godot.GDExtensionManager.LoadStatus is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Extension_Bind, "GDExtensionManager", "load_extension", 4024158731, Godot.Handle (Self),
         [Path.Value.Native'Address], Result'Address);
      return Godot.GDExtensionManager.LoadStatus'Enum_Val (Result);
   end Load_Extension;

   Load_Extension_From_Function_Bind : Runtime.Method_Cache;

   function Load_Extension_From_Function
     (Self      : Godot.GDExtensionManager.GDExtensionManager;
      Path      : Godot.GString;
      Init_Func : System.Address) return Godot.GDExtensionManager.LoadStatus is
      Init_Func_Argument : aliased constant System.Address := Init_Func;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Extension_From_Function_Bind, "GDExtensionManager", "load_extension_from_function",
         1565094761, Godot.Handle (Self), [Path.Value.Native'Address, Init_Func_Argument'Address], Result'Address);
      return Godot.GDExtensionManager.LoadStatus'Enum_Val (Result);
   end Load_Extension_From_Function;

   Reload_Extension_Bind : Runtime.Method_Cache;

   function Reload_Extension
     (Self : Godot.GDExtensionManager.GDExtensionManager;
      Path : Godot.GString) return Godot.GDExtensionManager.LoadStatus is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Reload_Extension_Bind, "GDExtensionManager", "reload_extension", 4024158731, Godot.Handle (Self),
         [Path.Value.Native'Address], Result'Address);
      return Godot.GDExtensionManager.LoadStatus'Enum_Val (Result);
   end Reload_Extension;

   Unload_Extension_Bind : Runtime.Method_Cache;

   function Unload_Extension
     (Self : Godot.GDExtensionManager.GDExtensionManager;
      Path : Godot.GString) return Godot.GDExtensionManager.LoadStatus is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Unload_Extension_Bind, "GDExtensionManager", "unload_extension", 4024158731, Godot.Handle (Self),
         [Path.Value.Native'Address], Result'Address);
      return Godot.GDExtensionManager.LoadStatus'Enum_Val (Result);
   end Unload_Extension;

   Is_Extension_Loaded_Bind : Runtime.Method_Cache;

   function Is_Extension_Loaded
     (Self : Godot.GDExtensionManager.GDExtensionManager;
      Path : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Extension_Loaded_Bind, "GDExtensionManager", "is_extension_loaded", 3927539163,
         Godot.Handle (Self), [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Extension_Loaded;

   Get_Loaded_Extensions_Bind : Runtime.Method_Cache;

   function Get_Loaded_Extensions (Self : Godot.GDExtensionManager.GDExtensionManager) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Loaded_Extensions_Bind, "GDExtensionManager", "get_loaded_extensions", 1139954409,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Loaded_Extensions;

   Get_Extension_Bind : Runtime.Method_Cache;

   function Get_Extension
     (Self : Godot.GDExtensionManager.GDExtensionManager;
      Path : Godot.GString) return Godot.GDExtension.GDExtension'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Extension_Bind, "GDExtensionManager", "get_extension", 49743343, Godot.Handle (Self),
         [Path.Value.Native'Address], Result'Address);
      return Godot.GDExtension.GDExtension'Class (Runtime.Wrap (Result, Godot.GDExtension.GDExtension'Tag,
         Counted => True, Owned => True));
   end Get_Extension;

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
         Class := Registry.New_Class (Name, "GDExtensionManager", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("GDExtensionManager", Godot.GDExtensionManager.GDExtensionManager'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.GDExtensionManager;
