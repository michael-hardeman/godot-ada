--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.ResourceUID is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ResourceUID.ResourceUID do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return ResourceUID is
   begin
      return ResourceUID (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "ResourceUID"), ResourceUID'Tag,
        Owned => False));
   end Singleton;

   Id_To_Text_Bind : Runtime.Method_Cache;

   function Id_To_Text (Self : Godot.ResourceUID.ResourceUID; Id : Long_Long_Integer) return Godot.GString is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Id_To_Text_Bind, "ResourceUID", "id_to_text", 844755477, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Id_To_Text;

   Text_To_Id_Bind : Runtime.Method_Cache;

   function Text_To_Id (Self : Godot.ResourceUID.ResourceUID; Text_Id : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Text_To_Id_Bind, "ResourceUID", "text_to_id", 1321353865, Runtime.Not_Null (Godot.Handle (Self)),
         [Text_Id.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Text_To_Id;

   Create_Id_Bind : Runtime.Method_Cache;

   function Create_Id (Self : Godot.ResourceUID.ResourceUID) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Id_Bind, "ResourceUID", "create_id", 2455072627, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Create_Id;

   Create_Id_For_Path_Bind : Runtime.Method_Cache;

   function Create_Id_For_Path (Self : Godot.ResourceUID.ResourceUID; Path : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Id_For_Path_Bind, "ResourceUID", "create_id_for_path", 1597066294,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Create_Id_For_Path;

   Has_Id_Bind : Runtime.Method_Cache;

   function Has_Id (Self : Godot.ResourceUID.ResourceUID; Id : Long_Long_Integer) return Boolean is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Id_Bind, "ResourceUID", "has_id", 1116898809, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Id;

   Add_Id_Bind : Runtime.Method_Cache;

   procedure Add_Id
     (Self : Godot.ResourceUID.ResourceUID;
      Id   : Long_Long_Integer;
      Path : Godot.GString) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Add_Id_Bind, "ResourceUID", "add_id", 501894301, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Path.Value.Native'Address], System.Null_Address);
   end Add_Id;

   Set_Id_Bind : Runtime.Method_Cache;

   procedure Set_Id
     (Self : Godot.ResourceUID.ResourceUID;
      Id   : Long_Long_Integer;
      Path : Godot.GString) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Set_Id_Bind, "ResourceUID", "set_id", 501894301, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Path.Value.Native'Address], System.Null_Address);
   end Set_Id;

   Get_Id_Path_Bind : Runtime.Method_Cache;

   function Get_Id_Path (Self : Godot.ResourceUID.ResourceUID; Id : Long_Long_Integer) return Godot.GString is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Id_Path_Bind, "ResourceUID", "get_id_path", 844755477, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Id_Path;

   Remove_Id_Bind : Runtime.Method_Cache;

   procedure Remove_Id (Self : Godot.ResourceUID.ResourceUID; Id : Long_Long_Integer) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Remove_Id_Bind, "ResourceUID", "remove_id", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address], System.Null_Address);
   end Remove_Id;

   Uid_To_Path_Bind : Runtime.Method_Cache;

   function Uid_To_Path (Uid : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Uid_To_Path_Bind, "ResourceUID", "uid_to_path", 1703090593, System.Null_Address,
         [Uid.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Uid_To_Path;

   Path_To_Uid_Bind : Runtime.Method_Cache;

   function Path_To_Uid (Path : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Path_To_Uid_Bind, "ResourceUID", "path_to_uid", 1703090593, System.Null_Address,
         [Path.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Path_To_Uid;

   Ensure_Path_Bind : Runtime.Method_Cache;

   function Ensure_Path (Path_Or_Uid : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Ensure_Path_Bind, "ResourceUID", "ensure_path", 1703090593, System.Null_Address,
         [Path_Or_Uid.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Ensure_Path;

   function Id_To_Text (Id : Long_Long_Integer) return Godot.GString is
   begin
      return Id_To_Text (Singleton, Id => Id);
   end Id_To_Text;

   function Text_To_Id (Text_Id : Godot.GString) return Long_Long_Integer is
   begin
      return Text_To_Id (Singleton, Text_Id => Text_Id);
   end Text_To_Id;

   function Create_Id return Long_Long_Integer is
   begin
      return Create_Id (Singleton);
   end Create_Id;

   function Create_Id_For_Path (Path : Godot.GString) return Long_Long_Integer is
   begin
      return Create_Id_For_Path (Singleton, Path => Path);
   end Create_Id_For_Path;

   function Has_Id (Id : Long_Long_Integer) return Boolean is
   begin
      return Has_Id (Singleton, Id => Id);
   end Has_Id;

   procedure Add_Id (Id : Long_Long_Integer; Path : Godot.GString) is
   begin
      Add_Id (Singleton, Id => Id, Path => Path);
   end Add_Id;

   procedure Set_Id (Id : Long_Long_Integer; Path : Godot.GString) is
   begin
      Set_Id (Singleton, Id => Id, Path => Path);
   end Set_Id;

   function Get_Id_Path (Id : Long_Long_Integer) return Godot.GString is
   begin
      return Get_Id_Path (Singleton, Id => Id);
   end Get_Id_Path;

   procedure Remove_Id (Id : Long_Long_Integer) is
   begin
      Remove_Id (Singleton, Id => Id);
   end Remove_Id;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ResourceUID", Godot.ResourceUID.ResourceUID'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.ResourceUID;
