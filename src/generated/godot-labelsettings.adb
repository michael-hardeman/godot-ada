--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Font;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.LabelSettings is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.LabelSettings.LabelSettings do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return LabelSettings'Class is
   begin
      return LabelSettings'Class (Runtime.Construct_Object ("LabelSettings", LabelSettings'Tag, Counted => True));
   end Create;

   Set_Line_Spacing_Bind : Runtime.Method_Cache;

   procedure Set_Line_Spacing (Self : Godot.LabelSettings.LabelSettings; Spacing : Float) is
      Spacing_Argument : aliased constant Long_Float := Long_Float (Spacing);
   begin
      Runtime.Call (Set_Line_Spacing_Bind, "LabelSettings", "set_line_spacing", 373806689, Godot.Handle (Self),
         [Spacing_Argument'Address], System.Null_Address);
   end Set_Line_Spacing;

   Get_Line_Spacing_Bind : Runtime.Method_Cache;

   function Get_Line_Spacing (Self : Godot.LabelSettings.LabelSettings) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Line_Spacing_Bind, "LabelSettings", "get_line_spacing", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Line_Spacing;

   Set_Paragraph_Spacing_Bind : Runtime.Method_Cache;

   procedure Set_Paragraph_Spacing (Self : Godot.LabelSettings.LabelSettings; Spacing : Float) is
      Spacing_Argument : aliased constant Long_Float := Long_Float (Spacing);
   begin
      Runtime.Call (Set_Paragraph_Spacing_Bind, "LabelSettings", "set_paragraph_spacing", 373806689,
         Godot.Handle (Self), [Spacing_Argument'Address], System.Null_Address);
   end Set_Paragraph_Spacing;

   Get_Paragraph_Spacing_Bind : Runtime.Method_Cache;

   function Get_Paragraph_Spacing (Self : Godot.LabelSettings.LabelSettings) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Paragraph_Spacing_Bind, "LabelSettings", "get_paragraph_spacing", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Paragraph_Spacing;

   Set_Font_Bind : Runtime.Method_Cache;

   procedure Set_Font (Self : Godot.LabelSettings.LabelSettings; Font_Value : Godot.Font.Font'Class) is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
   begin
      Runtime.Call (Set_Font_Bind, "LabelSettings", "set_font", 1262170328, Godot.Handle (Self),
         [Font_Value_Argument'Address], System.Null_Address);
   end Set_Font;

   Get_Font_Bind : Runtime.Method_Cache;

   function Get_Font (Self : Godot.LabelSettings.LabelSettings) return Godot.Font.Font'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Font_Bind, "LabelSettings", "get_font", 3229501585, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.Font.Font'Class (Runtime.Wrap (Result, Godot.Font.Font'Tag, Counted => True, Owned => True));
   end Get_Font;

   Set_Font_Size_Bind : Runtime.Method_Cache;

   procedure Set_Font_Size (Self : Godot.LabelSettings.LabelSettings; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Font_Size_Bind, "LabelSettings", "set_font_size", 1286410249, Godot.Handle (Self),
         [Size_Argument'Address], System.Null_Address);
   end Set_Font_Size;

   Get_Font_Size_Bind : Runtime.Method_Cache;

   function Get_Font_Size (Self : Godot.LabelSettings.LabelSettings) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Font_Size_Bind, "LabelSettings", "get_font_size", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Font_Size;

   Set_Font_Color_Bind : Runtime.Method_Cache;

   procedure Set_Font_Color (Self : Godot.LabelSettings.LabelSettings; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Font_Color_Bind, "LabelSettings", "set_font_color", 2920490490, Godot.Handle (Self),
         [Color_Value_Argument'Address], System.Null_Address);
   end Set_Font_Color;

   Get_Font_Color_Bind : Runtime.Method_Cache;

   function Get_Font_Color (Self : Godot.LabelSettings.LabelSettings) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Font_Color_Bind, "LabelSettings", "get_font_color", 3444240500, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Font_Color;

   Set_Outline_Size_Bind : Runtime.Method_Cache;

   procedure Set_Outline_Size (Self : Godot.LabelSettings.LabelSettings; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Outline_Size_Bind, "LabelSettings", "set_outline_size", 1286410249, Godot.Handle (Self),
         [Size_Argument'Address], System.Null_Address);
   end Set_Outline_Size;

   Get_Outline_Size_Bind : Runtime.Method_Cache;

   function Get_Outline_Size (Self : Godot.LabelSettings.LabelSettings) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Outline_Size_Bind, "LabelSettings", "get_outline_size", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Outline_Size;

   Set_Outline_Color_Bind : Runtime.Method_Cache;

   procedure Set_Outline_Color (Self : Godot.LabelSettings.LabelSettings; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Outline_Color_Bind, "LabelSettings", "set_outline_color", 2920490490, Godot.Handle (Self),
         [Color_Value_Argument'Address], System.Null_Address);
   end Set_Outline_Color;

   Get_Outline_Color_Bind : Runtime.Method_Cache;

   function Get_Outline_Color (Self : Godot.LabelSettings.LabelSettings) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Outline_Color_Bind, "LabelSettings", "get_outline_color", 3444240500, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Outline_Color;

   Set_Shadow_Size_Bind : Runtime.Method_Cache;

   procedure Set_Shadow_Size (Self : Godot.LabelSettings.LabelSettings; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Shadow_Size_Bind, "LabelSettings", "set_shadow_size", 1286410249, Godot.Handle (Self),
         [Size_Argument'Address], System.Null_Address);
   end Set_Shadow_Size;

   Get_Shadow_Size_Bind : Runtime.Method_Cache;

   function Get_Shadow_Size (Self : Godot.LabelSettings.LabelSettings) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Shadow_Size_Bind, "LabelSettings", "get_shadow_size", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Shadow_Size;

   Set_Shadow_Color_Bind : Runtime.Method_Cache;

   procedure Set_Shadow_Color (Self : Godot.LabelSettings.LabelSettings; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Shadow_Color_Bind, "LabelSettings", "set_shadow_color", 2920490490, Godot.Handle (Self),
         [Color_Value_Argument'Address], System.Null_Address);
   end Set_Shadow_Color;

   Get_Shadow_Color_Bind : Runtime.Method_Cache;

   function Get_Shadow_Color (Self : Godot.LabelSettings.LabelSettings) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Shadow_Color_Bind, "LabelSettings", "get_shadow_color", 3444240500, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Shadow_Color;

   Set_Shadow_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Shadow_Offset (Self : Godot.LabelSettings.LabelSettings; Offset : Godot.Vector2) is
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
   begin
      Runtime.Call (Set_Shadow_Offset_Bind, "LabelSettings", "set_shadow_offset", 743155724, Godot.Handle (Self),
         [Offset_Argument'Address], System.Null_Address);
   end Set_Shadow_Offset;

   Get_Shadow_Offset_Bind : Runtime.Method_Cache;

   function Get_Shadow_Offset (Self : Godot.LabelSettings.LabelSettings) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Shadow_Offset_Bind, "LabelSettings", "get_shadow_offset", 3341600327, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Shadow_Offset;

   Get_Stacked_Outline_Count_Bind : Runtime.Method_Cache;

   function Get_Stacked_Outline_Count (Self : Godot.LabelSettings.LabelSettings) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Stacked_Outline_Count_Bind, "LabelSettings", "get_stacked_outline_count", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Stacked_Outline_Count;

   Set_Stacked_Outline_Count_Bind : Runtime.Method_Cache;

   procedure Set_Stacked_Outline_Count (Self : Godot.LabelSettings.LabelSettings; Count : Integer) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Stacked_Outline_Count_Bind, "LabelSettings", "set_stacked_outline_count", 1286410249,
         Godot.Handle (Self), [Count_Argument'Address], System.Null_Address);
   end Set_Stacked_Outline_Count;

   Add_Stacked_Outline_Bind : Runtime.Method_Cache;

   procedure Add_Stacked_Outline (Self : Godot.LabelSettings.LabelSettings; Index : Integer := -1) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Add_Stacked_Outline_Bind, "LabelSettings", "add_stacked_outline", 1025054187, Godot.Handle (Self),
         [Index_Argument'Address], System.Null_Address);
   end Add_Stacked_Outline;

   Move_Stacked_Outline_Bind : Runtime.Method_Cache;

   procedure Move_Stacked_Outline
     (Self        : Godot.LabelSettings.LabelSettings;
      From_Index  : Integer;
      To_Position : Integer) is
      From_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Index);
      To_Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Position);
   begin
      Runtime.Call (Move_Stacked_Outline_Bind, "LabelSettings", "move_stacked_outline", 3937882851,
         Godot.Handle (Self), [From_Index_Argument'Address, To_Position_Argument'Address], System.Null_Address);
   end Move_Stacked_Outline;

   Remove_Stacked_Outline_Bind : Runtime.Method_Cache;

   procedure Remove_Stacked_Outline (Self : Godot.LabelSettings.LabelSettings; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Remove_Stacked_Outline_Bind, "LabelSettings", "remove_stacked_outline", 1286410249,
         Godot.Handle (Self), [Index_Argument'Address], System.Null_Address);
   end Remove_Stacked_Outline;

   Set_Stacked_Outline_Size_Bind : Runtime.Method_Cache;

   procedure Set_Stacked_Outline_Size
     (Self  : Godot.LabelSettings.LabelSettings;
      Index : Integer;
      Size  : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Stacked_Outline_Size_Bind, "LabelSettings", "set_stacked_outline_size", 3937882851,
         Godot.Handle (Self), [Index_Argument'Address, Size_Argument'Address], System.Null_Address);
   end Set_Stacked_Outline_Size;

   Get_Stacked_Outline_Size_Bind : Runtime.Method_Cache;

   function Get_Stacked_Outline_Size (Self : Godot.LabelSettings.LabelSettings; Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Stacked_Outline_Size_Bind, "LabelSettings", "get_stacked_outline_size", 923996154,
         Godot.Handle (Self), [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Stacked_Outline_Size;

   Set_Stacked_Outline_Color_Bind : Runtime.Method_Cache;

   procedure Set_Stacked_Outline_Color
     (Self        : Godot.LabelSettings.LabelSettings;
      Index       : Integer;
      Color_Value : Godot.Color) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Stacked_Outline_Color_Bind, "LabelSettings", "set_stacked_outline_color", 2878471219,
         Godot.Handle (Self), [Index_Argument'Address, Color_Value_Argument'Address], System.Null_Address);
   end Set_Stacked_Outline_Color;

   Get_Stacked_Outline_Color_Bind : Runtime.Method_Cache;

   function Get_Stacked_Outline_Color (Self : Godot.LabelSettings.LabelSettings; Index : Integer) return Godot.Color is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Stacked_Outline_Color_Bind, "LabelSettings", "get_stacked_outline_color", 3457211756,
         Godot.Handle (Self), [Index_Argument'Address], Result'Address);
      return Result;
   end Get_Stacked_Outline_Color;

   Get_Stacked_Shadow_Count_Bind : Runtime.Method_Cache;

   function Get_Stacked_Shadow_Count (Self : Godot.LabelSettings.LabelSettings) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Stacked_Shadow_Count_Bind, "LabelSettings", "get_stacked_shadow_count", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Stacked_Shadow_Count;

   Set_Stacked_Shadow_Count_Bind : Runtime.Method_Cache;

   procedure Set_Stacked_Shadow_Count (Self : Godot.LabelSettings.LabelSettings; Count : Integer) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Stacked_Shadow_Count_Bind, "LabelSettings", "set_stacked_shadow_count", 1286410249,
         Godot.Handle (Self), [Count_Argument'Address], System.Null_Address);
   end Set_Stacked_Shadow_Count;

   Add_Stacked_Shadow_Bind : Runtime.Method_Cache;

   procedure Add_Stacked_Shadow (Self : Godot.LabelSettings.LabelSettings; Index : Integer := -1) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Add_Stacked_Shadow_Bind, "LabelSettings", "add_stacked_shadow", 1025054187, Godot.Handle (Self),
         [Index_Argument'Address], System.Null_Address);
   end Add_Stacked_Shadow;

   Move_Stacked_Shadow_Bind : Runtime.Method_Cache;

   procedure Move_Stacked_Shadow
     (Self        : Godot.LabelSettings.LabelSettings;
      From_Index  : Integer;
      To_Position : Integer) is
      From_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Index);
      To_Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Position);
   begin
      Runtime.Call (Move_Stacked_Shadow_Bind, "LabelSettings", "move_stacked_shadow", 3937882851, Godot.Handle (Self),
         [From_Index_Argument'Address, To_Position_Argument'Address], System.Null_Address);
   end Move_Stacked_Shadow;

   Remove_Stacked_Shadow_Bind : Runtime.Method_Cache;

   procedure Remove_Stacked_Shadow (Self : Godot.LabelSettings.LabelSettings; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Remove_Stacked_Shadow_Bind, "LabelSettings", "remove_stacked_shadow", 1286410249,
         Godot.Handle (Self), [Index_Argument'Address], System.Null_Address);
   end Remove_Stacked_Shadow;

   Set_Stacked_Shadow_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Stacked_Shadow_Offset
     (Self   : Godot.LabelSettings.LabelSettings;
      Index  : Integer;
      Offset : Godot.Vector2) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
   begin
      Runtime.Call (Set_Stacked_Shadow_Offset_Bind, "LabelSettings", "set_stacked_shadow_offset", 163021252,
         Godot.Handle (Self), [Index_Argument'Address, Offset_Argument'Address], System.Null_Address);
   end Set_Stacked_Shadow_Offset;

   Get_Stacked_Shadow_Offset_Bind : Runtime.Method_Cache;

   function Get_Stacked_Shadow_Offset
     (Self  : Godot.LabelSettings.LabelSettings;
      Index : Integer) return Godot.Vector2 is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Stacked_Shadow_Offset_Bind, "LabelSettings", "get_stacked_shadow_offset", 2299179447,
         Godot.Handle (Self), [Index_Argument'Address], Result'Address);
      return Result;
   end Get_Stacked_Shadow_Offset;

   Set_Stacked_Shadow_Color_Bind : Runtime.Method_Cache;

   procedure Set_Stacked_Shadow_Color
     (Self        : Godot.LabelSettings.LabelSettings;
      Index       : Integer;
      Color_Value : Godot.Color) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Stacked_Shadow_Color_Bind, "LabelSettings", "set_stacked_shadow_color", 2878471219,
         Godot.Handle (Self), [Index_Argument'Address, Color_Value_Argument'Address], System.Null_Address);
   end Set_Stacked_Shadow_Color;

   Get_Stacked_Shadow_Color_Bind : Runtime.Method_Cache;

   function Get_Stacked_Shadow_Color (Self : Godot.LabelSettings.LabelSettings; Index : Integer) return Godot.Color is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Stacked_Shadow_Color_Bind, "LabelSettings", "get_stacked_shadow_color", 3457211756,
         Godot.Handle (Self), [Index_Argument'Address], Result'Address);
      return Result;
   end Get_Stacked_Shadow_Color;

   Set_Stacked_Shadow_Outline_Size_Bind : Runtime.Method_Cache;

   procedure Set_Stacked_Shadow_Outline_Size
     (Self  : Godot.LabelSettings.LabelSettings;
      Index : Integer;
      Size  : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Stacked_Shadow_Outline_Size_Bind, "LabelSettings", "set_stacked_shadow_outline_size",
         3937882851, Godot.Handle (Self), [Index_Argument'Address, Size_Argument'Address], System.Null_Address);
   end Set_Stacked_Shadow_Outline_Size;

   Get_Stacked_Shadow_Outline_Size_Bind : Runtime.Method_Cache;

   function Get_Stacked_Shadow_Outline_Size
     (Self  : Godot.LabelSettings.LabelSettings;
      Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Stacked_Shadow_Outline_Size_Bind, "LabelSettings", "get_stacked_shadow_outline_size",
         923996154, Godot.Handle (Self), [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Stacked_Shadow_Outline_Size;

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
         Class := Registry.New_Class (Name, "LabelSettings", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("LabelSettings", Godot.LabelSettings.LabelSettings'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.LabelSettings;
