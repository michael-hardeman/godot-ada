--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStream;
with Godot.Font;
with Godot.Runtime;
with Godot.StyleBox;
with Godot.Texture2D;
with Godot.Theme;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.ThemeDB is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ThemeDB.ThemeDB do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return ThemeDB is
   begin
      return ThemeDB (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "ThemeDB"), ThemeDB'Tag, Counted => False,
        Owned => False));
   end Singleton;

   function Create return ThemeDB'Class is
   begin
      return ThemeDB'Class (Runtime.Construct_Object ("ThemeDB", ThemeDB'Tag, Counted => False));
   end Create;

   Get_Default_Theme_Bind : Runtime.Method_Cache;

   function Get_Default_Theme (Self : Godot.ThemeDB.ThemeDB) return Godot.Theme.Theme'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Default_Theme_Bind, "ThemeDB", "get_default_theme", 754276358, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Theme.Theme'Class (Runtime.Wrap (Result, Godot.Theme.Theme'Tag, Counted => True, Owned => True));
   end Get_Default_Theme;

   Get_Project_Theme_Bind : Runtime.Method_Cache;

   function Get_Project_Theme (Self : Godot.ThemeDB.ThemeDB) return Godot.Theme.Theme'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Project_Theme_Bind, "ThemeDB", "get_project_theme", 754276358, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Theme.Theme'Class (Runtime.Wrap (Result, Godot.Theme.Theme'Tag, Counted => True, Owned => True));
   end Get_Project_Theme;

   Set_Fallback_Base_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Fallback_Base_Scale (Self : Godot.ThemeDB.ThemeDB; Base_Scale : Float) is
      Base_Scale_Argument : aliased constant Long_Float := Long_Float (Base_Scale);
   begin
      Runtime.Call (Set_Fallback_Base_Scale_Bind, "ThemeDB", "set_fallback_base_scale", 373806689,
         Godot.Handle (Self), [Base_Scale_Argument'Address], System.Null_Address);
   end Set_Fallback_Base_Scale;

   Get_Fallback_Base_Scale_Bind : Runtime.Method_Cache;

   function Get_Fallback_Base_Scale (Self : Godot.ThemeDB.ThemeDB) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fallback_Base_Scale_Bind, "ThemeDB", "get_fallback_base_scale", 191475506,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fallback_Base_Scale;

   Set_Fallback_Font_Bind : Runtime.Method_Cache;

   procedure Set_Fallback_Font (Self : Godot.ThemeDB.ThemeDB; Font_Value : Godot.Font.Font'Class) is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
   begin
      Runtime.Call (Set_Fallback_Font_Bind, "ThemeDB", "set_fallback_font", 1262170328, Godot.Handle (Self),
         [Font_Value_Argument'Address], System.Null_Address);
   end Set_Fallback_Font;

   Get_Fallback_Font_Bind : Runtime.Method_Cache;

   function Get_Fallback_Font (Self : Godot.ThemeDB.ThemeDB) return Godot.Font.Font'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Fallback_Font_Bind, "ThemeDB", "get_fallback_font", 3656929885, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Font.Font'Class (Runtime.Wrap (Result, Godot.Font.Font'Tag, Counted => True, Owned => True));
   end Get_Fallback_Font;

   Set_Fallback_Font_Size_Bind : Runtime.Method_Cache;

   procedure Set_Fallback_Font_Size (Self : Godot.ThemeDB.ThemeDB; Font_Size : Integer) is
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
   begin
      Runtime.Call (Set_Fallback_Font_Size_Bind, "ThemeDB", "set_fallback_font_size", 1286410249, Godot.Handle (Self),
         [Font_Size_Argument'Address], System.Null_Address);
   end Set_Fallback_Font_Size;

   Get_Fallback_Font_Size_Bind : Runtime.Method_Cache;

   function Get_Fallback_Font_Size (Self : Godot.ThemeDB.ThemeDB) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Fallback_Font_Size_Bind, "ThemeDB", "get_fallback_font_size", 2455072627, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Fallback_Font_Size;

   Set_Fallback_Icon_Bind : Runtime.Method_Cache;

   procedure Set_Fallback_Icon (Self : Godot.ThemeDB.ThemeDB; Icon : Godot.Texture2D.Texture2D'Class) is
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
   begin
      Runtime.Call (Set_Fallback_Icon_Bind, "ThemeDB", "set_fallback_icon", 4051416890, Godot.Handle (Self),
         [Icon_Argument'Address], System.Null_Address);
   end Set_Fallback_Icon;

   Get_Fallback_Icon_Bind : Runtime.Method_Cache;

   function Get_Fallback_Icon (Self : Godot.ThemeDB.ThemeDB) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Fallback_Icon_Bind, "ThemeDB", "get_fallback_icon", 255860311, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Counted => True,
         Owned => True));
   end Get_Fallback_Icon;

   Set_Fallback_Stylebox_Bind : Runtime.Method_Cache;

   procedure Set_Fallback_Stylebox (Self : Godot.ThemeDB.ThemeDB; Stylebox_Value : Godot.StyleBox.StyleBox'Class) is
      Stylebox_Value_Argument : aliased constant System.Address := Godot.Handle (Stylebox_Value);
   begin
      Runtime.Call (Set_Fallback_Stylebox_Bind, "ThemeDB", "set_fallback_stylebox", 2797200388, Godot.Handle (Self),
         [Stylebox_Value_Argument'Address], System.Null_Address);
   end Set_Fallback_Stylebox;

   Get_Fallback_Stylebox_Bind : Runtime.Method_Cache;

   function Get_Fallback_Stylebox (Self : Godot.ThemeDB.ThemeDB) return Godot.StyleBox.StyleBox'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Fallback_Stylebox_Bind, "ThemeDB", "get_fallback_stylebox", 496040854, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.StyleBox.StyleBox'Class (Runtime.Wrap (Result, Godot.StyleBox.StyleBox'Tag, Counted => True,
         Owned => True));
   end Get_Fallback_Stylebox;

   Set_Fallback_Sound_Bind : Runtime.Method_Cache;

   procedure Set_Fallback_Sound (Self : Godot.ThemeDB.ThemeDB; Audio : Godot.AudioStream.AudioStream'Class) is
      Audio_Argument : aliased constant System.Address := Godot.Handle (Audio);
   begin
      Runtime.Call (Set_Fallback_Sound_Bind, "ThemeDB", "set_fallback_sound", 2210767741, Godot.Handle (Self),
         [Audio_Argument'Address], System.Null_Address);
   end Set_Fallback_Sound;

   Get_Fallback_Sound_Bind : Runtime.Method_Cache;

   function Get_Fallback_Sound (Self : Godot.ThemeDB.ThemeDB) return Godot.AudioStream.AudioStream'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Fallback_Sound_Bind, "ThemeDB", "get_fallback_sound", 1183832186, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AudioStream.AudioStream'Class (Runtime.Wrap (Result, Godot.AudioStream.AudioStream'Tag,
         Counted => True, Owned => True));
   end Get_Fallback_Sound;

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
         Class := Registry.New_Class (Name, "ThemeDB", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ThemeDB", Godot.ThemeDB.ThemeDB'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.ThemeDB;
