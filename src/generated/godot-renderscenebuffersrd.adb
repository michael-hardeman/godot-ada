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
      return RenderSceneBuffersRD'Class (Runtime.Construct_Object ("RenderSceneBuffersRD", RenderSceneBuffersRD'Tag,
        Counted => True));
   end Create;

   Has_Texture_Bind : Runtime.Method_Cache;

   function Has_Texture
     (Self    : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Context : Godot.StringName;
      Name    : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Texture_Bind, "RenderSceneBuffersRD", "has_texture", 471820014, Godot.Handle (Self),
         [Context.Value.Native'Address, Name.Value.Native'Address], Result'Address);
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
      Runtime.Call (Create_Texture_Bind, "RenderSceneBuffersRD", "create_texture", 2950875024, Godot.Handle (Self),
         [Context.Value.Native'Address, Name.Value.Native'Address, Data_Format_Argument'Address,
         Usage_Bits_Argument'Address, Texture_Samples_Argument'Address, Size_Argument'Address,
         Layers_Argument'Address, Mipmaps_Argument'Address, Unique_Argument'Address, Discardable_Argument'Address],
         Result'Address);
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
         Godot.Handle (Self), [Context.Value.Native'Address, Name.Value.Native'Address, Format_Argument'Address,
         View_Argument'Address, Unique_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Context.Value.Native'Address, Name.Value.Native'Address,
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
      Runtime.Call (Get_Texture_Bind, "RenderSceneBuffersRD", "get_texture", 750006389, Godot.Handle (Self),
         [Context.Value.Native'Address, Name.Value.Native'Address], Result'Address);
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
         Godot.Handle (Self), [Context.Value.Native'Address, Name.Value.Native'Address], Result'Address);
      return Godot.RDTextureFormat.RDTextureFormat'Class (Runtime.Wrap (Result,
         Godot.RDTextureFormat.RDTextureFormat'Tag, Counted => True, Owned => True));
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
         Godot.Handle (Self), [Context.Value.Native'Address, Name.Value.Native'Address, Layer_Argument'Address,
         Mipmap_Argument'Address, Layers_Argument'Address, Mipmaps_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Context.Value.Native'Address, Name.Value.Native'Address, Layer_Argument'Address,
         Mipmap_Argument'Address, Layers_Argument'Address, Mipmaps_Argument'Address, View_Argument'Address],
         Result'Address);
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
         Godot.Handle (Self), [Context.Value.Native'Address, Name.Value.Native'Address, Mipmap_Argument'Address],
         Result'Address);
      return Result;
   end Get_Texture_Slice_Size;

   Clear_Context_Bind : Runtime.Method_Cache;

   procedure Clear_Context (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD; Context : Godot.StringName) is
   begin
      Runtime.Call (Clear_Context_Bind, "RenderSceneBuffersRD", "clear_context", 3304788590, Godot.Handle (Self),
         [Context.Value.Native'Address], System.Null_Address);
   end Clear_Context;

   Get_Color_Texture_Bind : Runtime.Method_Cache;

   function Get_Color_Texture
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD;
      Msaa : Boolean := False) return Godot.RID is
      Msaa_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Msaa);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Color_Texture_Bind, "RenderSceneBuffersRD", "get_color_texture", 3050822880,
         Godot.Handle (Self), [Msaa_Argument'Address], Result'Address);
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
      Runtime.Call (Get_Color_Layer_Bind, "RenderSceneBuffersRD", "get_color_layer", 3087988589, Godot.Handle (Self),
         [Layer_Argument'Address, Msaa_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Msaa_Argument'Address], Result'Address);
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
      Runtime.Call (Get_Depth_Layer_Bind, "RenderSceneBuffersRD", "get_depth_layer", 3087988589, Godot.Handle (Self),
         [Layer_Argument'Address, Msaa_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Msaa_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Layer_Argument'Address, Msaa_Argument'Address], Result'Address);
      return Result;
   end Get_Velocity_Layer;

   Get_Render_Target_Bind : Runtime.Method_Cache;

   function Get_Render_Target (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Render_Target_Bind, "RenderSceneBuffersRD", "get_render_target", 2944877500,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Render_Target;

   Get_View_Count_Bind : Runtime.Method_Cache;

   function Get_View_Count (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_View_Count_Bind, "RenderSceneBuffersRD", "get_view_count", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_View_Count;

   Get_Internal_Size_Bind : Runtime.Method_Cache;

   function Get_Internal_Size (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Internal_Size_Bind, "RenderSceneBuffersRD", "get_internal_size", 3690982128,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Internal_Size;

   Get_Target_Size_Bind : Runtime.Method_Cache;

   function Get_Target_Size (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Target_Size_Bind, "RenderSceneBuffersRD", "get_target_size", 3690982128, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Target_Size;

   Get_Scaling_3d_Mode_Bind : Runtime.Method_Cache;

   function Get_Scaling_3d_Mode
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.RenderingServer.ViewportScaling3DMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Scaling_3d_Mode_Bind, "RenderSceneBuffersRD", "get_scaling_3d_mode", 976778074,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingServer.ViewportScaling3DMode'Enum_Val (Result);
   end Get_Scaling_3d_Mode;

   Get_Fsr_Sharpness_Bind : Runtime.Method_Cache;

   function Get_Fsr_Sharpness (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fsr_Sharpness_Bind, "RenderSceneBuffersRD", "get_fsr_sharpness", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fsr_Sharpness;

   Get_Msaa_3d_Bind : Runtime.Method_Cache;

   function Get_Msaa_3d
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.RenderingServer.ViewportMSAA is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Msaa_3d_Bind, "RenderSceneBuffersRD", "get_msaa_3d", 3109158617, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingServer.ViewportMSAA'Enum_Val (Result);
   end Get_Msaa_3d;

   Get_Texture_Samples_Bind : Runtime.Method_Cache;

   function Get_Texture_Samples
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.RenderingDevice.TextureSamples is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Texture_Samples_Bind, "RenderSceneBuffersRD", "get_texture_samples", 407791724,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.TextureSamples'Enum_Val (Result);
   end Get_Texture_Samples;

   Get_Screen_Space_Aa_Bind : Runtime.Method_Cache;

   function Get_Screen_Space_Aa
     (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Godot.RenderingServer.ViewportScreenSpaceAA is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Screen_Space_Aa_Bind, "RenderSceneBuffersRD", "get_screen_space_aa", 641513172,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingServer.ViewportScreenSpaceAA'Enum_Val (Result);
   end Get_Screen_Space_Aa;

   Get_Use_Taa_Bind : Runtime.Method_Cache;

   function Get_Use_Taa (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Use_Taa_Bind, "RenderSceneBuffersRD", "get_use_taa", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Use_Taa;

   Get_Use_Debanding_Bind : Runtime.Method_Cache;

   function Get_Use_Debanding (Self : Godot.RenderSceneBuffersRD.RenderSceneBuffersRD) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Use_Debanding_Bind, "RenderSceneBuffersRD", "get_use_debanding", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Use_Debanding;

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
         Class := Registry.New_Class (Name, "RenderSceneBuffersRD", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RenderSceneBuffersRD", Godot.RenderSceneBuffersRD.RenderSceneBuffersRD'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.RenderSceneBuffersRD;
