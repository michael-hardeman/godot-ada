--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
with Godot.ResourceFormatSaver;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.ResourceSaver is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ResourceSaver.ResourceSaver do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return ResourceSaver is
   begin
      return ResourceSaver (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "ResourceSaver"), ResourceSaver'Tag,
        Counted => False, Owned => False));
   end Singleton;

   function Create return ResourceSaver'Class is
   begin
      return ResourceSaver'Class (Runtime.Construct_Object ("ResourceSaver", ResourceSaver'Tag, Counted => False));
   end Create;

   Save_Bind : Runtime.Method_Cache;

   function Save
     (Self           : Godot.ResourceSaver.ResourceSaver;
      Resource_Value : Godot.Resource.Resource'Class;
      Path           : Godot.GString := +"";
      Flags          : Godot.ResourceSaver.SaverFlags := Godot.ResourceSaver.SaverFlags (0))
     return Godot.Global_Scope.Error is
      Resource_Value_Argument : aliased constant System.Address := Godot.Handle (Resource_Value);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_Bind, "ResourceSaver", "save", 2983274697, Godot.Handle (Self),
         [Resource_Value_Argument'Address, Path.Value.Native'Address, Flags_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save;

   Set_Uid_Bind : Runtime.Method_Cache;

   function Set_Uid
     (Self     : Godot.ResourceSaver.ResourceSaver;
      Resource : Godot.GString;
      Uid      : Long_Long_Integer) return Godot.Global_Scope.Error is
      Uid_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Uid);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Set_Uid_Bind, "ResourceSaver", "set_uid", 993915709, Godot.Handle (Self),
         [Resource.Value.Native'Address, Uid_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Set_Uid;

   Get_Recognized_Extensions_Bind : Runtime.Method_Cache;

   function Get_Recognized_Extensions
     (Self       : Godot.ResourceSaver.ResourceSaver;
      Type_Value : Godot.Resource.Resource'Class) return Godot.PackedStringArray is
      Type_Value_Argument : aliased constant System.Address := Godot.Handle (Type_Value);
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Recognized_Extensions_Bind, "ResourceSaver", "get_recognized_extensions", 4223597960,
         Godot.Handle (Self), [Type_Value_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Recognized_Extensions;

   Add_Resource_Format_Saver_Bind : Runtime.Method_Cache;

   procedure Add_Resource_Format_Saver
     (Self         : Godot.ResourceSaver.ResourceSaver;
      Format_Saver : Godot.ResourceFormatSaver.ResourceFormatSaver'Class;
      At_Front     : Boolean := False) is
      Format_Saver_Argument : aliased constant System.Address := Godot.Handle (Format_Saver);
      At_Front_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (At_Front);
   begin
      Runtime.Call (Add_Resource_Format_Saver_Bind, "ResourceSaver", "add_resource_format_saver", 362894272,
         Godot.Handle (Self), [Format_Saver_Argument'Address, At_Front_Argument'Address], System.Null_Address);
   end Add_Resource_Format_Saver;

   Remove_Resource_Format_Saver_Bind : Runtime.Method_Cache;

   procedure Remove_Resource_Format_Saver
     (Self         : Godot.ResourceSaver.ResourceSaver;
      Format_Saver : Godot.ResourceFormatSaver.ResourceFormatSaver'Class) is
      Format_Saver_Argument : aliased constant System.Address := Godot.Handle (Format_Saver);
   begin
      Runtime.Call (Remove_Resource_Format_Saver_Bind, "ResourceSaver", "remove_resource_format_saver", 3373026878,
         Godot.Handle (Self), [Format_Saver_Argument'Address], System.Null_Address);
   end Remove_Resource_Format_Saver;

   Get_Resource_Id_For_Path_Bind : Runtime.Method_Cache;

   function Get_Resource_Id_For_Path
     (Self     : Godot.ResourceSaver.ResourceSaver;
      Path     : Godot.GString;
      Generate : Boolean := False) return Long_Long_Integer is
      Generate_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Generate);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Resource_Id_For_Path_Bind, "ResourceSaver", "get_resource_id_for_path", 150756522,
         Godot.Handle (Self), [Path.Value.Native'Address, Generate_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Get_Resource_Id_For_Path;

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
         Class := Registry.New_Class (Name, "ResourceSaver", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ResourceSaver", Godot.ResourceSaver.ResourceSaver'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.ResourceSaver;
