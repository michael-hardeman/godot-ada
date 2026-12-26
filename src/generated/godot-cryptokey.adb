--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.CryptoKey is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.CryptoKey.CryptoKey do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return CryptoKey'Class is
   begin
      return CryptoKey'Class (Runtime.Construct_Object ("CryptoKey", CryptoKey'Tag, Counted => True));
   end Create;

   Save_Bind : Runtime.Method_Cache;

   function Save
     (Self        : Godot.CryptoKey.CryptoKey;
      Path        : Godot.GString;
      Public_Only : Boolean := False) return Godot.Global_Scope.Error is
      Public_Only_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Public_Only);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_Bind, "CryptoKey", "save", 885841341, Godot.Handle (Self), [Path.Value.Native'Address,
         Public_Only_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save;

   Load_Bind : Runtime.Method_Cache;

   function Load
     (Self        : Godot.CryptoKey.CryptoKey;
      Path        : Godot.GString;
      Public_Only : Boolean := False) return Godot.Global_Scope.Error is
      Public_Only_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Public_Only);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Bind, "CryptoKey", "load", 885841341, Godot.Handle (Self), [Path.Value.Native'Address,
         Public_Only_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load;

   Is_Public_Only_Bind : Runtime.Method_Cache;

   function Is_Public_Only (Self : Godot.CryptoKey.CryptoKey) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Public_Only_Bind, "CryptoKey", "is_public_only", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Public_Only;

   Save_To_String_Bind : Runtime.Method_Cache;

   function Save_To_String (Self : Godot.CryptoKey.CryptoKey; Public_Only : Boolean := False) return Godot.GString is
      Public_Only_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Public_Only);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Save_To_String_Bind, "CryptoKey", "save_to_string", 32795936, Godot.Handle (Self),
         [Public_Only_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Save_To_String;

   Load_From_String_Bind : Runtime.Method_Cache;

   function Load_From_String
     (Self        : Godot.CryptoKey.CryptoKey;
      String_Key  : Godot.GString;
      Public_Only : Boolean := False) return Godot.Global_Scope.Error is
      Public_Only_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Public_Only);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_From_String_Bind, "CryptoKey", "load_from_string", 885841341, Godot.Handle (Self),
         [String_Key.Value.Native'Address, Public_Only_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load_From_String;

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
      Setup_Local_To_Scene_Callback :
        access procedure
          (Self : in out Extended) := Setup_Local_To_Scene;
      procedure Setup_Local_To_Scene_Thunk
        is new Godot.Virtuals.Resource.Setup_Local_To_Scene
          (Extended, Setup_Local_To_Scene_Callback);
      Get_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Rid;
      procedure Get_Rid_Thunk
        is new Godot.Virtuals.Resource.Get_Rid
          (Extended, Get_Rid_Callback);
      Reset_State_Callback :
        access procedure
          (Self : in out Extended) := Reset_State;
      procedure Reset_State_Thunk
        is new Godot.Virtuals.Resource.Reset_State
          (Extended, Reset_State_Callback);
      Set_Path_Cache_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Set_Path_Cache;
      procedure Set_Path_Cache_Thunk
        is new Godot.Virtuals.Resource.Set_Path_Cache
          (Extended, Set_Path_Cache_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "CryptoKey", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Setup_Local_To_Scene /= null then
            Registry.Add_Virtual (Class, "_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Registry.Add_Virtual (Class, "_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Registry.Add_Virtual (Class, "_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Registry.Add_Virtual (Class, "_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("CryptoKey", Godot.CryptoKey.CryptoKey'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.CryptoKey;
