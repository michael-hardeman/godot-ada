--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.GDExtension;
with Godot.Runtime;
with Interfaces;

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
        GDExtensionManager'Tag, Owned => False));
   end Singleton;

   Load_Extension_Bind : Runtime.Method_Cache;

   function Load_Extension
     (Self : Godot.GDExtensionManager.GDExtensionManager;
      Path : Godot.GString) return Godot.GDExtensionManager.LoadStatus is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Extension_Bind, "GDExtensionManager", "load_extension", 4024158731,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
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
         1565094761, Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address, Init_Func_Argument'Address],
         Result'Address);
      return Godot.GDExtensionManager.LoadStatus'Enum_Val (Result);
   end Load_Extension_From_Function;

   Reload_Extension_Bind : Runtime.Method_Cache;

   function Reload_Extension
     (Self : Godot.GDExtensionManager.GDExtensionManager;
      Path : Godot.GString) return Godot.GDExtensionManager.LoadStatus is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Reload_Extension_Bind, "GDExtensionManager", "reload_extension", 4024158731,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Godot.GDExtensionManager.LoadStatus'Enum_Val (Result);
   end Reload_Extension;

   Unload_Extension_Bind : Runtime.Method_Cache;

   function Unload_Extension
     (Self : Godot.GDExtensionManager.GDExtensionManager;
      Path : Godot.GString) return Godot.GDExtensionManager.LoadStatus is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Unload_Extension_Bind, "GDExtensionManager", "unload_extension", 4024158731,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Godot.GDExtensionManager.LoadStatus'Enum_Val (Result);
   end Unload_Extension;

   Is_Extension_Loaded_Bind : Runtime.Method_Cache;

   function Is_Extension_Loaded
     (Self : Godot.GDExtensionManager.GDExtensionManager;
      Path : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Extension_Loaded_Bind, "GDExtensionManager", "is_extension_loaded", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Extension_Loaded;

   Get_Loaded_Extensions_Bind : Runtime.Method_Cache;

   function Get_Loaded_Extensions (Self : Godot.GDExtensionManager.GDExtensionManager) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Loaded_Extensions_Bind, "GDExtensionManager", "get_loaded_extensions", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Loaded_Extensions;

   Get_Extension_Bind : Runtime.Method_Cache;

   function Get_Extension
     (Self : Godot.GDExtensionManager.GDExtensionManager;
      Path : Godot.GString) return Godot.GDExtension.GDExtension'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Extension_Bind, "GDExtensionManager", "get_extension", 49743343,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Godot.GDExtension.GDExtension'Class (Runtime.Wrap (Result, Godot.GDExtension.GDExtension'Tag,
         Owned => True));
   end Get_Extension;

   function Load_Extension (Path : Godot.GString) return Godot.GDExtensionManager.LoadStatus is
   begin
      return Load_Extension (Singleton, Path => Path);
   end Load_Extension;

   function Load_Extension_From_Function
     (Path      : Godot.GString;
      Init_Func : System.Address) return Godot.GDExtensionManager.LoadStatus is
   begin
      return Load_Extension_From_Function (Singleton, Path => Path, Init_Func => Init_Func);
   end Load_Extension_From_Function;

   function Reload_Extension (Path : Godot.GString) return Godot.GDExtensionManager.LoadStatus is
   begin
      return Reload_Extension (Singleton, Path => Path);
   end Reload_Extension;

   function Unload_Extension (Path : Godot.GString) return Godot.GDExtensionManager.LoadStatus is
   begin
      return Unload_Extension (Singleton, Path => Path);
   end Unload_Extension;

   function Is_Extension_Loaded (Path : Godot.GString) return Boolean is
   begin
      return Is_Extension_Loaded (Singleton, Path => Path);
   end Is_Extension_Loaded;

   function Get_Loaded_Extensions return Godot.PackedStringArray is
   begin
      return Get_Loaded_Extensions (Singleton);
   end Get_Loaded_Extensions;

   function Get_Extension (Path : Godot.GString) return Godot.GDExtension.GDExtension'Class is
   begin
      return Get_Extension (Singleton, Path => Path);
   end Get_Extension;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("GDExtensionManager", Godot.GDExtensionManager.GDExtensionManager'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.GDExtensionManager;
