--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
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
      return CryptoKey'Class (Runtime.Construct_Object ("CryptoKey", CryptoKey'Tag));
   end Create;

   Save_Bind : Runtime.Method_Cache;

   function Save
     (Self        : Godot.CryptoKey.CryptoKey;
      Path        : Godot.GString;
      Public_Only : Boolean := False) return Godot.Global_Scope.Error is
      Public_Only_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Public_Only);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_Bind, "CryptoKey", "save", 885841341, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address, Public_Only_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save;

   procedure Save
     (Self        : Godot.CryptoKey.CryptoKey;
      Path        : Godot.GString;
      Public_Only : Boolean := False) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Save (Self => Self, Path => Path,
        Public_Only => Public_Only);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "CryptoKey.save: " & Status_Of_Call'Image;
      end if;
   end Save;

   Load_Bind : Runtime.Method_Cache;

   function Load
     (Self        : Godot.CryptoKey.CryptoKey;
      Path        : Godot.GString;
      Public_Only : Boolean := False) return Godot.Global_Scope.Error is
      Public_Only_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Public_Only);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Bind, "CryptoKey", "load", 885841341, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address, Public_Only_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load;

   procedure Load
     (Self        : Godot.CryptoKey.CryptoKey;
      Path        : Godot.GString;
      Public_Only : Boolean := False) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Load (Self => Self, Path => Path,
        Public_Only => Public_Only);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "CryptoKey.load: " & Status_Of_Call'Image;
      end if;
   end Load;

   Is_Public_Only_Bind : Runtime.Method_Cache;

   function Is_Public_Only (Self : Godot.CryptoKey.CryptoKey) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Public_Only_Bind, "CryptoKey", "is_public_only", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Public_Only;

   Save_To_String_Bind : Runtime.Method_Cache;

   function Save_To_String (Self : Godot.CryptoKey.CryptoKey; Public_Only : Boolean := False) return Godot.GString is
      Public_Only_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Public_Only);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Save_To_String_Bind, "CryptoKey", "save_to_string", 32795936,
         Runtime.Not_Null (Godot.Handle (Self)), [Public_Only_Argument'Address], Result.Value.Native'Address);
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
      Runtime.Call (Load_From_String_Bind, "CryptoKey", "load_from_string", 885841341,
         Runtime.Not_Null (Godot.Handle (Self)), [String_Key.Value.Native'Address, Public_Only_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load_From_String;

   procedure Load_From_String
     (Self        : Godot.CryptoKey.CryptoKey;
      String_Key  : Godot.GString;
      Public_Only : Boolean := False) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Load_From_String (Self => Self, String_Key => String_Key,
        Public_Only => Public_Only);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "CryptoKey.load_from_string: " & Status_Of_Call'Image;
      end if;
   end Load_From_String;

   package body Extension is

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
         Shared.Start_Class;
         if Setup_Local_To_Scene /= null then
            Shared.Add_Virtual ("_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Shared.Add_Virtual ("_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Shared.Add_Virtual ("_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Shared.Add_Virtual ("_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("CryptoKey", Godot.CryptoKey.CryptoKey'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.CryptoKey;
