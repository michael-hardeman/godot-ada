--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.ResourceFormatSaver;

package body Godot.ResourceFormatSaver is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ResourceFormatSaver.ResourceFormatSaver do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ResourceFormatSaver'Class is
   begin
      return ResourceFormatSaver'Class (Runtime.Construct_Object ("ResourceFormatSaver", ResourceFormatSaver'Tag,
        Counted => True));
   end Create;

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
      Save_Callback :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class;
           Path           : Godot.GString;
           Flags          : Interfaces.Unsigned_32)
          return Godot.Global_Scope.Error := Save;
      procedure Save_Thunk
        is new Godot.Virtuals.ResourceFormatSaver.Save
          (Extended, Save_Callback);
      Set_Uid_Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString;
           Uid  : Long_Long_Integer)
          return Godot.Global_Scope.Error := Set_Uid;
      procedure Set_Uid_Thunk
        is new Godot.Virtuals.ResourceFormatSaver.Set_Uid
          (Extended, Set_Uid_Callback);
      Recognize_Callback :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class)
          return Boolean := Recognize;
      procedure Recognize_Thunk
        is new Godot.Virtuals.ResourceFormatSaver.Recognize
          (Extended, Recognize_Callback);
      Get_Recognized_Extensions_Callback :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class)
          return Godot.PackedStringArray := Get_Recognized_Extensions;
      procedure Get_Recognized_Extensions_Thunk
        is new Godot.Virtuals.ResourceFormatSaver.Get_Recognized_Extensions
          (Extended, Get_Recognized_Extensions_Callback);
      Recognize_Path_Callback :
        access function
          (Self           : in out Extended;
           Resource_Value : Godot.Resource.Resource'Class;
           Path           : Godot.GString)
          return Boolean := Recognize_Path;
      procedure Recognize_Path_Thunk
        is new Godot.Virtuals.ResourceFormatSaver.Recognize_Path
          (Extended, Recognize_Path_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "ResourceFormatSaver", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Save /= null then
            Registry.Add_Virtual (Class, "_save", Save_Thunk'Unrestricted_Access);
         end if;
         if Set_Uid /= null then
            Registry.Add_Virtual (Class, "_set_uid", Set_Uid_Thunk'Unrestricted_Access);
         end if;
         if Recognize /= null then
            Registry.Add_Virtual (Class, "_recognize", Recognize_Thunk'Unrestricted_Access);
         end if;
         if Get_Recognized_Extensions /= null then
            Registry.Add_Virtual (Class, "_get_recognized_extensions",
              Get_Recognized_Extensions_Thunk'Unrestricted_Access);
         end if;
         if Recognize_Path /= null then
            Registry.Add_Virtual (Class, "_recognize_path", Recognize_Path_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ResourceFormatSaver", Godot.ResourceFormatSaver.ResourceFormatSaver'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.ResourceFormatSaver;
