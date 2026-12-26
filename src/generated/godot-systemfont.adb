--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.TextServer;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.SystemFont is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SystemFont.SystemFont do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return SystemFont'Class is
   begin
      return SystemFont'Class (Runtime.Construct_Object ("SystemFont", SystemFont'Tag));
   end Create;

   Set_Antialiasing_Bind : Runtime.Method_Cache;

   procedure Set_Antialiasing (Self : Godot.SystemFont.SystemFont; Antialiasing : Godot.TextServer.FontAntialiasing) is
      Antialiasing_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.FontAntialiasing'Enum_Rep (Antialiasing);
   begin
      Runtime.Call (Set_Antialiasing_Bind, "SystemFont", "set_antialiasing", 1669900,
         Runtime.Not_Null (Godot.Handle (Self)), [Antialiasing_Argument'Address], System.Null_Address);
   end Set_Antialiasing;

   Get_Antialiasing_Bind : Runtime.Method_Cache;

   function Get_Antialiasing (Self : Godot.SystemFont.SystemFont) return Godot.TextServer.FontAntialiasing is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Antialiasing_Bind, "SystemFont", "get_antialiasing", 4262718649,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.FontAntialiasing'Enum_Val (Result);
   end Get_Antialiasing;

   Set_Disable_Embedded_Bitmaps_Bind : Runtime.Method_Cache;

   procedure Set_Disable_Embedded_Bitmaps (Self : Godot.SystemFont.SystemFont; Disable_Embedded_Bitmaps : Boolean) is
      Disable_Embedded_Bitmaps_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Disable_Embedded_Bitmaps);
   begin
      Runtime.Call (Set_Disable_Embedded_Bitmaps_Bind, "SystemFont", "set_disable_embedded_bitmaps", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Disable_Embedded_Bitmaps_Argument'Address], System.Null_Address);
   end Set_Disable_Embedded_Bitmaps;

   Get_Disable_Embedded_Bitmaps_Bind : Runtime.Method_Cache;

   function Get_Disable_Embedded_Bitmaps (Self : Godot.SystemFont.SystemFont) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Disable_Embedded_Bitmaps_Bind, "SystemFont", "get_disable_embedded_bitmaps", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Disable_Embedded_Bitmaps;

   Set_Generate_Mipmaps_Bind : Runtime.Method_Cache;

   procedure Set_Generate_Mipmaps (Self : Godot.SystemFont.SystemFont; Generate_Mipmaps : Boolean) is
      Generate_Mipmaps_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Generate_Mipmaps);
   begin
      Runtime.Call (Set_Generate_Mipmaps_Bind, "SystemFont", "set_generate_mipmaps", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Generate_Mipmaps_Argument'Address], System.Null_Address);
   end Set_Generate_Mipmaps;

   Get_Generate_Mipmaps_Bind : Runtime.Method_Cache;

   function Get_Generate_Mipmaps (Self : Godot.SystemFont.SystemFont) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Generate_Mipmaps_Bind, "SystemFont", "get_generate_mipmaps", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Generate_Mipmaps;

   Set_Allow_System_Fallback_Bind : Runtime.Method_Cache;

   procedure Set_Allow_System_Fallback (Self : Godot.SystemFont.SystemFont; Allow_System_Fallback : Boolean) is
      Allow_System_Fallback_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_System_Fallback);
   begin
      Runtime.Call (Set_Allow_System_Fallback_Bind, "SystemFont", "set_allow_system_fallback", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Allow_System_Fallback_Argument'Address], System.Null_Address);
   end Set_Allow_System_Fallback;

   Is_Allow_System_Fallback_Bind : Runtime.Method_Cache;

   function Is_Allow_System_Fallback (Self : Godot.SystemFont.SystemFont) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Allow_System_Fallback_Bind, "SystemFont", "is_allow_system_fallback", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Allow_System_Fallback;

   Set_Force_Autohinter_Bind : Runtime.Method_Cache;

   procedure Set_Force_Autohinter (Self : Godot.SystemFont.SystemFont; Force_Autohinter : Boolean) is
      Force_Autohinter_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Force_Autohinter);
   begin
      Runtime.Call (Set_Force_Autohinter_Bind, "SystemFont", "set_force_autohinter", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Force_Autohinter_Argument'Address], System.Null_Address);
   end Set_Force_Autohinter;

   Is_Force_Autohinter_Bind : Runtime.Method_Cache;

   function Is_Force_Autohinter (Self : Godot.SystemFont.SystemFont) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Force_Autohinter_Bind, "SystemFont", "is_force_autohinter", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Force_Autohinter;

   Set_Modulate_Color_Glyphs_Bind : Runtime.Method_Cache;

   procedure Set_Modulate_Color_Glyphs (Self : Godot.SystemFont.SystemFont; Modulate : Boolean) is
      Modulate_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Modulate);
   begin
      Runtime.Call (Set_Modulate_Color_Glyphs_Bind, "SystemFont", "set_modulate_color_glyphs", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Modulate_Argument'Address], System.Null_Address);
   end Set_Modulate_Color_Glyphs;

   Is_Modulate_Color_Glyphs_Bind : Runtime.Method_Cache;

   function Is_Modulate_Color_Glyphs (Self : Godot.SystemFont.SystemFont) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Modulate_Color_Glyphs_Bind, "SystemFont", "is_modulate_color_glyphs", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Modulate_Color_Glyphs;

   Set_Hinting_Bind : Runtime.Method_Cache;

   procedure Set_Hinting (Self : Godot.SystemFont.SystemFont; Hinting_Value : Godot.TextServer.Hinting) is
      Hinting_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Hinting'Enum_Rep (Hinting_Value);
   begin
      Runtime.Call (Set_Hinting_Bind, "SystemFont", "set_hinting", 1827459492, Runtime.Not_Null (Godot.Handle (Self)),
         [Hinting_Value_Argument'Address], System.Null_Address);
   end Set_Hinting;

   Get_Hinting_Bind : Runtime.Method_Cache;

   function Get_Hinting (Self : Godot.SystemFont.SystemFont) return Godot.TextServer.Hinting is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Hinting_Bind, "SystemFont", "get_hinting", 3683214614, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.Hinting'Enum_Val (Result);
   end Get_Hinting;

   Set_Subpixel_Positioning_Bind : Runtime.Method_Cache;

   procedure Set_Subpixel_Positioning
     (Self                 : Godot.SystemFont.SystemFont;
      Subpixel_Positioning : Godot.TextServer.SubpixelPositioning) is
      Subpixel_Positioning_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.SubpixelPositioning'Enum_Rep (Subpixel_Positioning);
   begin
      Runtime.Call (Set_Subpixel_Positioning_Bind, "SystemFont", "set_subpixel_positioning", 4225742182,
         Runtime.Not_Null (Godot.Handle (Self)), [Subpixel_Positioning_Argument'Address], System.Null_Address);
   end Set_Subpixel_Positioning;

   Get_Subpixel_Positioning_Bind : Runtime.Method_Cache;

   function Get_Subpixel_Positioning (Self : Godot.SystemFont.SystemFont) return Godot.TextServer.SubpixelPositioning is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Subpixel_Positioning_Bind, "SystemFont", "get_subpixel_positioning", 1069238588,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.SubpixelPositioning'Enum_Val (Result);
   end Get_Subpixel_Positioning;

   Set_Keep_Rounding_Remainders_Bind : Runtime.Method_Cache;

   procedure Set_Keep_Rounding_Remainders (Self : Godot.SystemFont.SystemFont; Keep_Rounding_Remainders : Boolean) is
      Keep_Rounding_Remainders_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Keep_Rounding_Remainders);
   begin
      Runtime.Call (Set_Keep_Rounding_Remainders_Bind, "SystemFont", "set_keep_rounding_remainders", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Keep_Rounding_Remainders_Argument'Address], System.Null_Address);
   end Set_Keep_Rounding_Remainders;

   Get_Keep_Rounding_Remainders_Bind : Runtime.Method_Cache;

   function Get_Keep_Rounding_Remainders (Self : Godot.SystemFont.SystemFont) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Keep_Rounding_Remainders_Bind, "SystemFont", "get_keep_rounding_remainders", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Keep_Rounding_Remainders;

   Set_Multichannel_Signed_Distance_Field_Bind : Runtime.Method_Cache;

   procedure Set_Multichannel_Signed_Distance_Field (Self : Godot.SystemFont.SystemFont; Msdf : Boolean) is
      Msdf_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Msdf);
   begin
      Runtime.Call (Set_Multichannel_Signed_Distance_Field_Bind, "SystemFont",
         "set_multichannel_signed_distance_field", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Msdf_Argument'Address], System.Null_Address);
   end Set_Multichannel_Signed_Distance_Field;

   Is_Multichannel_Signed_Distance_Field_Bind : Runtime.Method_Cache;

   function Is_Multichannel_Signed_Distance_Field (Self : Godot.SystemFont.SystemFont) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Multichannel_Signed_Distance_Field_Bind, "SystemFont", "is_multichannel_signed_distance_field",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Multichannel_Signed_Distance_Field;

   Set_Msdf_Pixel_Range_Bind : Runtime.Method_Cache;

   procedure Set_Msdf_Pixel_Range (Self : Godot.SystemFont.SystemFont; Msdf_Pixel_Range : Integer) is
      Msdf_Pixel_Range_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Msdf_Pixel_Range);
   begin
      Runtime.Call (Set_Msdf_Pixel_Range_Bind, "SystemFont", "set_msdf_pixel_range", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Msdf_Pixel_Range_Argument'Address], System.Null_Address);
   end Set_Msdf_Pixel_Range;

   Get_Msdf_Pixel_Range_Bind : Runtime.Method_Cache;

   function Get_Msdf_Pixel_Range (Self : Godot.SystemFont.SystemFont) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Msdf_Pixel_Range_Bind, "SystemFont", "get_msdf_pixel_range", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Msdf_Pixel_Range;

   Set_Msdf_Size_Bind : Runtime.Method_Cache;

   procedure Set_Msdf_Size (Self : Godot.SystemFont.SystemFont; Msdf_Size : Integer) is
      Msdf_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Msdf_Size);
   begin
      Runtime.Call (Set_Msdf_Size_Bind, "SystemFont", "set_msdf_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Msdf_Size_Argument'Address], System.Null_Address);
   end Set_Msdf_Size;

   Get_Msdf_Size_Bind : Runtime.Method_Cache;

   function Get_Msdf_Size (Self : Godot.SystemFont.SystemFont) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Msdf_Size_Bind, "SystemFont", "get_msdf_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Msdf_Size;

   Set_Oversampling_Bind : Runtime.Method_Cache;

   procedure Set_Oversampling (Self : Godot.SystemFont.SystemFont; Oversampling : Float) is
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Set_Oversampling_Bind, "SystemFont", "set_oversampling", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Oversampling_Argument'Address], System.Null_Address);
   end Set_Oversampling;

   Get_Oversampling_Bind : Runtime.Method_Cache;

   function Get_Oversampling (Self : Godot.SystemFont.SystemFont) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Oversampling_Bind, "SystemFont", "get_oversampling", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Oversampling;

   Get_Font_Names_Bind : Runtime.Method_Cache;

   function Get_Font_Names (Self : Godot.SystemFont.SystemFont) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Font_Names_Bind, "SystemFont", "get_font_names", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Font_Names;

   Set_Font_Names_Bind : Runtime.Method_Cache;

   procedure Set_Font_Names (Self : Godot.SystemFont.SystemFont; Names : Godot.PackedStringArray) is
   begin
      Runtime.Call (Set_Font_Names_Bind, "SystemFont", "set_font_names", 4015028928,
         Runtime.Not_Null (Godot.Handle (Self)), [Names.Value.Native'Address], System.Null_Address);
   end Set_Font_Names;

   Get_Font_Italic_Bind : Runtime.Method_Cache;

   function Get_Font_Italic (Self : Godot.SystemFont.SystemFont) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Font_Italic_Bind, "SystemFont", "get_font_italic", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Font_Italic;

   Set_Font_Italic_Bind : Runtime.Method_Cache;

   procedure Set_Font_Italic (Self : Godot.SystemFont.SystemFont; Italic : Boolean) is
      Italic_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Italic);
   begin
      Runtime.Call (Set_Font_Italic_Bind, "SystemFont", "set_font_italic", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Italic_Argument'Address], System.Null_Address);
   end Set_Font_Italic;

   Set_Font_Weight_Bind : Runtime.Method_Cache;

   procedure Set_Font_Weight (Self : Godot.SystemFont.SystemFont; Weight : Integer) is
      Weight_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Weight);
   begin
      Runtime.Call (Set_Font_Weight_Bind, "SystemFont", "set_font_weight", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Weight_Argument'Address], System.Null_Address);
   end Set_Font_Weight;

   Set_Font_Stretch_Bind : Runtime.Method_Cache;

   procedure Set_Font_Stretch (Self : Godot.SystemFont.SystemFont; Stretch : Integer) is
      Stretch_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Stretch);
   begin
      Runtime.Call (Set_Font_Stretch_Bind, "SystemFont", "set_font_stretch", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Stretch_Argument'Address], System.Null_Address);
   end Set_Font_Stretch;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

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
         Class := Registry.New_Class (Name, "SystemFont", New_Instance'Unrestricted_Access,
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
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("SystemFont", Godot.SystemFont.SystemFont'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.SystemFont;
