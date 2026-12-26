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

package body Godot.InputEventKey is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.InputEventKey.InputEventKey do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return InputEventKey'Class is
   begin
      return InputEventKey'Class (Runtime.Construct_Object ("InputEventKey", InputEventKey'Tag, Counted => True));
   end Create;

   Set_Pressed_Bind : Runtime.Method_Cache;

   procedure Set_Pressed (Self : Godot.InputEventKey.InputEventKey; Pressed : Boolean) is
      Pressed_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Pressed);
   begin
      Runtime.Call (Set_Pressed_Bind, "InputEventKey", "set_pressed", 2586408642, Godot.Handle (Self),
         [Pressed_Argument'Address], System.Null_Address);
   end Set_Pressed;

   Set_Keycode_Bind : Runtime.Method_Cache;

   procedure Set_Keycode (Self : Godot.InputEventKey.InputEventKey; Keycode : Godot.Global_Scope.Key) is
      Keycode_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Keycode);
   begin
      Runtime.Call (Set_Keycode_Bind, "InputEventKey", "set_keycode", 888074362, Godot.Handle (Self),
         [Keycode_Argument'Address], System.Null_Address);
   end Set_Keycode;

   Get_Keycode_Bind : Runtime.Method_Cache;

   function Get_Keycode (Self : Godot.InputEventKey.InputEventKey) return Godot.Global_Scope.Key is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Keycode_Bind, "InputEventKey", "get_keycode", 1585896689, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Key'Enum_Val (Result);
   end Get_Keycode;

   Set_Physical_Keycode_Bind : Runtime.Method_Cache;

   procedure Set_Physical_Keycode
     (Self             : Godot.InputEventKey.InputEventKey;
      Physical_Keycode : Godot.Global_Scope.Key) is
      Physical_Keycode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.Key'Enum_Rep (Physical_Keycode);
   begin
      Runtime.Call (Set_Physical_Keycode_Bind, "InputEventKey", "set_physical_keycode", 888074362,
         Godot.Handle (Self), [Physical_Keycode_Argument'Address], System.Null_Address);
   end Set_Physical_Keycode;

   Get_Physical_Keycode_Bind : Runtime.Method_Cache;

   function Get_Physical_Keycode (Self : Godot.InputEventKey.InputEventKey) return Godot.Global_Scope.Key is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Physical_Keycode_Bind, "InputEventKey", "get_physical_keycode", 1585896689,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Key'Enum_Val (Result);
   end Get_Physical_Keycode;

   Set_Key_Label_Bind : Runtime.Method_Cache;

   procedure Set_Key_Label (Self : Godot.InputEventKey.InputEventKey; Key_Label : Godot.Global_Scope.Key) is
      Key_Label_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Key_Label);
   begin
      Runtime.Call (Set_Key_Label_Bind, "InputEventKey", "set_key_label", 888074362, Godot.Handle (Self),
         [Key_Label_Argument'Address], System.Null_Address);
   end Set_Key_Label;

   Get_Key_Label_Bind : Runtime.Method_Cache;

   function Get_Key_Label (Self : Godot.InputEventKey.InputEventKey) return Godot.Global_Scope.Key is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Key_Label_Bind, "InputEventKey", "get_key_label", 1585896689, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Key'Enum_Val (Result);
   end Get_Key_Label;

   Set_Unicode_Bind : Runtime.Method_Cache;

   procedure Set_Unicode (Self : Godot.InputEventKey.InputEventKey; Unicode : Wide_Wide_Character) is
      Unicode_Argument : aliased constant Interfaces.Integer_64 := Wide_Wide_Character'Pos (Unicode);
   begin
      Runtime.Call (Set_Unicode_Bind, "InputEventKey", "set_unicode", 1286410249, Godot.Handle (Self),
         [Unicode_Argument'Address], System.Null_Address);
   end Set_Unicode;

   Get_Unicode_Bind : Runtime.Method_Cache;

   function Get_Unicode (Self : Godot.InputEventKey.InputEventKey) return Wide_Wide_Character is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Unicode_Bind, "InputEventKey", "get_unicode", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Wide_Wide_Character'Val (Result);
   end Get_Unicode;

   Set_Location_Bind : Runtime.Method_Cache;

   procedure Set_Location (Self : Godot.InputEventKey.InputEventKey; Location : Godot.Global_Scope.KeyLocation) is
      Location_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.KeyLocation'Enum_Rep (Location);
   begin
      Runtime.Call (Set_Location_Bind, "InputEventKey", "set_location", 634453155, Godot.Handle (Self),
         [Location_Argument'Address], System.Null_Address);
   end Set_Location;

   Get_Location_Bind : Runtime.Method_Cache;

   function Get_Location (Self : Godot.InputEventKey.InputEventKey) return Godot.Global_Scope.KeyLocation is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Location_Bind, "InputEventKey", "get_location", 211810873, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.KeyLocation'Enum_Val (Result);
   end Get_Location;

   Set_Echo_Bind : Runtime.Method_Cache;

   procedure Set_Echo (Self : Godot.InputEventKey.InputEventKey; Echo : Boolean) is
      Echo_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Echo);
   begin
      Runtime.Call (Set_Echo_Bind, "InputEventKey", "set_echo", 2586408642, Godot.Handle (Self),
         [Echo_Argument'Address], System.Null_Address);
   end Set_Echo;

   Get_Keycode_With_Modifiers_Bind : Runtime.Method_Cache;

   function Get_Keycode_With_Modifiers (Self : Godot.InputEventKey.InputEventKey) return Godot.Global_Scope.Key is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Keycode_With_Modifiers_Bind, "InputEventKey", "get_keycode_with_modifiers", 1585896689,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Key'Enum_Val (Result);
   end Get_Keycode_With_Modifiers;

   Get_Physical_Keycode_With_Modifiers_Bind : Runtime.Method_Cache;

   function Get_Physical_Keycode_With_Modifiers
     (Self : Godot.InputEventKey.InputEventKey) return Godot.Global_Scope.Key is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Physical_Keycode_With_Modifiers_Bind, "InputEventKey", "get_physical_keycode_with_modifiers",
         1585896689, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Key'Enum_Val (Result);
   end Get_Physical_Keycode_With_Modifiers;

   Get_Key_Label_With_Modifiers_Bind : Runtime.Method_Cache;

   function Get_Key_Label_With_Modifiers (Self : Godot.InputEventKey.InputEventKey) return Godot.Global_Scope.Key is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Key_Label_With_Modifiers_Bind, "InputEventKey", "get_key_label_with_modifiers", 1585896689,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Key'Enum_Val (Result);
   end Get_Key_Label_With_Modifiers;

   As_Text_Keycode_Bind : Runtime.Method_Cache;

   function As_Text_Keycode (Self : Godot.InputEventKey.InputEventKey) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (As_Text_Keycode_Bind, "InputEventKey", "as_text_keycode", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end As_Text_Keycode;

   As_Text_Physical_Keycode_Bind : Runtime.Method_Cache;

   function As_Text_Physical_Keycode (Self : Godot.InputEventKey.InputEventKey) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (As_Text_Physical_Keycode_Bind, "InputEventKey", "as_text_physical_keycode", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end As_Text_Physical_Keycode;

   As_Text_Key_Label_Bind : Runtime.Method_Cache;

   function As_Text_Key_Label (Self : Godot.InputEventKey.InputEventKey) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (As_Text_Key_Label_Bind, "InputEventKey", "as_text_key_label", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end As_Text_Key_Label;

   As_Text_Location_Bind : Runtime.Method_Cache;

   function As_Text_Location (Self : Godot.InputEventKey.InputEventKey) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (As_Text_Location_Bind, "InputEventKey", "as_text_location", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end As_Text_Location;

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
         Class := Registry.New_Class (Name, "InputEventKey", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("InputEventKey", Godot.InputEventKey.InputEventKey'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.InputEventKey;
