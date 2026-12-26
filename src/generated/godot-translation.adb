--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;
with Godot.Virtuals.Translation;

package body Godot.Translation is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Translation.Translation do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Translation'Class is
   begin
      return Translation'Class (Runtime.Construct_Object ("Translation", Translation'Tag));
   end Create;

   Set_Locale_Bind : Runtime.Method_Cache;

   procedure Set_Locale (Self : Godot.Translation.Translation; Locale : Godot.GString) is
   begin
      Runtime.Call (Set_Locale_Bind, "Translation", "set_locale", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Locale.Value.Native'Address], System.Null_Address);
   end Set_Locale;

   Get_Locale_Bind : Runtime.Method_Cache;

   function Get_Locale (Self : Godot.Translation.Translation) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Locale_Bind, "Translation", "get_locale", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Locale;

   Add_Message_Bind : Runtime.Method_Cache;

   procedure Add_Message
     (Self           : Godot.Translation.Translation;
      Src_Message    : Godot.StringName;
      Xlated_Message : Godot.StringName;
      Context        : Godot.StringName := "") is
   begin
      Runtime.Call (Add_Message_Bind, "Translation", "add_message", 3898530326,
         Runtime.Not_Null (Godot.Handle (Self)), [Src_Message.Value.Native'Address,
         Xlated_Message.Value.Native'Address, Context.Value.Native'Address], System.Null_Address);
   end Add_Message;

   Add_Plural_Message_Bind : Runtime.Method_Cache;

   procedure Add_Plural_Message
     (Self            : Godot.Translation.Translation;
      Src_Message     : Godot.StringName;
      Xlated_Messages : Godot.PackedStringArray;
      Context         : Godot.StringName := "") is
   begin
      Runtime.Call (Add_Plural_Message_Bind, "Translation", "add_plural_message", 2356982266,
         Runtime.Not_Null (Godot.Handle (Self)), [Src_Message.Value.Native'Address,
         Xlated_Messages.Value.Native'Address, Context.Value.Native'Address], System.Null_Address);
   end Add_Plural_Message;

   Get_Message_Bind : Runtime.Method_Cache;

   function Get_Message
     (Self        : Godot.Translation.Translation;
      Src_Message : Godot.StringName;
      Context     : Godot.StringName := "") return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Message_Bind, "Translation", "get_message", 1829228469,
         Runtime.Not_Null (Godot.Handle (Self)), [Src_Message.Value.Native'Address, Context.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Message;

   Get_Plural_Message_Bind : Runtime.Method_Cache;

   function Get_Plural_Message
     (Self               : Godot.Translation.Translation;
      Src_Message        : Godot.StringName;
      Src_Plural_Message : Godot.StringName;
      N                  : Integer;
      Context            : Godot.StringName := "") return Godot.StringName is
      N_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (N);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Plural_Message_Bind, "Translation", "get_plural_message", 229954002,
         Runtime.Not_Null (Godot.Handle (Self)), [Src_Message.Value.Native'Address,
         Src_Plural_Message.Value.Native'Address, N_Argument'Address, Context.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Plural_Message;

   Erase_Message_Bind : Runtime.Method_Cache;

   procedure Erase_Message
     (Self        : Godot.Translation.Translation;
      Src_Message : Godot.StringName;
      Context     : Godot.StringName := "") is
   begin
      Runtime.Call (Erase_Message_Bind, "Translation", "erase_message", 3959009644,
         Runtime.Not_Null (Godot.Handle (Self)), [Src_Message.Value.Native'Address, Context.Value.Native'Address],
         System.Null_Address);
   end Erase_Message;

   Get_Message_List_Bind : Runtime.Method_Cache;

   function Get_Message_List (Self : Godot.Translation.Translation) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Message_List_Bind, "Translation", "get_message_list", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Message_List;

   Get_Translated_Message_List_Bind : Runtime.Method_Cache;

   function Get_Translated_Message_List (Self : Godot.Translation.Translation) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Translated_Message_List_Bind, "Translation", "get_translated_message_list", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Translated_Message_List;

   Get_Message_Count_Bind : Runtime.Method_Cache;

   function Get_Message_Count (Self : Godot.Translation.Translation) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Message_Count_Bind, "Translation", "get_message_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Message_Count;

   Set_Plural_Rules_Override_Bind : Runtime.Method_Cache;

   procedure Set_Plural_Rules_Override (Self : Godot.Translation.Translation; Rules : Godot.GString) is
   begin
      Runtime.Call (Set_Plural_Rules_Override_Bind, "Translation", "set_plural_rules_override", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Rules.Value.Native'Address], System.Null_Address);
   end Set_Plural_Rules_Override;

   Get_Plural_Rules_Override_Bind : Runtime.Method_Cache;

   function Get_Plural_Rules_Override (Self : Godot.Translation.Translation) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Plural_Rules_Override_Bind, "Translation", "get_plural_rules_override", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Plural_Rules_Override;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Plural_Message_Callback :
        access function
          (Self               : in out Extended;
           Src_Message        : Godot.StringName;
           Src_Plural_Message : Godot.StringName;
           N                  : Integer;
           Context            : Godot.StringName)
          return Godot.StringName := Get_Plural_Message;
      procedure Get_Plural_Message_Thunk
        is new Godot.Virtuals.Translation.Get_Plural_Message
          (Extended, Get_Plural_Message_Callback);
      Get_Message_Callback :
        access function
          (Self        : in out Extended;
           Src_Message : Godot.StringName;
           Context     : Godot.StringName)
          return Godot.StringName := Get_Message;
      procedure Get_Message_Thunk
        is new Godot.Virtuals.Translation.Get_Message
          (Extended, Get_Message_Callback);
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
         if Get_Plural_Message /= null then
            Shared.Add_Virtual ("_get_plural_message", Get_Plural_Message_Thunk'Unrestricted_Access);
         end if;
         if Get_Message /= null then
            Shared.Add_Virtual ("_get_message", Get_Message_Thunk'Unrestricted_Access);
         end if;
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
      Runtime.Register_Class ("Translation", Godot.Translation.Translation'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Translation;
