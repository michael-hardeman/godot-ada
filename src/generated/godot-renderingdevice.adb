--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RDPipelineColorBlendState;
with Godot.RDPipelineDepthStencilState;
with Godot.RDPipelineMultisampleState;
with Godot.RDPipelineRasterizationState;
with Godot.RDSamplerState;
with Godot.RDShaderSPIRV;
with Godot.RDShaderSource;
with Godot.RDTextureFormat;
with Godot.RDTextureView;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.RenderingDevice is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RenderingDevice.RenderingDevice do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Texture_Create_Bind : Runtime.Method_Cache;

   function Texture_Create
     (Self   : Godot.RenderingDevice.RenderingDevice;
      Format : Godot.RDTextureFormat.RDTextureFormat'Class;
      View   : Godot.RDTextureView.RDTextureView'Class;
      Data   : Godot.GArray := Godot.Empty) return Godot.RID is
      Format_Argument : aliased constant System.Address := Godot.Handle (Format);
      View_Argument : aliased constant System.Address := Godot.Handle (View);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Texture_Create_Bind, "RenderingDevice", "texture_create", 3709173589,
         Runtime.Not_Null (Godot.Handle (Self)), [Format_Argument'Address, View_Argument'Address,
         Data.Value.Native'Address], Result'Address);
      return Result;
   end Texture_Create;

   Texture_Create_Shared_Bind : Runtime.Method_Cache;

   function Texture_Create_Shared
     (Self         : Godot.RenderingDevice.RenderingDevice;
      View         : Godot.RDTextureView.RDTextureView'Class;
      With_Texture : Godot.RID) return Godot.RID is
      View_Argument : aliased constant System.Address := Godot.Handle (View);
      With_Texture_Argument : aliased constant Godot.RID := With_Texture;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Texture_Create_Shared_Bind, "RenderingDevice", "texture_create_shared", 3178156134,
         Runtime.Not_Null (Godot.Handle (Self)), [View_Argument'Address, With_Texture_Argument'Address],
         Result'Address);
      return Result;
   end Texture_Create_Shared;

   Texture_Create_Shared_From_Slice_Bind : Runtime.Method_Cache;

   function Texture_Create_Shared_From_Slice
     (Self         : Godot.RenderingDevice.RenderingDevice;
      View         : Godot.RDTextureView.RDTextureView'Class;
      With_Texture : Godot.RID;
      Layer        : Interfaces.Unsigned_32;
      Mipmap       : Interfaces.Unsigned_32;
      Mipmaps      : Interfaces.Unsigned_32 := 1;
      Slice_Type   : Godot.RenderingDevice.TextureSliceType := Godot.RenderingDevice.TEXTURE_SLICE_2D;
      Layers       : Interfaces.Unsigned_32 := 0) return Godot.RID is
      View_Argument : aliased constant System.Address := Godot.Handle (View);
      With_Texture_Argument : aliased constant Godot.RID := With_Texture;
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Mipmap_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mipmap);
      Mipmaps_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mipmaps);
      Slice_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.TextureSliceType'Enum_Rep (Slice_Type);
      Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layers);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Texture_Create_Shared_From_Slice_Bind, "RenderingDevice", "texture_create_shared_from_slice",
         1274035419, Runtime.Not_Null (Godot.Handle (Self)), [View_Argument'Address, With_Texture_Argument'Address,
         Layer_Argument'Address, Mipmap_Argument'Address, Mipmaps_Argument'Address, Slice_Type_Argument'Address,
         Layers_Argument'Address], Result'Address);
      return Result;
   end Texture_Create_Shared_From_Slice;

   Texture_Create_From_Extension_Bind : Runtime.Method_Cache;

   function Texture_Create_From_Extension
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Type_Value  : Godot.RenderingDevice.TextureType;
      Format      : Godot.RenderingDevice.DataFormat;
      Samples     : Godot.RenderingDevice.TextureSamples;
      Usage_Flags : Godot.RenderingDevice.TextureUsageBits;
      Image       : Interfaces.Unsigned_64;
      Width       : Interfaces.Unsigned_64;
      Height      : Interfaces.Unsigned_64;
      Depth       : Interfaces.Unsigned_64;
      Layers      : Interfaces.Unsigned_64;
      Mipmaps     : Interfaces.Unsigned_64 := 1) return Godot.RID is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.TextureType'Enum_Rep (Type_Value);
      Format_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingDevice.DataFormat'Enum_Rep (Format);
      Samples_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.TextureSamples'Enum_Rep (Samples);
      Usage_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Usage_Flags));
      Image_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Image);
      Width_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Height);
      Depth_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Depth);
      Layers_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Layers);
      Mipmaps_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Mipmaps);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Texture_Create_From_Extension_Bind, "RenderingDevice", "texture_create_from_extension",
         3732868568, Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address, Format_Argument'Address,
         Samples_Argument'Address, Usage_Flags_Argument'Address, Image_Argument'Address, Width_Argument'Address,
         Height_Argument'Address, Depth_Argument'Address, Layers_Argument'Address, Mipmaps_Argument'Address],
         Result'Address);
      return Result;
   end Texture_Create_From_Extension;

   Texture_Update_Bind : Runtime.Method_Cache;

   function Texture_Update
     (Self    : Godot.RenderingDevice.RenderingDevice;
      Texture : Godot.RID;
      Layer   : Interfaces.Unsigned_32;
      Data    : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Texture_Argument : aliased constant Godot.RID := Texture;
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Texture_Update_Bind, "RenderingDevice", "texture_update", 1349464008,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Layer_Argument'Address,
         Data.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Texture_Update;

   procedure Texture_Update
     (Self    : Godot.RenderingDevice.RenderingDevice;
      Texture : Godot.RID;
      Layer   : Interfaces.Unsigned_32;
      Data    : Godot.PackedByteArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Texture_Update (Self => Self, Texture => Texture,
        Layer => Layer, Data => Data);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "RenderingDevice.texture_update: " & Status_Of_Call'Image;
      end if;
   end Texture_Update;

   Texture_Get_Data_Bind : Runtime.Method_Cache;

   function Texture_Get_Data
     (Self    : Godot.RenderingDevice.RenderingDevice;
      Texture : Godot.RID;
      Layer   : Interfaces.Unsigned_32) return Godot.PackedByteArray is
      Texture_Argument : aliased constant Godot.RID := Texture;
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Texture_Get_Data_Bind, "RenderingDevice", "texture_get_data", 1859412099,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Layer_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Texture_Get_Data;

   Texture_Get_Data_Async_Bind : Runtime.Method_Cache;

   function Texture_Get_Data_Async
     (Self     : Godot.RenderingDevice.RenderingDevice;
      Texture  : Godot.RID;
      Layer    : Interfaces.Unsigned_32;
      Callback : Godot.Callable) return Godot.Global_Scope.Error is
      Texture_Argument : aliased constant Godot.RID := Texture;
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Texture_Get_Data_Async_Bind, "RenderingDevice", "texture_get_data_async", 498832090,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Layer_Argument'Address,
         Callback.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Texture_Get_Data_Async;

   procedure Texture_Get_Data_Async
     (Self     : Godot.RenderingDevice.RenderingDevice;
      Texture  : Godot.RID;
      Layer    : Interfaces.Unsigned_32;
      Callback : Godot.Callable) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Texture_Get_Data_Async (Self => Self, Texture => Texture,
        Layer => Layer, Callback => Callback);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "RenderingDevice.texture_get_data_async: " & Status_Of_Call'Image;
      end if;
   end Texture_Get_Data_Async;

   Texture_Is_Format_Supported_For_Usage_Bind : Runtime.Method_Cache;

   function Texture_Is_Format_Supported_For_Usage
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Format      : Godot.RenderingDevice.DataFormat;
      Usage_Flags : Godot.RenderingDevice.TextureUsageBits) return Boolean is
      Format_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingDevice.DataFormat'Enum_Rep (Format);
      Usage_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Usage_Flags));
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Texture_Is_Format_Supported_For_Usage_Bind, "RenderingDevice",
         "texture_is_format_supported_for_usage", 2592520478, Runtime.Not_Null (Godot.Handle (Self)),
         [Format_Argument'Address, Usage_Flags_Argument'Address], Result'Address);
      return Result /= 0;
   end Texture_Is_Format_Supported_For_Usage;

   Texture_Is_Shared_Bind : Runtime.Method_Cache;

   function Texture_Is_Shared (Self : Godot.RenderingDevice.RenderingDevice; Texture : Godot.RID) return Boolean is
      Texture_Argument : aliased constant Godot.RID := Texture;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Texture_Is_Shared_Bind, "RenderingDevice", "texture_is_shared", 3521089500,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address], Result'Address);
      return Result /= 0;
   end Texture_Is_Shared;

   Texture_Is_Valid_Bind : Runtime.Method_Cache;

   function Texture_Is_Valid (Self : Godot.RenderingDevice.RenderingDevice; Texture : Godot.RID) return Boolean is
      Texture_Argument : aliased constant Godot.RID := Texture;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Texture_Is_Valid_Bind, "RenderingDevice", "texture_is_valid", 3521089500,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address], Result'Address);
      return Result /= 0;
   end Texture_Is_Valid;

   Texture_Set_Discardable_Bind : Runtime.Method_Cache;

   procedure Texture_Set_Discardable
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Texture     : Godot.RID;
      Discardable : Boolean) is
      Texture_Argument : aliased constant Godot.RID := Texture;
      Discardable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Discardable);
   begin
      Runtime.Call (Texture_Set_Discardable_Bind, "RenderingDevice", "texture_set_discardable", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Discardable_Argument'Address],
         System.Null_Address);
   end Texture_Set_Discardable;

   Texture_Is_Discardable_Bind : Runtime.Method_Cache;

   function Texture_Is_Discardable (Self : Godot.RenderingDevice.RenderingDevice; Texture : Godot.RID) return Boolean is
      Texture_Argument : aliased constant Godot.RID := Texture;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Texture_Is_Discardable_Bind, "RenderingDevice", "texture_is_discardable", 3521089500,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address], Result'Address);
      return Result /= 0;
   end Texture_Is_Discardable;

   Texture_Copy_Bind : Runtime.Method_Cache;

   function Texture_Copy
     (Self         : Godot.RenderingDevice.RenderingDevice;
      From_Texture : Godot.RID;
      To_Texture   : Godot.RID;
      From_Pos     : Godot.Vector3;
      To_Pos       : Godot.Vector3;
      Size         : Godot.Vector3;
      Src_Mipmap   : Interfaces.Unsigned_32;
      Dst_Mipmap   : Interfaces.Unsigned_32;
      Src_Layer    : Interfaces.Unsigned_32;
      Dst_Layer    : Interfaces.Unsigned_32) return Godot.Global_Scope.Error is
      From_Texture_Argument : aliased constant Godot.RID := From_Texture;
      To_Texture_Argument : aliased constant Godot.RID := To_Texture;
      From_Pos_Argument : aliased constant Godot.Vector3 := From_Pos;
      To_Pos_Argument : aliased constant Godot.Vector3 := To_Pos;
      Size_Argument : aliased constant Godot.Vector3 := Size;
      Src_Mipmap_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Src_Mipmap);
      Dst_Mipmap_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Dst_Mipmap);
      Src_Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Src_Layer);
      Dst_Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Dst_Layer);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Texture_Copy_Bind, "RenderingDevice", "texture_copy", 2859522160,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Texture_Argument'Address, To_Texture_Argument'Address,
         From_Pos_Argument'Address, To_Pos_Argument'Address, Size_Argument'Address, Src_Mipmap_Argument'Address,
         Dst_Mipmap_Argument'Address, Src_Layer_Argument'Address, Dst_Layer_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Texture_Copy;

   procedure Texture_Copy
     (Self         : Godot.RenderingDevice.RenderingDevice;
      From_Texture : Godot.RID;
      To_Texture   : Godot.RID;
      From_Pos     : Godot.Vector3;
      To_Pos       : Godot.Vector3;
      Size         : Godot.Vector3;
      Src_Mipmap   : Interfaces.Unsigned_32;
      Dst_Mipmap   : Interfaces.Unsigned_32;
      Src_Layer    : Interfaces.Unsigned_32;
      Dst_Layer    : Interfaces.Unsigned_32) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Texture_Copy (Self => Self, From_Texture => From_Texture,
        To_Texture => To_Texture, From_Pos => From_Pos, To_Pos => To_Pos, Size => Size, Src_Mipmap => Src_Mipmap,
        Dst_Mipmap => Dst_Mipmap, Src_Layer => Src_Layer, Dst_Layer => Dst_Layer);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "RenderingDevice.texture_copy: " & Status_Of_Call'Image;
      end if;
   end Texture_Copy;

   Texture_Clear_Bind : Runtime.Method_Cache;

   function Texture_Clear
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Texture      : Godot.RID;
      Color_Value  : Godot.Color;
      Base_Mipmap  : Interfaces.Unsigned_32;
      Mipmap_Count : Interfaces.Unsigned_32;
      Base_Layer   : Interfaces.Unsigned_32;
      Layer_Count  : Interfaces.Unsigned_32) return Godot.Global_Scope.Error is
      Texture_Argument : aliased constant Godot.RID := Texture;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Base_Mipmap_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Base_Mipmap);
      Mipmap_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mipmap_Count);
      Base_Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Base_Layer);
      Layer_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer_Count);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Texture_Clear_Bind, "RenderingDevice", "texture_clear", 3477703247,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Color_Value_Argument'Address,
         Base_Mipmap_Argument'Address, Mipmap_Count_Argument'Address, Base_Layer_Argument'Address,
         Layer_Count_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Texture_Clear;

   procedure Texture_Clear
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Texture      : Godot.RID;
      Color_Value  : Godot.Color;
      Base_Mipmap  : Interfaces.Unsigned_32;
      Mipmap_Count : Interfaces.Unsigned_32;
      Base_Layer   : Interfaces.Unsigned_32;
      Layer_Count  : Interfaces.Unsigned_32) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Texture_Clear (Self => Self, Texture => Texture,
        Color_Value => Color_Value, Base_Mipmap => Base_Mipmap, Mipmap_Count => Mipmap_Count, Base_Layer => Base_Layer,
        Layer_Count => Layer_Count);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "RenderingDevice.texture_clear: " & Status_Of_Call'Image;
      end if;
   end Texture_Clear;

   Texture_Resolve_Multisample_Bind : Runtime.Method_Cache;

   function Texture_Resolve_Multisample
     (Self         : Godot.RenderingDevice.RenderingDevice;
      From_Texture : Godot.RID;
      To_Texture   : Godot.RID) return Godot.Global_Scope.Error is
      From_Texture_Argument : aliased constant Godot.RID := From_Texture;
      To_Texture_Argument : aliased constant Godot.RID := To_Texture;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Texture_Resolve_Multisample_Bind, "RenderingDevice", "texture_resolve_multisample", 3181288260,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Texture_Argument'Address, To_Texture_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Texture_Resolve_Multisample;

   procedure Texture_Resolve_Multisample
     (Self         : Godot.RenderingDevice.RenderingDevice;
      From_Texture : Godot.RID;
      To_Texture   : Godot.RID) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Texture_Resolve_Multisample (Self => Self,
        From_Texture => From_Texture, To_Texture => To_Texture);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "RenderingDevice.texture_resolve_multisample: " & Status_Of_Call'Image;
      end if;
   end Texture_Resolve_Multisample;

   Texture_Get_Format_Bind : Runtime.Method_Cache;

   function Texture_Get_Format
     (Self    : Godot.RenderingDevice.RenderingDevice;
      Texture : Godot.RID) return Godot.RDTextureFormat.RDTextureFormat'Class is
      Texture_Argument : aliased constant Godot.RID := Texture;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Texture_Get_Format_Bind, "RenderingDevice", "texture_get_format", 1374471690,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address], Result'Address);
      return Godot.RDTextureFormat.RDTextureFormat'Class (Runtime.Wrap (Result,
         Godot.RDTextureFormat.RDTextureFormat'Tag, Owned => True));
   end Texture_Get_Format;

   Texture_Get_Nearest_Supported_Samples_Bind : Runtime.Method_Cache;

   function Texture_Get_Nearest_Supported_Samples
     (Self   : Godot.RenderingDevice.RenderingDevice;
      Format : Godot.RDTextureFormat.RDTextureFormat'Class) return Godot.RenderingDevice.TextureSamples is
      Format_Argument : aliased constant System.Address := Godot.Handle (Format);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Texture_Get_Nearest_Supported_Samples_Bind, "RenderingDevice",
         "texture_get_nearest_supported_samples", 1603719724, Runtime.Not_Null (Godot.Handle (Self)),
         [Format_Argument'Address], Result'Address);
      return Godot.RenderingDevice.TextureSamples'Enum_Val (Result);
   end Texture_Get_Nearest_Supported_Samples;

   Texture_Get_Native_Handle_Bind : Runtime.Method_Cache;

   function Texture_Get_Native_Handle
     (Self    : Godot.RenderingDevice.RenderingDevice;
      Texture : Godot.RID) return Interfaces.Unsigned_64 is
      Texture_Argument : aliased constant Godot.RID := Texture;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Texture_Get_Native_Handle_Bind, "RenderingDevice", "texture_get_native_handle", 3917799429,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Texture_Get_Native_Handle;

   Framebuffer_Format_Create_Bind : Runtime.Method_Cache;

   function Framebuffer_Format_Create
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Attachments : Godot.GArray;
      View_Count  : Interfaces.Unsigned_32 := 1) return Long_Long_Integer is
      View_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (View_Count);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Framebuffer_Format_Create_Bind, "RenderingDevice", "framebuffer_format_create", 697032759,
         Runtime.Not_Null (Godot.Handle (Self)), [Attachments.Value.Native'Address, View_Count_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Framebuffer_Format_Create;

   Framebuffer_Format_Create_Multipass_Bind : Runtime.Method_Cache;

   function Framebuffer_Format_Create_Multipass
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Attachments : Godot.GArray;
      Passes      : Godot.GArray;
      View_Count  : Interfaces.Unsigned_32 := 1) return Long_Long_Integer is
      View_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (View_Count);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Framebuffer_Format_Create_Multipass_Bind, "RenderingDevice",
         "framebuffer_format_create_multipass", 2647479094, Runtime.Not_Null (Godot.Handle (Self)),
         [Attachments.Value.Native'Address, Passes.Value.Native'Address, View_Count_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Framebuffer_Format_Create_Multipass;

   Framebuffer_Format_Create_Empty_Bind : Runtime.Method_Cache;

   function Framebuffer_Format_Create_Empty
     (Self    : Godot.RenderingDevice.RenderingDevice;
      Samples : Godot.RenderingDevice.TextureSamples := Godot.RenderingDevice.TEXTURE_SAMPLES_1)
     return Long_Long_Integer is
      Samples_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.TextureSamples'Enum_Rep (Samples);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Framebuffer_Format_Create_Empty_Bind, "RenderingDevice", "framebuffer_format_create_empty",
         555930169, Runtime.Not_Null (Godot.Handle (Self)), [Samples_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Framebuffer_Format_Create_Empty;

   Framebuffer_Format_Get_Texture_Samples_Bind : Runtime.Method_Cache;

   function Framebuffer_Format_Get_Texture_Samples
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Format      : Long_Long_Integer;
      Render_Pass : Interfaces.Unsigned_32 := 0) return Godot.RenderingDevice.TextureSamples is
      Format_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Format);
      Render_Pass_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Render_Pass);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Framebuffer_Format_Get_Texture_Samples_Bind, "RenderingDevice",
         "framebuffer_format_get_texture_samples", 4223391010, Runtime.Not_Null (Godot.Handle (Self)),
         [Format_Argument'Address, Render_Pass_Argument'Address], Result'Address);
      return Godot.RenderingDevice.TextureSamples'Enum_Val (Result);
   end Framebuffer_Format_Get_Texture_Samples;

   Framebuffer_Create_Bind : Runtime.Method_Cache;

   function Framebuffer_Create
     (Self                 : Godot.RenderingDevice.RenderingDevice;
      Textures             : Godot.GArray;
      Validate_With_Format : Long_Long_Integer := -1;
      View_Count           : Interfaces.Unsigned_32 := 1) return Godot.RID is
      Validate_With_Format_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Validate_With_Format);
      View_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (View_Count);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Framebuffer_Create_Bind, "RenderingDevice", "framebuffer_create", 3284231055,
         Runtime.Not_Null (Godot.Handle (Self)), [Textures.Value.Native'Address,
         Validate_With_Format_Argument'Address, View_Count_Argument'Address], Result'Address);
      return Result;
   end Framebuffer_Create;

   Framebuffer_Create_Multipass_Bind : Runtime.Method_Cache;

   function Framebuffer_Create_Multipass
     (Self                 : Godot.RenderingDevice.RenderingDevice;
      Textures             : Godot.GArray;
      Passes               : Godot.GArray;
      Validate_With_Format : Long_Long_Integer := -1;
      View_Count           : Interfaces.Unsigned_32 := 1) return Godot.RID is
      Validate_With_Format_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Validate_With_Format);
      View_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (View_Count);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Framebuffer_Create_Multipass_Bind, "RenderingDevice", "framebuffer_create_multipass", 1750306695,
         Runtime.Not_Null (Godot.Handle (Self)), [Textures.Value.Native'Address, Passes.Value.Native'Address,
         Validate_With_Format_Argument'Address, View_Count_Argument'Address], Result'Address);
      return Result;
   end Framebuffer_Create_Multipass;

   Framebuffer_Create_Empty_Bind : Runtime.Method_Cache;

   function Framebuffer_Create_Empty
     (Self                 : Godot.RenderingDevice.RenderingDevice;
      Size                 : Godot.Vector2i;
      Samples              : Godot.RenderingDevice.TextureSamples := Godot.RenderingDevice.TEXTURE_SAMPLES_1;
      Validate_With_Format : Long_Long_Integer := -1) return Godot.RID is
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Samples_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.TextureSamples'Enum_Rep (Samples);
      Validate_With_Format_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Validate_With_Format);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Framebuffer_Create_Empty_Bind, "RenderingDevice", "framebuffer_create_empty", 3058360618,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address, Samples_Argument'Address,
         Validate_With_Format_Argument'Address], Result'Address);
      return Result;
   end Framebuffer_Create_Empty;

   Framebuffer_Get_Format_Bind : Runtime.Method_Cache;

   function Framebuffer_Get_Format
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Framebuffer : Godot.RID) return Long_Long_Integer is
      Framebuffer_Argument : aliased constant Godot.RID := Framebuffer;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Framebuffer_Get_Format_Bind, "RenderingDevice", "framebuffer_get_format", 3917799429,
         Runtime.Not_Null (Godot.Handle (Self)), [Framebuffer_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Framebuffer_Get_Format;

   Framebuffer_Is_Valid_Bind : Runtime.Method_Cache;

   function Framebuffer_Is_Valid
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Framebuffer : Godot.RID) return Boolean is
      Framebuffer_Argument : aliased constant Godot.RID := Framebuffer;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Framebuffer_Is_Valid_Bind, "RenderingDevice", "framebuffer_is_valid", 4155700596,
         Runtime.Not_Null (Godot.Handle (Self)), [Framebuffer_Argument'Address], Result'Address);
      return Result /= 0;
   end Framebuffer_Is_Valid;

   Sampler_Create_Bind : Runtime.Method_Cache;

   function Sampler_Create
     (Self  : Godot.RenderingDevice.RenderingDevice;
      State : Godot.RDSamplerState.RDSamplerState'Class) return Godot.RID is
      State_Argument : aliased constant System.Address := Godot.Handle (State);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Sampler_Create_Bind, "RenderingDevice", "sampler_create", 2327892535,
         Runtime.Not_Null (Godot.Handle (Self)), [State_Argument'Address], Result'Address);
      return Result;
   end Sampler_Create;

   Sampler_Is_Format_Supported_For_Filter_Bind : Runtime.Method_Cache;

   function Sampler_Is_Format_Supported_For_Filter
     (Self           : Godot.RenderingDevice.RenderingDevice;
      Format         : Godot.RenderingDevice.DataFormat;
      Sampler_Filter : Godot.RenderingDevice.SamplerFilter) return Boolean is
      Format_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingDevice.DataFormat'Enum_Rep (Format);
      Sampler_Filter_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.SamplerFilter'Enum_Rep (Sampler_Filter);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Sampler_Is_Format_Supported_For_Filter_Bind, "RenderingDevice",
         "sampler_is_format_supported_for_filter", 2247922238, Runtime.Not_Null (Godot.Handle (Self)),
         [Format_Argument'Address, Sampler_Filter_Argument'Address], Result'Address);
      return Result /= 0;
   end Sampler_Is_Format_Supported_For_Filter;

   Vertex_Buffer_Create_Bind : Runtime.Method_Cache;

   function Vertex_Buffer_Create
     (Self          : Godot.RenderingDevice.RenderingDevice;
      Size_Bytes    : Interfaces.Unsigned_32;
      Data          : Godot.PackedByteArray := Godot.Empty;
      Creation_Bits : Godot.RenderingDevice.BufferCreationBits := Godot.RenderingDevice.BufferCreationBits (0))
     return Godot.RID is
      Size_Bytes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size_Bytes);
      Creation_Bits_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Creation_Bits));
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Vertex_Buffer_Create_Bind, "RenderingDevice", "vertex_buffer_create", 2089548973,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Bytes_Argument'Address, Data.Value.Native'Address,
         Creation_Bits_Argument'Address], Result'Address);
      return Result;
   end Vertex_Buffer_Create;

   Vertex_Format_Create_Bind : Runtime.Method_Cache;

   function Vertex_Format_Create
     (Self                : Godot.RenderingDevice.RenderingDevice;
      Vertex_Descriptions : Godot.GArray) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Vertex_Format_Create_Bind, "RenderingDevice", "vertex_format_create", 1242678479,
         Runtime.Not_Null (Godot.Handle (Self)), [Vertex_Descriptions.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Vertex_Format_Create;

   Vertex_Array_Create_Bind : Runtime.Method_Cache;

   function Vertex_Array_Create
     (Self          : Godot.RenderingDevice.RenderingDevice;
      Vertex_Count  : Interfaces.Unsigned_32;
      Vertex_Format : Long_Long_Integer;
      Src_Buffers   : Godot.GArray;
      Offsets       : Godot.PackedInt64Array := Godot.Empty) return Godot.RID is
      Vertex_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Vertex_Count);
      Vertex_Format_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Vertex_Format);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Vertex_Array_Create_Bind, "RenderingDevice", "vertex_array_create", 3799816279,
         Runtime.Not_Null (Godot.Handle (Self)), [Vertex_Count_Argument'Address, Vertex_Format_Argument'Address,
         Src_Buffers.Value.Native'Address, Offsets.Value.Native'Address], Result'Address);
      return Result;
   end Vertex_Array_Create;

   Index_Buffer_Create_Bind : Runtime.Method_Cache;

   function Index_Buffer_Create
     (Self                : Godot.RenderingDevice.RenderingDevice;
      Size_Indices        : Interfaces.Unsigned_32;
      Format              : Godot.RenderingDevice.IndexBufferFormat;
      Data                : Godot.PackedByteArray := Godot.Empty;
      Use_Restart_Indices : Boolean := False;
      Creation_Bits       : Godot.RenderingDevice.BufferCreationBits := Godot.RenderingDevice.BufferCreationBits (0))
     return Godot.RID is
      Size_Indices_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size_Indices);
      Format_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.IndexBufferFormat'Enum_Rep (Format);
      Use_Restart_Indices_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Restart_Indices);
      Creation_Bits_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Creation_Bits));
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Index_Buffer_Create_Bind, "RenderingDevice", "index_buffer_create", 2368684885,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Indices_Argument'Address, Format_Argument'Address,
         Data.Value.Native'Address, Use_Restart_Indices_Argument'Address, Creation_Bits_Argument'Address],
         Result'Address);
      return Result;
   end Index_Buffer_Create;

   Index_Array_Create_Bind : Runtime.Method_Cache;

   function Index_Array_Create
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Index_Buffer : Godot.RID;
      Index_Offset : Interfaces.Unsigned_32;
      Index_Count  : Interfaces.Unsigned_32) return Godot.RID is
      Index_Buffer_Argument : aliased constant Godot.RID := Index_Buffer;
      Index_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index_Offset);
      Index_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index_Count);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Index_Array_Create_Bind, "RenderingDevice", "index_array_create", 2256026069,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Buffer_Argument'Address, Index_Offset_Argument'Address,
         Index_Count_Argument'Address], Result'Address);
      return Result;
   end Index_Array_Create;

   Shader_Compile_Spirv_From_Source_Bind : Runtime.Method_Cache;

   function Shader_Compile_Spirv_From_Source
     (Self          : Godot.RenderingDevice.RenderingDevice;
      Shader_Source : Godot.RDShaderSource.RDShaderSource'Class;
      Allow_Cache   : Boolean := True) return Godot.RDShaderSPIRV.RDShaderSPIRV'Class is
      Shader_Source_Argument : aliased constant System.Address := Godot.Handle (Shader_Source);
      Allow_Cache_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Cache);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Shader_Compile_Spirv_From_Source_Bind, "RenderingDevice", "shader_compile_spirv_from_source",
         1178973306, Runtime.Not_Null (Godot.Handle (Self)), [Shader_Source_Argument'Address,
         Allow_Cache_Argument'Address], Result'Address);
      return Godot.RDShaderSPIRV.RDShaderSPIRV'Class (Runtime.Wrap (Result, Godot.RDShaderSPIRV.RDShaderSPIRV'Tag,
         Owned => True));
   end Shader_Compile_Spirv_From_Source;

   Shader_Compile_Binary_From_Spirv_Bind : Runtime.Method_Cache;

   function Shader_Compile_Binary_From_Spirv
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Spirv_Data : Godot.RDShaderSPIRV.RDShaderSPIRV'Class;
      Name       : Godot.GString := "") return Godot.PackedByteArray is
      Spirv_Data_Argument : aliased constant System.Address := Godot.Handle (Spirv_Data);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Shader_Compile_Binary_From_Spirv_Bind, "RenderingDevice", "shader_compile_binary_from_spirv",
         134910450, Runtime.Not_Null (Godot.Handle (Self)), [Spirv_Data_Argument'Address, Name.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Shader_Compile_Binary_From_Spirv;

   Shader_Create_From_Spirv_Bind : Runtime.Method_Cache;

   function Shader_Create_From_Spirv
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Spirv_Data : Godot.RDShaderSPIRV.RDShaderSPIRV'Class;
      Name       : Godot.GString := "") return Godot.RID is
      Spirv_Data_Argument : aliased constant System.Address := Godot.Handle (Spirv_Data);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Shader_Create_From_Spirv_Bind, "RenderingDevice", "shader_create_from_spirv", 342949005,
         Runtime.Not_Null (Godot.Handle (Self)), [Spirv_Data_Argument'Address, Name.Value.Native'Address],
         Result'Address);
      return Result;
   end Shader_Create_From_Spirv;

   Shader_Create_From_Bytecode_Bind : Runtime.Method_Cache;

   function Shader_Create_From_Bytecode
     (Self            : Godot.RenderingDevice.RenderingDevice;
      Binary_Data     : Godot.PackedByteArray;
      Placeholder_Rid : Godot.RID := Godot.Empty) return Godot.RID is
      Placeholder_Rid_Argument : aliased constant Godot.RID := Placeholder_Rid;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Shader_Create_From_Bytecode_Bind, "RenderingDevice", "shader_create_from_bytecode", 1687031350,
         Runtime.Not_Null (Godot.Handle (Self)), [Binary_Data.Value.Native'Address, Placeholder_Rid_Argument'Address],
         Result'Address);
      return Result;
   end Shader_Create_From_Bytecode;

   Shader_Create_Placeholder_Bind : Runtime.Method_Cache;

   function Shader_Create_Placeholder (Self : Godot.RenderingDevice.RenderingDevice) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Shader_Create_Placeholder_Bind, "RenderingDevice", "shader_create_placeholder", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Shader_Create_Placeholder;

   Shader_Get_Vertex_Input_Attribute_Mask_Bind : Runtime.Method_Cache;

   function Shader_Get_Vertex_Input_Attribute_Mask
     (Self   : Godot.RenderingDevice.RenderingDevice;
      Shader : Godot.RID) return Interfaces.Unsigned_64 is
      Shader_Argument : aliased constant Godot.RID := Shader;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shader_Get_Vertex_Input_Attribute_Mask_Bind, "RenderingDevice",
         "shader_get_vertex_input_attribute_mask", 3917799429, Runtime.Not_Null (Godot.Handle (Self)),
         [Shader_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Shader_Get_Vertex_Input_Attribute_Mask;

   Uniform_Buffer_Create_Bind : Runtime.Method_Cache;

   function Uniform_Buffer_Create
     (Self          : Godot.RenderingDevice.RenderingDevice;
      Size_Bytes    : Interfaces.Unsigned_32;
      Data          : Godot.PackedByteArray := Godot.Empty;
      Creation_Bits : Godot.RenderingDevice.BufferCreationBits := Godot.RenderingDevice.BufferCreationBits (0))
     return Godot.RID is
      Size_Bytes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size_Bytes);
      Creation_Bits_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Creation_Bits));
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Uniform_Buffer_Create_Bind, "RenderingDevice", "uniform_buffer_create", 2089548973,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Bytes_Argument'Address, Data.Value.Native'Address,
         Creation_Bits_Argument'Address], Result'Address);
      return Result;
   end Uniform_Buffer_Create;

   Storage_Buffer_Create_Bind : Runtime.Method_Cache;

   function Storage_Buffer_Create
     (Self          : Godot.RenderingDevice.RenderingDevice;
      Size_Bytes    : Interfaces.Unsigned_32;
      Data          : Godot.PackedByteArray := Godot.Empty;
      Usage         : Godot.RenderingDevice.StorageBufferUsage := Godot.RenderingDevice.StorageBufferUsage (0);
      Creation_Bits : Godot.RenderingDevice.BufferCreationBits := Godot.RenderingDevice.BufferCreationBits (0))
     return Godot.RID is
      Size_Bytes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size_Bytes);
      Usage_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Usage));
      Creation_Bits_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Creation_Bits));
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Storage_Buffer_Create_Bind, "RenderingDevice", "storage_buffer_create", 1609052553,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Bytes_Argument'Address, Data.Value.Native'Address,
         Usage_Argument'Address, Creation_Bits_Argument'Address], Result'Address);
      return Result;
   end Storage_Buffer_Create;

   Texture_Buffer_Create_Bind : Runtime.Method_Cache;

   function Texture_Buffer_Create
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Size_Bytes : Interfaces.Unsigned_32;
      Format     : Godot.RenderingDevice.DataFormat;
      Data       : Godot.PackedByteArray := Godot.Empty) return Godot.RID is
      Size_Bytes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size_Bytes);
      Format_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingDevice.DataFormat'Enum_Rep (Format);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Texture_Buffer_Create_Bind, "RenderingDevice", "texture_buffer_create", 1470338698,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Bytes_Argument'Address, Format_Argument'Address,
         Data.Value.Native'Address], Result'Address);
      return Result;
   end Texture_Buffer_Create;

   Uniform_Set_Create_Bind : Runtime.Method_Cache;

   function Uniform_Set_Create
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Uniforms   : Godot.GArray;
      Shader     : Godot.RID;
      Shader_Set : Interfaces.Unsigned_32) return Godot.RID is
      Shader_Argument : aliased constant Godot.RID := Shader;
      Shader_Set_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shader_Set);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Uniform_Set_Create_Bind, "RenderingDevice", "uniform_set_create", 2280795797,
         Runtime.Not_Null (Godot.Handle (Self)), [Uniforms.Value.Native'Address, Shader_Argument'Address,
         Shader_Set_Argument'Address], Result'Address);
      return Result;
   end Uniform_Set_Create;

   Uniform_Set_Is_Valid_Bind : Runtime.Method_Cache;

   function Uniform_Set_Is_Valid
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Uniform_Set : Godot.RID) return Boolean is
      Uniform_Set_Argument : aliased constant Godot.RID := Uniform_Set;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Uniform_Set_Is_Valid_Bind, "RenderingDevice", "uniform_set_is_valid", 3521089500,
         Runtime.Not_Null (Godot.Handle (Self)), [Uniform_Set_Argument'Address], Result'Address);
      return Result /= 0;
   end Uniform_Set_Is_Valid;

   Buffer_Copy_Bind : Runtime.Method_Cache;

   function Buffer_Copy
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Src_Buffer : Godot.RID;
      Dst_Buffer : Godot.RID;
      Src_Offset : Interfaces.Unsigned_32;
      Dst_Offset : Interfaces.Unsigned_32;
      Size       : Interfaces.Unsigned_32) return Godot.Global_Scope.Error is
      Src_Buffer_Argument : aliased constant Godot.RID := Src_Buffer;
      Dst_Buffer_Argument : aliased constant Godot.RID := Dst_Buffer;
      Src_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Src_Offset);
      Dst_Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Dst_Offset);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Buffer_Copy_Bind, "RenderingDevice", "buffer_copy", 864257779,
         Runtime.Not_Null (Godot.Handle (Self)), [Src_Buffer_Argument'Address, Dst_Buffer_Argument'Address,
         Src_Offset_Argument'Address, Dst_Offset_Argument'Address, Size_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Buffer_Copy;

   procedure Buffer_Copy
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Src_Buffer : Godot.RID;
      Dst_Buffer : Godot.RID;
      Src_Offset : Interfaces.Unsigned_32;
      Dst_Offset : Interfaces.Unsigned_32;
      Size       : Interfaces.Unsigned_32) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Buffer_Copy (Self => Self, Src_Buffer => Src_Buffer,
        Dst_Buffer => Dst_Buffer, Src_Offset => Src_Offset, Dst_Offset => Dst_Offset, Size => Size);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "RenderingDevice.buffer_copy: " & Status_Of_Call'Image;
      end if;
   end Buffer_Copy;

   Buffer_Update_Bind : Runtime.Method_Cache;

   function Buffer_Update
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Buffer     : Godot.RID;
      Offset     : Interfaces.Unsigned_32;
      Size_Bytes : Interfaces.Unsigned_32;
      Data       : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Buffer_Argument : aliased constant Godot.RID := Buffer;
      Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset);
      Size_Bytes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size_Bytes);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Buffer_Update_Bind, "RenderingDevice", "buffer_update", 3454956949,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer_Argument'Address, Offset_Argument'Address,
         Size_Bytes_Argument'Address, Data.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Buffer_Update;

   procedure Buffer_Update
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Buffer     : Godot.RID;
      Offset     : Interfaces.Unsigned_32;
      Size_Bytes : Interfaces.Unsigned_32;
      Data       : Godot.PackedByteArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Buffer_Update (Self => Self, Buffer => Buffer,
        Offset => Offset, Size_Bytes => Size_Bytes, Data => Data);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "RenderingDevice.buffer_update: " & Status_Of_Call'Image;
      end if;
   end Buffer_Update;

   Buffer_Clear_Bind : Runtime.Method_Cache;

   function Buffer_Clear
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Buffer     : Godot.RID;
      Offset     : Interfaces.Unsigned_32;
      Size_Bytes : Interfaces.Unsigned_32) return Godot.Global_Scope.Error is
      Buffer_Argument : aliased constant Godot.RID := Buffer;
      Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset);
      Size_Bytes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size_Bytes);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Buffer_Clear_Bind, "RenderingDevice", "buffer_clear", 2452320800,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer_Argument'Address, Offset_Argument'Address,
         Size_Bytes_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Buffer_Clear;

   procedure Buffer_Clear
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Buffer     : Godot.RID;
      Offset     : Interfaces.Unsigned_32;
      Size_Bytes : Interfaces.Unsigned_32) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Buffer_Clear (Self => Self, Buffer => Buffer,
        Offset => Offset, Size_Bytes => Size_Bytes);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "RenderingDevice.buffer_clear: " & Status_Of_Call'Image;
      end if;
   end Buffer_Clear;

   Buffer_Get_Data_Bind : Runtime.Method_Cache;

   function Buffer_Get_Data
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Buffer       : Godot.RID;
      Offset_Bytes : Interfaces.Unsigned_32 := 0;
      Size_Bytes   : Interfaces.Unsigned_32 := 0) return Godot.PackedByteArray is
      Buffer_Argument : aliased constant Godot.RID := Buffer;
      Offset_Bytes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset_Bytes);
      Size_Bytes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size_Bytes);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Buffer_Get_Data_Bind, "RenderingDevice", "buffer_get_data", 3101830688,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer_Argument'Address, Offset_Bytes_Argument'Address,
         Size_Bytes_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Buffer_Get_Data;

   Buffer_Get_Data_Async_Bind : Runtime.Method_Cache;

   function Buffer_Get_Data_Async
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Buffer       : Godot.RID;
      Callback     : Godot.Callable;
      Offset_Bytes : Interfaces.Unsigned_32 := 0;
      Size_Bytes   : Interfaces.Unsigned_32 := 0) return Godot.Global_Scope.Error is
      Buffer_Argument : aliased constant Godot.RID := Buffer;
      Offset_Bytes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset_Bytes);
      Size_Bytes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size_Bytes);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Buffer_Get_Data_Async_Bind, "RenderingDevice", "buffer_get_data_async", 2370287848,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer_Argument'Address, Callback.Value.Native'Address,
         Offset_Bytes_Argument'Address, Size_Bytes_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Buffer_Get_Data_Async;

   procedure Buffer_Get_Data_Async
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Buffer       : Godot.RID;
      Callback     : Godot.Callable;
      Offset_Bytes : Interfaces.Unsigned_32 := 0;
      Size_Bytes   : Interfaces.Unsigned_32 := 0) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Buffer_Get_Data_Async (Self => Self, Buffer => Buffer,
        Callback => Callback, Offset_Bytes => Offset_Bytes, Size_Bytes => Size_Bytes);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "RenderingDevice.buffer_get_data_async: " & Status_Of_Call'Image;
      end if;
   end Buffer_Get_Data_Async;

   Buffer_Get_Device_Address_Bind : Runtime.Method_Cache;

   function Buffer_Get_Device_Address
     (Self   : Godot.RenderingDevice.RenderingDevice;
      Buffer : Godot.RID) return Interfaces.Unsigned_64 is
      Buffer_Argument : aliased constant Godot.RID := Buffer;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Buffer_Get_Device_Address_Bind, "RenderingDevice", "buffer_get_device_address", 3917799429,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Buffer_Get_Device_Address;

   Render_Pipeline_Create_Bind : Runtime.Method_Cache;

   function Render_Pipeline_Create
     (Self                     : Godot.RenderingDevice.RenderingDevice;
      Shader                   : Godot.RID;
      Framebuffer_Format       : Long_Long_Integer;
      Vertex_Format            : Long_Long_Integer;
      Primitive                : Godot.RenderingDevice.RenderPrimitive;
      Rasterization_State      : Godot.RDPipelineRasterizationState.RDPipelineRasterizationState'Class;
      Multisample_State        : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState'Class;
      Stencil_State            : Godot.RDPipelineDepthStencilState.RDPipelineDepthStencilState'Class;
      Color_Blend_State        : Godot.RDPipelineColorBlendState.RDPipelineColorBlendState'Class;
      Dynamic_State_Flags      : Godot.RenderingDevice.PipelineDynamicStateFlags :=
        Godot.RenderingDevice.PipelineDynamicStateFlags (0);
      For_Render_Pass          : Interfaces.Unsigned_32 := 0;
      Specialization_Constants : Godot.GArray := Godot.Empty) return Godot.RID is
      Shader_Argument : aliased constant Godot.RID := Shader;
      Framebuffer_Format_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Framebuffer_Format);
      Vertex_Format_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Vertex_Format);
      Primitive_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.RenderPrimitive'Enum_Rep (Primitive);
      Rasterization_State_Argument : aliased constant System.Address := Godot.Handle (Rasterization_State);
      Multisample_State_Argument : aliased constant System.Address := Godot.Handle (Multisample_State);
      Stencil_State_Argument : aliased constant System.Address := Godot.Handle (Stencil_State);
      Color_Blend_State_Argument : aliased constant System.Address := Godot.Handle (Color_Blend_State);
      Dynamic_State_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Dynamic_State_Flags));
      For_Render_Pass_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (For_Render_Pass);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Render_Pipeline_Create_Bind, "RenderingDevice", "render_pipeline_create", 2385451958,
         Runtime.Not_Null (Godot.Handle (Self)), [Shader_Argument'Address, Framebuffer_Format_Argument'Address,
         Vertex_Format_Argument'Address, Primitive_Argument'Address, Rasterization_State_Argument'Address,
         Multisample_State_Argument'Address, Stencil_State_Argument'Address, Color_Blend_State_Argument'Address,
         Dynamic_State_Flags_Argument'Address, For_Render_Pass_Argument'Address,
         Specialization_Constants.Value.Native'Address], Result'Address);
      return Result;
   end Render_Pipeline_Create;

   Render_Pipeline_Is_Valid_Bind : Runtime.Method_Cache;

   function Render_Pipeline_Is_Valid
     (Self            : Godot.RenderingDevice.RenderingDevice;
      Render_Pipeline : Godot.RID) return Boolean is
      Render_Pipeline_Argument : aliased constant Godot.RID := Render_Pipeline;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Render_Pipeline_Is_Valid_Bind, "RenderingDevice", "render_pipeline_is_valid", 3521089500,
         Runtime.Not_Null (Godot.Handle (Self)), [Render_Pipeline_Argument'Address], Result'Address);
      return Result /= 0;
   end Render_Pipeline_Is_Valid;

   Compute_Pipeline_Create_Bind : Runtime.Method_Cache;

   function Compute_Pipeline_Create
     (Self                     : Godot.RenderingDevice.RenderingDevice;
      Shader                   : Godot.RID;
      Specialization_Constants : Godot.GArray := Godot.Empty) return Godot.RID is
      Shader_Argument : aliased constant Godot.RID := Shader;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Compute_Pipeline_Create_Bind, "RenderingDevice", "compute_pipeline_create", 1448838280,
         Runtime.Not_Null (Godot.Handle (Self)), [Shader_Argument'Address,
         Specialization_Constants.Value.Native'Address], Result'Address);
      return Result;
   end Compute_Pipeline_Create;

   Compute_Pipeline_Is_Valid_Bind : Runtime.Method_Cache;

   function Compute_Pipeline_Is_Valid
     (Self             : Godot.RenderingDevice.RenderingDevice;
      Compute_Pipeline : Godot.RID) return Boolean is
      Compute_Pipeline_Argument : aliased constant Godot.RID := Compute_Pipeline;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Compute_Pipeline_Is_Valid_Bind, "RenderingDevice", "compute_pipeline_is_valid", 3521089500,
         Runtime.Not_Null (Godot.Handle (Self)), [Compute_Pipeline_Argument'Address], Result'Address);
      return Result /= 0;
   end Compute_Pipeline_Is_Valid;

   Raytracing_Pipeline_Create_Bind : Runtime.Method_Cache;

   function Raytracing_Pipeline_Create
     (Self                      : Godot.RenderingDevice.RenderingDevice;
      Raygen_Shaders            : Godot.GArray;
      Miss_Shaders              : Godot.GArray;
      Hit_Groups                : Godot.GArray;
      Max_Trace_Recursion_Depth : Interfaces.Unsigned_32) return Godot.RID is
      Max_Trace_Recursion_Depth_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Max_Trace_Recursion_Depth);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Raytracing_Pipeline_Create_Bind, "RenderingDevice", "raytracing_pipeline_create", 1489129684,
         Runtime.Not_Null (Godot.Handle (Self)), [Raygen_Shaders.Value.Native'Address,
         Miss_Shaders.Value.Native'Address, Hit_Groups.Value.Native'Address,
         Max_Trace_Recursion_Depth_Argument'Address], Result'Address);
      return Result;
   end Raytracing_Pipeline_Create;

   Raytracing_Pipeline_Is_Valid_Bind : Runtime.Method_Cache;

   function Raytracing_Pipeline_Is_Valid
     (Self                : Godot.RenderingDevice.RenderingDevice;
      Raytracing_Pipeline : Godot.RID) return Boolean is
      Raytracing_Pipeline_Argument : aliased constant Godot.RID := Raytracing_Pipeline;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Raytracing_Pipeline_Is_Valid_Bind, "RenderingDevice", "raytracing_pipeline_is_valid", 3521089500,
         Runtime.Not_Null (Godot.Handle (Self)), [Raytracing_Pipeline_Argument'Address], Result'Address);
      return Result /= 0;
   end Raytracing_Pipeline_Is_Valid;

   Blas_Create_Bind : Runtime.Method_Cache;

   function Blas_Create
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Geometries : Godot.GArray;
      Flags      : Godot.RenderingDevice.AccelerationStructureFlagBits) return Godot.RID is
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Blas_Create_Bind, "RenderingDevice", "blas_create", 1010940044,
         Runtime.Not_Null (Godot.Handle (Self)), [Geometries.Value.Native'Address, Flags_Argument'Address],
         Result'Address);
      return Result;
   end Blas_Create;

   Tlas_Create_Bind : Runtime.Method_Cache;

   function Tlas_Create
     (Self               : Godot.RenderingDevice.RenderingDevice;
      Max_Instance_Count : Interfaces.Unsigned_32;
      Flags              : Godot.RenderingDevice.AccelerationStructureFlagBits) return Godot.RID is
      Max_Instance_Count_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Max_Instance_Count);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Tlas_Create_Bind, "RenderingDevice", "tlas_create", 592780330,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Instance_Count_Argument'Address, Flags_Argument'Address],
         Result'Address);
      return Result;
   end Tlas_Create;

   Blas_Build_Bind : Runtime.Method_Cache;

   function Blas_Build
     (Self : Godot.RenderingDevice.RenderingDevice;
      Blas : Godot.RID) return Godot.Global_Scope.Error is
      Blas_Argument : aliased constant Godot.RID := Blas;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Blas_Build_Bind, "RenderingDevice", "blas_build", 813180755,
         Runtime.Not_Null (Godot.Handle (Self)), [Blas_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Blas_Build;

   procedure Blas_Build (Self : Godot.RenderingDevice.RenderingDevice; Blas : Godot.RID) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Blas_Build (Self => Self, Blas => Blas);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "RenderingDevice.blas_build: " & Status_Of_Call'Image;
      end if;
   end Blas_Build;

   Tlas_Build_Bind : Runtime.Method_Cache;

   function Tlas_Build
     (Self      : Godot.RenderingDevice.RenderingDevice;
      Tlas      : Godot.RID;
      Instances : Godot.GArray) return Godot.Global_Scope.Error is
      Tlas_Argument : aliased constant Godot.RID := Tlas;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Tlas_Build_Bind, "RenderingDevice", "tlas_build", 261981775,
         Runtime.Not_Null (Godot.Handle (Self)), [Tlas_Argument'Address, Instances.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Tlas_Build;

   procedure Tlas_Build
     (Self      : Godot.RenderingDevice.RenderingDevice;
      Tlas      : Godot.RID;
      Instances : Godot.GArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Tlas_Build (Self => Self, Tlas => Tlas,
        Instances => Instances);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "RenderingDevice.tlas_build: " & Status_Of_Call'Image;
      end if;
   end Tlas_Build;

   Hit_Sbt_Create_Bind : Runtime.Method_Cache;

   function Hit_Sbt_Create
     (Self                       : Godot.RenderingDevice.RenderingDevice;
      Raytracing_Pipeline        : Godot.RID;
      Initial_Hit_Group_Capacity : Interfaces.Unsigned_32) return Godot.RID is
      Raytracing_Pipeline_Argument : aliased constant Godot.RID := Raytracing_Pipeline;
      Initial_Hit_Group_Capacity_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Initial_Hit_Group_Capacity);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Hit_Sbt_Create_Bind, "RenderingDevice", "hit_sbt_create", 2233757277,
         Runtime.Not_Null (Godot.Handle (Self)), [Raytracing_Pipeline_Argument'Address,
         Initial_Hit_Group_Capacity_Argument'Address], Result'Address);
      return Result;
   end Hit_Sbt_Create;

   Hit_Sbt_Set_Pipeline_Bind : Runtime.Method_Cache;

   function Hit_Sbt_Set_Pipeline
     (Self                : Godot.RenderingDevice.RenderingDevice;
      Hit_Sbt             : Godot.RID;
      Raytracing_Pipeline : Godot.RID) return Godot.Global_Scope.Error is
      Hit_Sbt_Argument : aliased constant Godot.RID := Hit_Sbt;
      Raytracing_Pipeline_Argument : aliased constant Godot.RID := Raytracing_Pipeline;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Hit_Sbt_Set_Pipeline_Bind, "RenderingDevice", "hit_sbt_set_pipeline", 3181288260,
         Runtime.Not_Null (Godot.Handle (Self)), [Hit_Sbt_Argument'Address, Raytracing_Pipeline_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Hit_Sbt_Set_Pipeline;

   procedure Hit_Sbt_Set_Pipeline
     (Self                : Godot.RenderingDevice.RenderingDevice;
      Hit_Sbt             : Godot.RID;
      Raytracing_Pipeline : Godot.RID) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Hit_Sbt_Set_Pipeline (Self => Self, Hit_Sbt => Hit_Sbt,
        Raytracing_Pipeline => Raytracing_Pipeline);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "RenderingDevice.hit_sbt_set_pipeline: " & Status_Of_Call'Image;
      end if;
   end Hit_Sbt_Set_Pipeline;

   Hit_Sbt_Range_Alloc_Bind : Runtime.Method_Cache;

   function Hit_Sbt_Range_Alloc
     (Self            : Godot.RenderingDevice.RenderingDevice;
      Hit_Sbt         : Godot.RID;
      Hit_Group_Count : Interfaces.Unsigned_32) return Long_Long_Integer is
      Hit_Sbt_Argument : aliased constant Godot.RID := Hit_Sbt;
      Hit_Group_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Hit_Group_Count);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Hit_Sbt_Range_Alloc_Bind, "RenderingDevice", "hit_sbt_range_alloc", 2722015314,
         Runtime.Not_Null (Godot.Handle (Self)), [Hit_Sbt_Argument'Address, Hit_Group_Count_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Hit_Sbt_Range_Alloc;

   Hit_Sbt_Range_Free_Bind : Runtime.Method_Cache;

   function Hit_Sbt_Range_Free
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Hit_Sbt     : Godot.RID;
      Range_Value : Long_Long_Integer) return Godot.Global_Scope.Error is
      Hit_Sbt_Argument : aliased constant Godot.RID := Hit_Sbt;
      Range_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Range_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Hit_Sbt_Range_Free_Bind, "RenderingDevice", "hit_sbt_range_free", 3804025326,
         Runtime.Not_Null (Godot.Handle (Self)), [Hit_Sbt_Argument'Address, Range_Value_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Hit_Sbt_Range_Free;

   procedure Hit_Sbt_Range_Free
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Hit_Sbt     : Godot.RID;
      Range_Value : Long_Long_Integer) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Hit_Sbt_Range_Free (Self => Self, Hit_Sbt => Hit_Sbt,
        Range_Value => Range_Value);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "RenderingDevice.hit_sbt_range_free: " & Status_Of_Call'Image;
      end if;
   end Hit_Sbt_Range_Free;

   Hit_Sbt_Range_Update_Bind : Runtime.Method_Cache;

   function Hit_Sbt_Range_Update
     (Self              : Godot.RenderingDevice.RenderingDevice;
      Hit_Sbt           : Godot.RID;
      Range_Value       : Long_Long_Integer;
      Offset            : Interfaces.Unsigned_32;
      Hit_Group_Indices : Godot.PackedInt32Array) return Godot.Global_Scope.Error is
      Hit_Sbt_Argument : aliased constant Godot.RID := Hit_Sbt;
      Range_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Range_Value);
      Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Hit_Sbt_Range_Update_Bind, "RenderingDevice", "hit_sbt_range_update", 1332346675,
         Runtime.Not_Null (Godot.Handle (Self)), [Hit_Sbt_Argument'Address, Range_Value_Argument'Address,
         Offset_Argument'Address, Hit_Group_Indices.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Hit_Sbt_Range_Update;

   procedure Hit_Sbt_Range_Update
     (Self              : Godot.RenderingDevice.RenderingDevice;
      Hit_Sbt           : Godot.RID;
      Range_Value       : Long_Long_Integer;
      Offset            : Interfaces.Unsigned_32;
      Hit_Group_Indices : Godot.PackedInt32Array) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Hit_Sbt_Range_Update (Self => Self, Hit_Sbt => Hit_Sbt,
        Range_Value => Range_Value, Offset => Offset, Hit_Group_Indices => Hit_Group_Indices);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "RenderingDevice.hit_sbt_range_update: " & Status_Of_Call'Image;
      end if;
   end Hit_Sbt_Range_Update;

   Screen_Get_Width_Bind : Runtime.Method_Cache;

   function Screen_Get_Width (Self : Godot.RenderingDevice.RenderingDevice; Screen : Integer := 0) return Integer is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Screen_Get_Width_Bind, "RenderingDevice", "screen_get_width", 1591665591,
         Runtime.Not_Null (Godot.Handle (Self)), [Screen_Argument'Address], Result'Address);
      return Integer (Result);
   end Screen_Get_Width;

   Screen_Get_Height_Bind : Runtime.Method_Cache;

   function Screen_Get_Height (Self : Godot.RenderingDevice.RenderingDevice; Screen : Integer := 0) return Integer is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Screen_Get_Height_Bind, "RenderingDevice", "screen_get_height", 1591665591,
         Runtime.Not_Null (Godot.Handle (Self)), [Screen_Argument'Address], Result'Address);
      return Integer (Result);
   end Screen_Get_Height;

   Screen_Get_Framebuffer_Format_Bind : Runtime.Method_Cache;

   function Screen_Get_Framebuffer_Format
     (Self   : Godot.RenderingDevice.RenderingDevice;
      Screen : Integer := 0) return Long_Long_Integer is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Screen_Get_Framebuffer_Format_Bind, "RenderingDevice", "screen_get_framebuffer_format",
         1591665591, Runtime.Not_Null (Godot.Handle (Self)), [Screen_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Screen_Get_Framebuffer_Format;

   Draw_List_Begin_For_Screen_Bind : Runtime.Method_Cache;

   function Draw_List_Begin_For_Screen
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Screen      : Integer := 0;
      Clear_Color : Godot.Color := Godot.Color'(0.0, 0.0, 0.0, 1.0)) return Long_Long_Integer is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Clear_Color_Argument : aliased constant Godot.Color := Clear_Color;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Draw_List_Begin_For_Screen_Bind, "RenderingDevice", "draw_list_begin_for_screen", 3988079995,
         Runtime.Not_Null (Godot.Handle (Self)), [Screen_Argument'Address, Clear_Color_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Draw_List_Begin_For_Screen;

   Draw_List_Begin_Bind : Runtime.Method_Cache;

   function Draw_List_Begin
     (Self                : Godot.RenderingDevice.RenderingDevice;
      Framebuffer         : Godot.RID;
      Draw_Flags          : Godot.RenderingDevice.DrawFlags := Godot.RenderingDevice.DrawFlags (0);
      Clear_Color_Values  : Godot.PackedColorArray := Godot.Empty;
      Clear_Depth_Value   : Float := 1.0;
      Clear_Stencil_Value : Interfaces.Unsigned_32 := 0;
      Region              : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Breadcrumb          : Interfaces.Unsigned_32 := 0) return Long_Long_Integer is
      Framebuffer_Argument : aliased constant Godot.RID := Framebuffer;
      Draw_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Draw_Flags));
      Clear_Depth_Value_Argument : aliased constant Long_Float := Long_Float (Clear_Depth_Value);
      Clear_Stencil_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Clear_Stencil_Value);
      Region_Argument : aliased constant Godot.Rect2 := Region;
      Breadcrumb_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Breadcrumb);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Draw_List_Begin_Bind, "RenderingDevice", "draw_list_begin", 1317926357,
         Runtime.Not_Null (Godot.Handle (Self)), [Framebuffer_Argument'Address, Draw_Flags_Argument'Address,
         Clear_Color_Values.Value.Native'Address, Clear_Depth_Value_Argument'Address,
         Clear_Stencil_Value_Argument'Address, Region_Argument'Address, Breadcrumb_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Draw_List_Begin;

   Draw_List_Begin_Split_Bind : Runtime.Method_Cache;

   function Draw_List_Begin_Split
     (Self                 : Godot.RenderingDevice.RenderingDevice;
      Framebuffer          : Godot.RID;
      Splits               : Interfaces.Unsigned_32;
      Initial_Color_Action : Godot.RenderingDevice.InitialAction;
      Final_Color_Action   : Godot.RenderingDevice.FinalAction;
      Initial_Depth_Action : Godot.RenderingDevice.InitialAction;
      Final_Depth_Action   : Godot.RenderingDevice.FinalAction;
      Clear_Color_Values   : Godot.PackedColorArray := Godot.Empty;
      Clear_Depth          : Float := 1.0;
      Clear_Stencil        : Interfaces.Unsigned_32 := 0;
      Region               : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Storage_Textures     : Godot.GArray := Godot.Empty) return Godot.PackedInt64Array is
      Framebuffer_Argument : aliased constant Godot.RID := Framebuffer;
      Splits_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Splits);
      Initial_Color_Action_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.InitialAction'Enum_Rep (Initial_Color_Action);
      Final_Color_Action_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.FinalAction'Enum_Rep (Final_Color_Action);
      Initial_Depth_Action_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.InitialAction'Enum_Rep (Initial_Depth_Action);
      Final_Depth_Action_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.FinalAction'Enum_Rep (Final_Depth_Action);
      Clear_Depth_Argument : aliased constant Long_Float := Long_Float (Clear_Depth);
      Clear_Stencil_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Clear_Stencil);
      Region_Argument : aliased constant Godot.Rect2 := Region;
      Result : aliased Godot.PackedInt64Array;
   begin
      Runtime.Call (Draw_List_Begin_Split_Bind, "RenderingDevice", "draw_list_begin_split", 2406300660,
         Runtime.Not_Null (Godot.Handle (Self)), [Framebuffer_Argument'Address, Splits_Argument'Address,
         Initial_Color_Action_Argument'Address, Final_Color_Action_Argument'Address,
         Initial_Depth_Action_Argument'Address, Final_Depth_Action_Argument'Address,
         Clear_Color_Values.Value.Native'Address, Clear_Depth_Argument'Address, Clear_Stencil_Argument'Address,
         Region_Argument'Address, Storage_Textures.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Draw_List_Begin_Split;

   Draw_List_Set_Blend_Constants_Bind : Runtime.Method_Cache;

   procedure Draw_List_Set_Blend_Constants
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Draw_List   : Long_Long_Integer;
      Color_Value : Godot.Color) is
      Draw_List_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Draw_List);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Draw_List_Set_Blend_Constants_Bind, "RenderingDevice", "draw_list_set_blend_constants",
         2878471219, Runtime.Not_Null (Godot.Handle (Self)), [Draw_List_Argument'Address,
         Color_Value_Argument'Address], System.Null_Address);
   end Draw_List_Set_Blend_Constants;

   Draw_List_Bind_Render_Pipeline_Bind : Runtime.Method_Cache;

   procedure Draw_List_Bind_Render_Pipeline
     (Self            : Godot.RenderingDevice.RenderingDevice;
      Draw_List       : Long_Long_Integer;
      Render_Pipeline : Godot.RID) is
      Draw_List_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Draw_List);
      Render_Pipeline_Argument : aliased constant Godot.RID := Render_Pipeline;
   begin
      Runtime.Call (Draw_List_Bind_Render_Pipeline_Bind, "RenderingDevice", "draw_list_bind_render_pipeline",
         4040184819, Runtime.Not_Null (Godot.Handle (Self)), [Draw_List_Argument'Address,
         Render_Pipeline_Argument'Address], System.Null_Address);
   end Draw_List_Bind_Render_Pipeline;

   Draw_List_Bind_Uniform_Set_Bind : Runtime.Method_Cache;

   procedure Draw_List_Bind_Uniform_Set
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Draw_List   : Long_Long_Integer;
      Uniform_Set : Godot.RID;
      Set_Index   : Interfaces.Unsigned_32) is
      Draw_List_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Draw_List);
      Uniform_Set_Argument : aliased constant Godot.RID := Uniform_Set;
      Set_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Set_Index);
   begin
      Runtime.Call (Draw_List_Bind_Uniform_Set_Bind, "RenderingDevice", "draw_list_bind_uniform_set", 749655778,
         Runtime.Not_Null (Godot.Handle (Self)), [Draw_List_Argument'Address, Uniform_Set_Argument'Address,
         Set_Index_Argument'Address], System.Null_Address);
   end Draw_List_Bind_Uniform_Set;

   Draw_List_Bind_Vertex_Array_Bind : Runtime.Method_Cache;

   procedure Draw_List_Bind_Vertex_Array
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Draw_List    : Long_Long_Integer;
      Vertex_Array : Godot.RID) is
      Draw_List_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Draw_List);
      Vertex_Array_Argument : aliased constant Godot.RID := Vertex_Array;
   begin
      Runtime.Call (Draw_List_Bind_Vertex_Array_Bind, "RenderingDevice", "draw_list_bind_vertex_array", 4040184819,
         Runtime.Not_Null (Godot.Handle (Self)), [Draw_List_Argument'Address, Vertex_Array_Argument'Address],
         System.Null_Address);
   end Draw_List_Bind_Vertex_Array;

   Draw_List_Bind_Vertex_Buffers_Format_Bind : Runtime.Method_Cache;

   procedure Draw_List_Bind_Vertex_Buffers_Format
     (Self           : Godot.RenderingDevice.RenderingDevice;
      Draw_List      : Long_Long_Integer;
      Vertex_Format  : Long_Long_Integer;
      Vertex_Count   : Interfaces.Unsigned_32;
      Vertex_Buffers : Godot.GArray;
      Offsets        : Godot.PackedInt64Array := Godot.Empty) is
      Draw_List_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Draw_List);
      Vertex_Format_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Vertex_Format);
      Vertex_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Vertex_Count);
   begin
      Runtime.Call (Draw_List_Bind_Vertex_Buffers_Format_Bind, "RenderingDevice",
         "draw_list_bind_vertex_buffers_format", 2008628980, Runtime.Not_Null (Godot.Handle (Self)),
         [Draw_List_Argument'Address, Vertex_Format_Argument'Address, Vertex_Count_Argument'Address,
         Vertex_Buffers.Value.Native'Address, Offsets.Value.Native'Address], System.Null_Address);
   end Draw_List_Bind_Vertex_Buffers_Format;

   Draw_List_Bind_Index_Array_Bind : Runtime.Method_Cache;

   procedure Draw_List_Bind_Index_Array
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Draw_List   : Long_Long_Integer;
      Index_Array : Godot.RID) is
      Draw_List_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Draw_List);
      Index_Array_Argument : aliased constant Godot.RID := Index_Array;
   begin
      Runtime.Call (Draw_List_Bind_Index_Array_Bind, "RenderingDevice", "draw_list_bind_index_array", 4040184819,
         Runtime.Not_Null (Godot.Handle (Self)), [Draw_List_Argument'Address, Index_Array_Argument'Address],
         System.Null_Address);
   end Draw_List_Bind_Index_Array;

   Draw_List_Set_Push_Constant_Bind : Runtime.Method_Cache;

   procedure Draw_List_Set_Push_Constant
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Draw_List  : Long_Long_Integer;
      Buffer     : Godot.PackedByteArray;
      Size_Bytes : Interfaces.Unsigned_32) is
      Draw_List_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Draw_List);
      Size_Bytes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size_Bytes);
   begin
      Runtime.Call (Draw_List_Set_Push_Constant_Bind, "RenderingDevice", "draw_list_set_push_constant", 2772371345,
         Runtime.Not_Null (Godot.Handle (Self)), [Draw_List_Argument'Address, Buffer.Value.Native'Address,
         Size_Bytes_Argument'Address], System.Null_Address);
   end Draw_List_Set_Push_Constant;

   Draw_List_Draw_Bind : Runtime.Method_Cache;

   procedure Draw_List_Draw
     (Self                    : Godot.RenderingDevice.RenderingDevice;
      Draw_List               : Long_Long_Integer;
      Use_Indices             : Boolean;
      Instances               : Interfaces.Unsigned_32;
      Procedural_Vertex_Count : Interfaces.Unsigned_32 := 0) is
      Draw_List_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Draw_List);
      Use_Indices_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Indices);
      Instances_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Instances);
      Procedural_Vertex_Count_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Procedural_Vertex_Count);
   begin
      Runtime.Call (Draw_List_Draw_Bind, "RenderingDevice", "draw_list_draw", 4230067973,
         Runtime.Not_Null (Godot.Handle (Self)), [Draw_List_Argument'Address, Use_Indices_Argument'Address,
         Instances_Argument'Address, Procedural_Vertex_Count_Argument'Address], System.Null_Address);
   end Draw_List_Draw;

   Draw_List_Draw_Indirect_Bind : Runtime.Method_Cache;

   procedure Draw_List_Draw_Indirect
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Draw_List   : Long_Long_Integer;
      Use_Indices : Boolean;
      Buffer      : Godot.RID;
      Offset      : Interfaces.Unsigned_32 := 0;
      Draw_Count  : Interfaces.Unsigned_32 := 1;
      Stride      : Interfaces.Unsigned_32 := 0) is
      Draw_List_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Draw_List);
      Use_Indices_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Indices);
      Buffer_Argument : aliased constant Godot.RID := Buffer;
      Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset);
      Draw_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Draw_Count);
      Stride_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Stride);
   begin
      Runtime.Call (Draw_List_Draw_Indirect_Bind, "RenderingDevice", "draw_list_draw_indirect", 1092133571,
         Runtime.Not_Null (Godot.Handle (Self)), [Draw_List_Argument'Address, Use_Indices_Argument'Address,
         Buffer_Argument'Address, Offset_Argument'Address, Draw_Count_Argument'Address, Stride_Argument'Address],
         System.Null_Address);
   end Draw_List_Draw_Indirect;

   Draw_List_Enable_Scissor_Bind : Runtime.Method_Cache;

   procedure Draw_List_Enable_Scissor
     (Self      : Godot.RenderingDevice.RenderingDevice;
      Draw_List : Long_Long_Integer;
      Rect      : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0))) is
      Draw_List_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Draw_List);
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
   begin
      Runtime.Call (Draw_List_Enable_Scissor_Bind, "RenderingDevice", "draw_list_enable_scissor", 244650101,
         Runtime.Not_Null (Godot.Handle (Self)), [Draw_List_Argument'Address, Rect_Argument'Address],
         System.Null_Address);
   end Draw_List_Enable_Scissor;

   Draw_List_Disable_Scissor_Bind : Runtime.Method_Cache;

   procedure Draw_List_Disable_Scissor (Self : Godot.RenderingDevice.RenderingDevice; Draw_List : Long_Long_Integer) is
      Draw_List_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Draw_List);
   begin
      Runtime.Call (Draw_List_Disable_Scissor_Bind, "RenderingDevice", "draw_list_disable_scissor", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Draw_List_Argument'Address], System.Null_Address);
   end Draw_List_Disable_Scissor;

   Draw_List_Switch_To_Next_Pass_Bind : Runtime.Method_Cache;

   function Draw_List_Switch_To_Next_Pass (Self : Godot.RenderingDevice.RenderingDevice) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Draw_List_Switch_To_Next_Pass_Bind, "RenderingDevice", "draw_list_switch_to_next_pass",
         2455072627, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Draw_List_Switch_To_Next_Pass;

   Draw_List_Switch_To_Next_Pass_Split_Bind : Runtime.Method_Cache;

   function Draw_List_Switch_To_Next_Pass_Split
     (Self   : Godot.RenderingDevice.RenderingDevice;
      Splits : Interfaces.Unsigned_32) return Godot.PackedInt64Array is
      Splits_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Splits);
      Result : aliased Godot.PackedInt64Array;
   begin
      Runtime.Call (Draw_List_Switch_To_Next_Pass_Split_Bind, "RenderingDevice",
         "draw_list_switch_to_next_pass_split", 2865087369, Runtime.Not_Null (Godot.Handle (Self)),
         [Splits_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Draw_List_Switch_To_Next_Pass_Split;

   Draw_List_End_Bind : Runtime.Method_Cache;

   procedure Draw_List_End (Self : Godot.RenderingDevice.RenderingDevice) is
   begin
      Runtime.Call (Draw_List_End_Bind, "RenderingDevice", "draw_list_end", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Draw_List_End;

   Compute_List_Begin_Bind : Runtime.Method_Cache;

   function Compute_List_Begin (Self : Godot.RenderingDevice.RenderingDevice) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Compute_List_Begin_Bind, "RenderingDevice", "compute_list_begin", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Compute_List_Begin;

   Compute_List_Bind_Compute_Pipeline_Bind : Runtime.Method_Cache;

   procedure Compute_List_Bind_Compute_Pipeline
     (Self             : Godot.RenderingDevice.RenderingDevice;
      Compute_List     : Long_Long_Integer;
      Compute_Pipeline : Godot.RID) is
      Compute_List_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Compute_List);
      Compute_Pipeline_Argument : aliased constant Godot.RID := Compute_Pipeline;
   begin
      Runtime.Call (Compute_List_Bind_Compute_Pipeline_Bind, "RenderingDevice", "compute_list_bind_compute_pipeline",
         4040184819, Runtime.Not_Null (Godot.Handle (Self)), [Compute_List_Argument'Address,
         Compute_Pipeline_Argument'Address], System.Null_Address);
   end Compute_List_Bind_Compute_Pipeline;

   Compute_List_Set_Push_Constant_Bind : Runtime.Method_Cache;

   procedure Compute_List_Set_Push_Constant
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Compute_List : Long_Long_Integer;
      Buffer       : Godot.PackedByteArray;
      Size_Bytes   : Interfaces.Unsigned_32) is
      Compute_List_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Compute_List);
      Size_Bytes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size_Bytes);
   begin
      Runtime.Call (Compute_List_Set_Push_Constant_Bind, "RenderingDevice", "compute_list_set_push_constant",
         2772371345, Runtime.Not_Null (Godot.Handle (Self)), [Compute_List_Argument'Address,
         Buffer.Value.Native'Address, Size_Bytes_Argument'Address], System.Null_Address);
   end Compute_List_Set_Push_Constant;

   Compute_List_Bind_Uniform_Set_Bind : Runtime.Method_Cache;

   procedure Compute_List_Bind_Uniform_Set
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Compute_List : Long_Long_Integer;
      Uniform_Set  : Godot.RID;
      Set_Index    : Interfaces.Unsigned_32) is
      Compute_List_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Compute_List);
      Uniform_Set_Argument : aliased constant Godot.RID := Uniform_Set;
      Set_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Set_Index);
   begin
      Runtime.Call (Compute_List_Bind_Uniform_Set_Bind, "RenderingDevice", "compute_list_bind_uniform_set", 749655778,
         Runtime.Not_Null (Godot.Handle (Self)), [Compute_List_Argument'Address, Uniform_Set_Argument'Address,
         Set_Index_Argument'Address], System.Null_Address);
   end Compute_List_Bind_Uniform_Set;

   Compute_List_Dispatch_Bind : Runtime.Method_Cache;

   procedure Compute_List_Dispatch
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Compute_List : Long_Long_Integer;
      X_Groups     : Interfaces.Unsigned_32;
      Y_Groups     : Interfaces.Unsigned_32;
      Z_Groups     : Interfaces.Unsigned_32) is
      Compute_List_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Compute_List);
      X_Groups_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (X_Groups);
      Y_Groups_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Y_Groups);
      Z_Groups_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Z_Groups);
   begin
      Runtime.Call (Compute_List_Dispatch_Bind, "RenderingDevice", "compute_list_dispatch", 4275841770,
         Runtime.Not_Null (Godot.Handle (Self)), [Compute_List_Argument'Address, X_Groups_Argument'Address,
         Y_Groups_Argument'Address, Z_Groups_Argument'Address], System.Null_Address);
   end Compute_List_Dispatch;

   Compute_List_Dispatch_Indirect_Bind : Runtime.Method_Cache;

   procedure Compute_List_Dispatch_Indirect
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Compute_List : Long_Long_Integer;
      Buffer       : Godot.RID;
      Offset       : Interfaces.Unsigned_32) is
      Compute_List_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Compute_List);
      Buffer_Argument : aliased constant Godot.RID := Buffer;
      Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset);
   begin
      Runtime.Call (Compute_List_Dispatch_Indirect_Bind, "RenderingDevice", "compute_list_dispatch_indirect",
         749655778, Runtime.Not_Null (Godot.Handle (Self)), [Compute_List_Argument'Address, Buffer_Argument'Address,
         Offset_Argument'Address], System.Null_Address);
   end Compute_List_Dispatch_Indirect;

   Compute_List_Add_Barrier_Bind : Runtime.Method_Cache;

   procedure Compute_List_Add_Barrier
     (Self         : Godot.RenderingDevice.RenderingDevice;
      Compute_List : Long_Long_Integer) is
      Compute_List_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Compute_List);
   begin
      Runtime.Call (Compute_List_Add_Barrier_Bind, "RenderingDevice", "compute_list_add_barrier", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Compute_List_Argument'Address], System.Null_Address);
   end Compute_List_Add_Barrier;

   Compute_List_End_Bind : Runtime.Method_Cache;

   procedure Compute_List_End (Self : Godot.RenderingDevice.RenderingDevice) is
   begin
      Runtime.Call (Compute_List_End_Bind, "RenderingDevice", "compute_list_end", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Compute_List_End;

   Raytracing_List_Begin_Bind : Runtime.Method_Cache;

   function Raytracing_List_Begin (Self : Godot.RenderingDevice.RenderingDevice) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Raytracing_List_Begin_Bind, "RenderingDevice", "raytracing_list_begin", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Raytracing_List_Begin;

   Raytracing_List_Bind_Raytracing_Pipeline_Bind : Runtime.Method_Cache;

   procedure Raytracing_List_Bind_Raytracing_Pipeline
     (Self                : Godot.RenderingDevice.RenderingDevice;
      Raytracing_List     : Long_Long_Integer;
      Raytracing_Pipeline : Godot.RID) is
      Raytracing_List_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Raytracing_List);
      Raytracing_Pipeline_Argument : aliased constant Godot.RID := Raytracing_Pipeline;
   begin
      Runtime.Call (Raytracing_List_Bind_Raytracing_Pipeline_Bind, "RenderingDevice",
         "raytracing_list_bind_raytracing_pipeline", 4040184819, Runtime.Not_Null (Godot.Handle (Self)),
         [Raytracing_List_Argument'Address, Raytracing_Pipeline_Argument'Address], System.Null_Address);
   end Raytracing_List_Bind_Raytracing_Pipeline;

   Raytracing_List_Set_Push_Constant_Bind : Runtime.Method_Cache;

   procedure Raytracing_List_Set_Push_Constant
     (Self            : Godot.RenderingDevice.RenderingDevice;
      Raytracing_List : Long_Long_Integer;
      Buffer          : Godot.PackedByteArray;
      Size_Bytes      : Interfaces.Unsigned_32) is
      Raytracing_List_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Raytracing_List);
      Size_Bytes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size_Bytes);
   begin
      Runtime.Call (Raytracing_List_Set_Push_Constant_Bind, "RenderingDevice", "raytracing_list_set_push_constant",
         2772371345, Runtime.Not_Null (Godot.Handle (Self)), [Raytracing_List_Argument'Address,
         Buffer.Value.Native'Address, Size_Bytes_Argument'Address], System.Null_Address);
   end Raytracing_List_Set_Push_Constant;

   Raytracing_List_Bind_Uniform_Set_Bind : Runtime.Method_Cache;

   procedure Raytracing_List_Bind_Uniform_Set
     (Self            : Godot.RenderingDevice.RenderingDevice;
      Raytracing_List : Long_Long_Integer;
      Uniform_Set     : Godot.RID;
      Set_Index       : Interfaces.Unsigned_32) is
      Raytracing_List_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Raytracing_List);
      Uniform_Set_Argument : aliased constant Godot.RID := Uniform_Set;
      Set_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Set_Index);
   begin
      Runtime.Call (Raytracing_List_Bind_Uniform_Set_Bind, "RenderingDevice", "raytracing_list_bind_uniform_set",
         749655778, Runtime.Not_Null (Godot.Handle (Self)), [Raytracing_List_Argument'Address,
         Uniform_Set_Argument'Address, Set_Index_Argument'Address], System.Null_Address);
   end Raytracing_List_Bind_Uniform_Set;

   Raytracing_List_Trace_Rays_Bind : Runtime.Method_Cache;

   procedure Raytracing_List_Trace_Rays
     (Self                : Godot.RenderingDevice.RenderingDevice;
      Raytracing_List     : Long_Long_Integer;
      Raygen_Shader_Index : Interfaces.Unsigned_32;
      Hit_Sbt             : Godot.RID;
      Width               : Interfaces.Unsigned_32;
      Height              : Interfaces.Unsigned_32;
      Depth               : Interfaces.Unsigned_32) is
      Raytracing_List_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Raytracing_List);
      Raygen_Shader_Index_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Raygen_Shader_Index);
      Hit_Sbt_Argument : aliased constant Godot.RID := Hit_Sbt;
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
      Depth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Depth);
   begin
      Runtime.Call (Raytracing_List_Trace_Rays_Bind, "RenderingDevice", "raytracing_list_trace_rays", 2559472681,
         Runtime.Not_Null (Godot.Handle (Self)), [Raytracing_List_Argument'Address,
         Raygen_Shader_Index_Argument'Address, Hit_Sbt_Argument'Address, Width_Argument'Address,
         Height_Argument'Address, Depth_Argument'Address], System.Null_Address);
   end Raytracing_List_Trace_Rays;

   Raytracing_List_End_Bind : Runtime.Method_Cache;

   procedure Raytracing_List_End (Self : Godot.RenderingDevice.RenderingDevice) is
   begin
      Runtime.Call (Raytracing_List_End_Bind, "RenderingDevice", "raytracing_list_end", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Raytracing_List_End;

   Free_Rid_Bind : Runtime.Method_Cache;

   procedure Free_Rid (Self : Godot.RenderingDevice.RenderingDevice; Rid_Value : Godot.RID) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
   begin
      Runtime.Call (Free_Rid_Bind, "RenderingDevice", "free_rid", 2722037293, Runtime.Not_Null (Godot.Handle (Self)),
         [Rid_Value_Argument'Address], System.Null_Address);
   end Free_Rid;

   Capture_Timestamp_Bind : Runtime.Method_Cache;

   procedure Capture_Timestamp (Self : Godot.RenderingDevice.RenderingDevice; Name : Godot.GString) is
   begin
      Runtime.Call (Capture_Timestamp_Bind, "RenderingDevice", "capture_timestamp", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Capture_Timestamp;

   Get_Captured_Timestamps_Count_Bind : Runtime.Method_Cache;

   function Get_Captured_Timestamps_Count
     (Self : Godot.RenderingDevice.RenderingDevice) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Captured_Timestamps_Count_Bind, "RenderingDevice", "get_captured_timestamps_count",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Captured_Timestamps_Count;

   Get_Captured_Timestamps_Frame_Bind : Runtime.Method_Cache;

   function Get_Captured_Timestamps_Frame
     (Self : Godot.RenderingDevice.RenderingDevice) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Captured_Timestamps_Frame_Bind, "RenderingDevice", "get_captured_timestamps_frame",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Captured_Timestamps_Frame;

   Get_Captured_Timestamp_Gpu_Time_Bind : Runtime.Method_Cache;

   function Get_Captured_Timestamp_Gpu_Time
     (Self  : Godot.RenderingDevice.RenderingDevice;
      Index : Interfaces.Unsigned_32) return Interfaces.Unsigned_64 is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Captured_Timestamp_Gpu_Time_Bind, "RenderingDevice", "get_captured_timestamp_gpu_time",
         923996154, Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Captured_Timestamp_Gpu_Time;

   Get_Captured_Timestamp_Cpu_Time_Bind : Runtime.Method_Cache;

   function Get_Captured_Timestamp_Cpu_Time
     (Self  : Godot.RenderingDevice.RenderingDevice;
      Index : Interfaces.Unsigned_32) return Interfaces.Unsigned_64 is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Captured_Timestamp_Cpu_Time_Bind, "RenderingDevice", "get_captured_timestamp_cpu_time",
         923996154, Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Captured_Timestamp_Cpu_Time;

   Get_Captured_Timestamp_Name_Bind : Runtime.Method_Cache;

   function Get_Captured_Timestamp_Name
     (Self  : Godot.RenderingDevice.RenderingDevice;
      Index : Interfaces.Unsigned_32) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Captured_Timestamp_Name_Bind, "RenderingDevice", "get_captured_timestamp_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Captured_Timestamp_Name;

   Has_Feature_Bind : Runtime.Method_Cache;

   function Has_Feature
     (Self    : Godot.RenderingDevice.RenderingDevice;
      Feature : Godot.RenderingDevice.Features) return Boolean is
      Feature_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingDevice.Features'Enum_Rep (Feature);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Feature_Bind, "RenderingDevice", "has_feature", 1772728326,
         Runtime.Not_Null (Godot.Handle (Self)), [Feature_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Feature;

   Limit_Get_Bind : Runtime.Method_Cache;

   function Limit_Get
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Limit_Value : Godot.RenderingDevice.Limit) return Interfaces.Unsigned_64 is
      Limit_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.Limit'Enum_Rep (Limit_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Limit_Get_Bind, "RenderingDevice", "limit_get", 1559202131,
         Runtime.Not_Null (Godot.Handle (Self)), [Limit_Value_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Limit_Get;

   Get_Frame_Delay_Bind : Runtime.Method_Cache;

   function Get_Frame_Delay (Self : Godot.RenderingDevice.RenderingDevice) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Frame_Delay_Bind, "RenderingDevice", "get_frame_delay", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Frame_Delay;

   Submit_Bind : Runtime.Method_Cache;

   procedure Submit (Self : Godot.RenderingDevice.RenderingDevice) is
   begin
      Runtime.Call (Submit_Bind, "RenderingDevice", "submit", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Submit;

   Sync_Bind : Runtime.Method_Cache;

   procedure Sync (Self : Godot.RenderingDevice.RenderingDevice) is
   begin
      Runtime.Call (Sync_Bind, "RenderingDevice", "sync", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Sync;

   Barrier_Bind : Runtime.Method_Cache;

   procedure Barrier
     (Self : Godot.RenderingDevice.RenderingDevice;
      From : Godot.RenderingDevice.BarrierMask := Godot.RenderingDevice.BarrierMask (32767);
      To   : Godot.RenderingDevice.BarrierMask := Godot.RenderingDevice.BarrierMask (32767)) is
      From_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (From));
      To_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (To));
   begin
      Runtime.Call (Barrier_Bind, "RenderingDevice", "barrier", 3718155691, Runtime.Not_Null (Godot.Handle (Self)),
         [From_Argument'Address, To_Argument'Address], System.Null_Address);
   end Barrier;

   Full_Barrier_Bind : Runtime.Method_Cache;

   procedure Full_Barrier (Self : Godot.RenderingDevice.RenderingDevice) is
   begin
      Runtime.Call (Full_Barrier_Bind, "RenderingDevice", "full_barrier", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Full_Barrier;

   Create_Local_Device_Bind : Runtime.Method_Cache;

   function Create_Local_Device
     (Self : Godot.RenderingDevice.RenderingDevice) return Godot.RenderingDevice.RenderingDevice'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Local_Device_Bind, "RenderingDevice", "create_local_device", 2846302423,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.RenderingDevice'Class (Runtime.Wrap (Result,
         Godot.RenderingDevice.RenderingDevice'Tag, Owned => False));
   end Create_Local_Device;

   Set_Resource_Name_Bind : Runtime.Method_Cache;

   procedure Set_Resource_Name
     (Self : Godot.RenderingDevice.RenderingDevice;
      Id   : Godot.RID;
      Name : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Set_Resource_Name_Bind, "RenderingDevice", "set_resource_name", 2726140452,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Name.Value.Native'Address], System.Null_Address);
   end Set_Resource_Name;

   Draw_Command_Begin_Label_Bind : Runtime.Method_Cache;

   procedure Draw_Command_Begin_Label
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Name        : Godot.GString;
      Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Draw_Command_Begin_Label_Bind, "RenderingDevice", "draw_command_begin_label", 1636512886,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Draw_Command_Begin_Label;

   Draw_Command_Insert_Label_Bind : Runtime.Method_Cache;

   procedure Draw_Command_Insert_Label
     (Self        : Godot.RenderingDevice.RenderingDevice;
      Name        : Godot.GString;
      Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Draw_Command_Insert_Label_Bind, "RenderingDevice", "draw_command_insert_label", 1636512886,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Draw_Command_Insert_Label;

   Draw_Command_End_Label_Bind : Runtime.Method_Cache;

   procedure Draw_Command_End_Label (Self : Godot.RenderingDevice.RenderingDevice) is
   begin
      Runtime.Call (Draw_Command_End_Label_Bind, "RenderingDevice", "draw_command_end_label", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Draw_Command_End_Label;

   Get_Device_Vendor_Name_Bind : Runtime.Method_Cache;

   function Get_Device_Vendor_Name (Self : Godot.RenderingDevice.RenderingDevice) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Device_Vendor_Name_Bind, "RenderingDevice", "get_device_vendor_name", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Device_Vendor_Name;

   Get_Device_Name_Bind : Runtime.Method_Cache;

   function Get_Device_Name (Self : Godot.RenderingDevice.RenderingDevice) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Device_Name_Bind, "RenderingDevice", "get_device_name", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Device_Name;

   Get_Device_Pipeline_Cache_Uuid_Bind : Runtime.Method_Cache;

   function Get_Device_Pipeline_Cache_Uuid (Self : Godot.RenderingDevice.RenderingDevice) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Device_Pipeline_Cache_Uuid_Bind, "RenderingDevice", "get_device_pipeline_cache_uuid",
         201670096, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Device_Pipeline_Cache_Uuid;

   Get_Memory_Usage_Bind : Runtime.Method_Cache;

   function Get_Memory_Usage
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Type_Value : Godot.RenderingDevice.MemoryType) return Interfaces.Unsigned_64 is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.MemoryType'Enum_Rep (Type_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Memory_Usage_Bind, "RenderingDevice", "get_memory_usage", 251690689,
         Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Memory_Usage;

   Get_Driver_Resource_Bind : Runtime.Method_Cache;

   function Get_Driver_Resource
     (Self      : Godot.RenderingDevice.RenderingDevice;
      Resource  : Godot.RenderingDevice.DriverResource;
      Rid_Value : Godot.RID;
      Index     : Interfaces.Unsigned_64) return Interfaces.Unsigned_64 is
      Resource_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.DriverResource'Enum_Rep (Resource);
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Index_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Driver_Resource_Bind, "RenderingDevice", "get_driver_resource", 501815484,
         Runtime.Not_Null (Godot.Handle (Self)), [Resource_Argument'Address, Rid_Value_Argument'Address,
         Index_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Driver_Resource;

   Get_Perf_Report_Bind : Runtime.Method_Cache;

   function Get_Perf_Report (Self : Godot.RenderingDevice.RenderingDevice) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Perf_Report_Bind, "RenderingDevice", "get_perf_report", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Perf_Report;

   Get_Driver_And_Device_Memory_Report_Bind : Runtime.Method_Cache;

   function Get_Driver_And_Device_Memory_Report (Self : Godot.RenderingDevice.RenderingDevice) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Driver_And_Device_Memory_Report_Bind, "RenderingDevice",
         "get_driver_and_device_memory_report", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Driver_And_Device_Memory_Report;

   Get_Tracked_Object_Name_Bind : Runtime.Method_Cache;

   function Get_Tracked_Object_Name
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Type_Index : Interfaces.Unsigned_32) return Godot.GString is
      Type_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Type_Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Tracked_Object_Name_Bind, "RenderingDevice", "get_tracked_object_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Type_Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Tracked_Object_Name;

   Get_Tracked_Object_Type_Count_Bind : Runtime.Method_Cache;

   function Get_Tracked_Object_Type_Count
     (Self : Godot.RenderingDevice.RenderingDevice) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tracked_Object_Type_Count_Bind, "RenderingDevice", "get_tracked_object_type_count",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Tracked_Object_Type_Count;

   Get_Driver_Total_Memory_Bind : Runtime.Method_Cache;

   function Get_Driver_Total_Memory (Self : Godot.RenderingDevice.RenderingDevice) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Driver_Total_Memory_Bind, "RenderingDevice", "get_driver_total_memory", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Driver_Total_Memory;

   Get_Driver_Allocation_Count_Bind : Runtime.Method_Cache;

   function Get_Driver_Allocation_Count (Self : Godot.RenderingDevice.RenderingDevice) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Driver_Allocation_Count_Bind, "RenderingDevice", "get_driver_allocation_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Driver_Allocation_Count;

   Get_Driver_Memory_By_Object_Type_Bind : Runtime.Method_Cache;

   function Get_Driver_Memory_By_Object_Type
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Type_Value : Interfaces.Unsigned_32) return Interfaces.Unsigned_64 is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Type_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Driver_Memory_By_Object_Type_Bind, "RenderingDevice", "get_driver_memory_by_object_type",
         923996154, Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Driver_Memory_By_Object_Type;

   Get_Driver_Allocs_By_Object_Type_Bind : Runtime.Method_Cache;

   function Get_Driver_Allocs_By_Object_Type
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Type_Value : Interfaces.Unsigned_32) return Interfaces.Unsigned_64 is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Type_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Driver_Allocs_By_Object_Type_Bind, "RenderingDevice", "get_driver_allocs_by_object_type",
         923996154, Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Driver_Allocs_By_Object_Type;

   Get_Device_Total_Memory_Bind : Runtime.Method_Cache;

   function Get_Device_Total_Memory (Self : Godot.RenderingDevice.RenderingDevice) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Device_Total_Memory_Bind, "RenderingDevice", "get_device_total_memory", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Device_Total_Memory;

   Get_Device_Allocation_Count_Bind : Runtime.Method_Cache;

   function Get_Device_Allocation_Count (Self : Godot.RenderingDevice.RenderingDevice) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Device_Allocation_Count_Bind, "RenderingDevice", "get_device_allocation_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Device_Allocation_Count;

   Get_Device_Memory_By_Object_Type_Bind : Runtime.Method_Cache;

   function Get_Device_Memory_By_Object_Type
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Type_Value : Interfaces.Unsigned_32) return Interfaces.Unsigned_64 is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Type_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Device_Memory_By_Object_Type_Bind, "RenderingDevice", "get_device_memory_by_object_type",
         923996154, Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Device_Memory_By_Object_Type;

   Get_Device_Allocs_By_Object_Type_Bind : Runtime.Method_Cache;

   function Get_Device_Allocs_By_Object_Type
     (Self       : Godot.RenderingDevice.RenderingDevice;
      Type_Value : Interfaces.Unsigned_32) return Interfaces.Unsigned_64 is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Type_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Device_Allocs_By_Object_Type_Bind, "RenderingDevice", "get_device_allocs_by_object_type",
         923996154, Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Device_Allocs_By_Object_Type;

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
         Class := Registry.New_Class (Name, "RenderingDevice", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("RenderingDevice", Godot.RenderingDevice.RenderingDevice'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.RenderingDevice;
