--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RDTextureFormat;
with Godot.RDTextureView;
with Godot.RenderingDevice;
with Godot.RenderingServer;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.RenderSceneBuffersRD is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RenderSceneBuffersRD'Class is
   begin
      return RenderSceneBuffersRD'Class (Runtime.Construct_Object ("RenderSceneBuffersRD", RenderSceneBuffersRD'Tag));
   end Create;

   Has_Texture_Bind : Runtime.Method_Cache;

   function Has_Texture
     (Self    : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context : Godot.StringName;
      Name    : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Texture_Bind, "RenderSceneBuffersRD", "has_texture", 471820014,
         Runtime.Not_Null (Godot.Handle (Self)), [Context.Value.Native'Address, Name.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Has_Texture;

   Create_Texture_Bind : Runtime.Method_Cache;

   function Create_Texture
     (Self            : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context         : Godot.StringName;
      Name            : Godot.StringName;
      Data_Format     : Godot.RenderingDevice.DataFormat;
      Usage_Bits      : Interfaces.Unsigned_32;
      Texture_Samples : Godot.RenderingDevice.TextureSamples;
      Size            : Godot.Vector2i;
      Layers          : Interfaces.Unsigned_32;
      Mipmaps         : Interfaces.Unsigned_32;
      Unique          : Boolean;
      Discardable     : Boolean) return Godot.RID is
      Data_Format_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.DataFormat'Enum_Rep (Data_Format);
      Usage_Bits_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Usage_Bits);
      Texture_Samples_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.TextureSamples'Enum_Rep (Texture_Samples);
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layers);
      Mipmaps_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mipmaps);
      Unique_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Unique);
      Discardable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Discardable);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Create_Texture_Bind, "RenderSceneBuffersRD", "create_texture", 2950875024,
         Runtime.Not_Null (Godot.Handle (Self)), [Context.Value.Native'Address, Name.Value.Native'Address,
         Data_Format_Argument'Address, Usage_Bits_Argument'Address, Texture_Samples_Argument'Address,
         Size_Argument'Address, Layers_Argument'Address, Mipmaps_Argument'Address, Unique_Argument'Address,
         Discardable_Argument'Address], Result'Address);
      return Result;
   end Create_Texture;

   Create_Texture_From_Format_Bind : Runtime.Method_Cache;

   function Create_Texture_From_Format
     (Self    : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context : Godot.StringName;
      Name    : Godot.StringName;
      Format  : Godot.RDTextureFormat.RDTextureFormat'Class;
      View    : Godot.RDTextureView.RDTextureView'Class;
      Unique  : Boolean) return Godot.RID is
      Format_Argument : aliased constant System.Address := Godot.Handle (Format);
      View_Argument : aliased constant System.Address := Godot.Handle (View);
      Unique_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Unique);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Create_Texture_From_Format_Bind, "RenderSceneBuffersRD", "create_texture_from_format", 3344669382,
         Runtime.Not_Null (Godot.Handle (Self)), [Context.Value.Native'Address, Name.Value.Native'Address,
         Format_Argument'Address, View_Argument'Address, Unique_Argument'Address], Result'Address);
      return Result;
   end Create_Texture_From_Format;

   Create_Texture_View_Bind : Runtime.Method_Cache;

   function Create_Texture_View
     (Self      : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context   : Godot.StringName;
      Name      : Godot.StringName;
      View_Name : Godot.StringName;
      View      : Godot.RDTextureView.RDTextureView'Class) return Godot.RID is
      View_Argument : aliased constant System.Address := Godot.Handle (View);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Create_Texture_View_Bind, "RenderSceneBuffersRD", "create_texture_view", 283055834,
         Runtime.Not_Null (Godot.Handle (Self)), [Context.Value.Native'Address, Name.Value.Native'Address,
         View_Name.Value.Native'Address, View_Argument'Address], Result'Address);
      return Result;
   end Create_Texture_View;

   Get_Texture_Bind : Runtime.Method_Cache;

   function Get_Texture
     (Self    : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context : Godot.StringName;
      Name    : Godot.StringName) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Texture_Bind, "RenderSceneBuffersRD", "get_texture", 750006389,
         Runtime.Not_Null (Godot.Handle (Self)), [Context.Value.Native'Address, Name.Value.Native'Address],
         Result'Address);
      return Result;
   end Get_Texture;

   Get_Texture_Format_Bind : Runtime.Method_Cache;

   function Get_Texture_Format
     (Self    : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context : Godot.StringName;
      Name    : Godot.StringName) return Godot.RDTextureFormat.RDTextureFormat'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Texture_Format_Bind, "RenderSceneBuffersRD", "get_texture_format", 371461758,
         Runtime.Not_Null (Godot.Handle (Self)), [Context.Value.Native'Address, Name.Value.Native'Address],
         Result'Address);
      return Godot.RDTextureFormat.RDTextureFormat'Class (Runtime.Wrap (Result,
         Godot.RDTextureFormat.RDTextureFormat'Tag, Owned => True));
   end Get_Texture_Format;

   Get_Texture_Slice_Bind : Runtime.Method_Cache;

   function Get_Texture_Slice
     (Self    : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context : Godot.StringName;
      Name    : Godot.StringName;
      Layer   : Interfaces.Unsigned_32;
      Mipmap  : Interfaces.Unsigned_32;
      Layers  : Interfaces.Unsigned_32;
      Mipmaps : Interfaces.Unsigned_32) return Godot.RID is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Mipmap_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mipmap);
      Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layers);
      Mipmaps_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mipmaps);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Texture_Slice_Bind, "RenderSceneBuffersRD", "get_texture_slice", 588440706,
         Runtime.Not_Null (Godot.Handle (Self)), [Context.Value.Native'Address, Name.Value.Native'Address,
         Layer_Argument'Address, Mipmap_Argument'Address, Layers_Argument'Address, Mipmaps_Argument'Address],
         Result'Address);
      return Result;
   end Get_Texture_Slice;

   Get_Texture_Slice_View_Bind : Runtime.Method_Cache;

   function Get_Texture_Slice_View
     (Self    : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context : Godot.StringName;
      Name    : Godot.StringName;
      Layer   : Interfaces.Unsigned_32;
      Mipmap  : Interfaces.Unsigned_32;
      Layers  : Interfaces.Unsigned_32;
      Mipmaps : Interfaces.Unsigned_32;
      View    : Godot.RDTextureView.RDTextureView'Class) return Godot.RID is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Mipmap_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mipmap);
      Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layers);
      Mipmaps_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mipmaps);
      View_Argument : aliased constant System.Address := Godot.Handle (View);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Texture_Slice_View_Bind, "RenderSceneBuffersRD", "get_texture_slice_view", 682451778,
         Runtime.Not_Null (Godot.Handle (Self)), [Context.Value.Native'Address, Name.Value.Native'Address,
         Layer_Argument'Address, Mipmap_Argument'Address, Layers_Argument'Address, Mipmaps_Argument'Address,
         View_Argument'Address], Result'Address);
      return Result;
   end Get_Texture_Slice_View;

   Get_Texture_Slice_Size_Bind : Runtime.Method_Cache;

   function Get_Texture_Slice_Size
     (Self    : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context : Godot.StringName;
      Name    : Godot.StringName;
      Mipmap  : Interfaces.Unsigned_32) return Godot.Vector2i is
      Mipmap_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mipmap);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Texture_Slice_Size_Bind, "RenderSceneBuffersRD", "get_texture_slice_size", 2617625368,
         Runtime.Not_Null (Godot.Handle (Self)), [Context.Value.Native'Address, Name.Value.Native'Address,
         Mipmap_Argument'Address], Result'Address);
      return Result;
   end Get_Texture_Slice_Size;

   Clear_Context_Bind : Runtime.Method_Cache;

   procedure Clear_Context (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD; Context : Godot.StringName) is
   begin
      Runtime.Call (Clear_Context_Bind, "RenderSceneBuffersRD", "clear_context", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Context.Value.Native'Address], System.Null_Address);
   end Clear_Context;

   Get_Color_Texture_Bind : Runtime.Method_Cache;

   function Get_Color_Texture
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Msaa : Boolean := False) return Godot.RID is
      Msaa_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Msaa);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Color_Texture_Bind, "RenderSceneBuffersRD", "get_color_texture", 3050822880,
         Runtime.Not_Null (Godot.Handle (Self)), [Msaa_Argument'Address], Result'Address);
      return Result;
   end Get_Color_Texture;

   Get_Color_Layer_Bind : Runtime.Method_Cache;

   function Get_Color_Layer
     (Self  : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Layer : Interfaces.Unsigned_32;
      Msaa  : Boolean := False) return Godot.RID is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Msaa_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Msaa);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Color_Layer_Bind, "RenderSceneBuffersRD", "get_color_layer", 3087988589,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Msaa_Argument'Address], Result'Address);
      return Result;
   end Get_Color_Layer;

   Get_Depth_Texture_Bind : Runtime.Method_Cache;

   function Get_Depth_Texture
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Msaa : Boolean := False) return Godot.RID is
      Msaa_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Msaa);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Depth_Texture_Bind, "RenderSceneBuffersRD", "get_depth_texture", 3050822880,
         Runtime.Not_Null (Godot.Handle (Self)), [Msaa_Argument'Address], Result'Address);
      return Result;
   end Get_Depth_Texture;

   Get_Depth_Layer_Bind : Runtime.Method_Cache;

   function Get_Depth_Layer
     (Self  : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Layer : Interfaces.Unsigned_32;
      Msaa  : Boolean := False) return Godot.RID is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Msaa_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Msaa);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Depth_Layer_Bind, "RenderSceneBuffersRD", "get_depth_layer", 3087988589,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Msaa_Argument'Address], Result'Address);
      return Result;
   end Get_Depth_Layer;

   Get_Velocity_Texture_Bind : Runtime.Method_Cache;

   function Get_Velocity_Texture
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Msaa : Boolean := False) return Godot.RID is
      Msaa_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Msaa);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Velocity_Texture_Bind, "RenderSceneBuffersRD", "get_velocity_texture", 3050822880,
         Runtime.Not_Null (Godot.Handle (Self)), [Msaa_Argument'Address], Result'Address);
      return Result;
   end Get_Velocity_Texture;

   Get_Velocity_Layer_Bind : Runtime.Method_Cache;

   function Get_Velocity_Layer
     (Self  : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Layer : Interfaces.Unsigned_32;
      Msaa  : Boolean := False) return Godot.RID is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Msaa_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Msaa);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Velocity_Layer_Bind, "RenderSceneBuffersRD", "get_velocity_layer", 3087988589,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Msaa_Argument'Address], Result'Address);
      return Result;
   end Get_Velocity_Layer;

   Get_Render_Target_Bind : Runtime.Method_Cache;

   function Get_Render_Target (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Render_Target_Bind, "RenderSceneBuffersRD", "get_render_target", 2944877500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Render_Target;

   Get_View_Count_Bind : Runtime.Method_Cache;

   function Get_View_Count (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_View_Count_Bind, "RenderSceneBuffersRD", "get_view_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_View_Count;

   Get_Internal_Size_Bind : Runtime.Method_Cache;

   function Get_Internal_Size (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Internal_Size_Bind, "RenderSceneBuffersRD", "get_internal_size", 3690982128,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Internal_Size;

   Get_Target_Size_Bind : Runtime.Method_Cache;

   function Get_Target_Size (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Target_Size_Bind, "RenderSceneBuffersRD", "get_target_size", 3690982128,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Target_Size;

   Get_Scaling_3d_Mode_Bind : Runtime.Method_Cache;

   function Get_Scaling_3d_Mode
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.RenderingServer.ViewportScaling3DMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Scaling_3d_Mode_Bind, "RenderSceneBuffersRD", "get_scaling_3d_mode", 976778074,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingServer.ViewportScaling3DMode'Enum_Val (Result);
   end Get_Scaling_3d_Mode;

   Get_Fsr_Sharpness_Bind : Runtime.Method_Cache;

   function Get_Fsr_Sharpness (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fsr_Sharpness_Bind, "RenderSceneBuffersRD", "get_fsr_sharpness", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fsr_Sharpness;

   Get_Msaa_3d_Bind : Runtime.Method_Cache;

   function Get_Msaa_3d
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.RenderingServer.ViewportMSAA is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Msaa_3d_Bind, "RenderSceneBuffersRD", "get_msaa_3d", 3109158617,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingServer.ViewportMSAA'Enum_Val (Result);
   end Get_Msaa_3d;

   Get_Texture_Samples_Bind : Runtime.Method_Cache;

   function Get_Texture_Samples
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.RenderingDevice.TextureSamples is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Texture_Samples_Bind, "RenderSceneBuffersRD", "get_texture_samples", 407791724,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.TextureSamples'Enum_Val (Result);
   end Get_Texture_Samples;

   Get_Screen_Space_Aa_Bind : Runtime.Method_Cache;

   function Get_Screen_Space_Aa
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.RenderingServer.ViewportScreenSpaceAA is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Screen_Space_Aa_Bind, "RenderSceneBuffersRD", "get_screen_space_aa", 641513172,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingServer.ViewportScreenSpaceAA'Enum_Val (Result);
   end Get_Screen_Space_Aa;

   Get_Use_Taa_Bind : Runtime.Method_Cache;

   function Get_Use_Taa (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Use_Taa_Bind, "RenderSceneBuffersRD", "get_use_taa", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Use_Taa;

   Get_Use_Debanding_Bind : Runtime.Method_Cache;

   function Get_Use_Debanding (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Use_Debanding_Bind, "RenderSceneBuffersRD", "get_use_debanding", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Use_Debanding;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "RenderSceneBuffersRD", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("RenderSceneBuffersRD", Godot.RenderSceneBuffersRD.RenderSceneBuffersRD'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.RenderSceneBuffersRD;
