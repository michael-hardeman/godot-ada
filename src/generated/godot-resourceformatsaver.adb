--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
with Godot.Runtime;
with Godot.Virtuals;
with System;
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
      return ResourceFormatSaver'Class (Runtime.Construct_Object ("ResourceFormatSaver", ResourceFormatSaver'Tag));
   end Create;

   package body Extension is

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
         Shared.Start_Class;
         if Save /= null then
            Shared.Add_Virtual ("_save", Save_Thunk'Unrestricted_Access);
         end if;
         if Set_Uid /= null then
            Shared.Add_Virtual ("_set_uid", Set_Uid_Thunk'Unrestricted_Access);
         end if;
         if Recognize /= null then
            Shared.Add_Virtual ("_recognize", Recognize_Thunk'Unrestricted_Access);
         end if;
         if Get_Recognized_Extensions /= null then
            Shared.Add_Virtual ("_get_recognized_extensions", Get_Recognized_Extensions_Thunk'Unrestricted_Access);
         end if;
         if Recognize_Path /= null then
            Shared.Add_Virtual ("_recognize_path", Recognize_Path_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ResourceFormatSaver", Godot.ResourceFormatSaver.ResourceFormatSaver'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.ResourceFormatSaver;
