--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderingDevice;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.RDTextureFormat is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDTextureFormat.RDTextureFormat do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDTextureFormat'Class is
   begin
      return RDTextureFormat'Class (Runtime.Construct_Object ("RDTextureFormat", RDTextureFormat'Tag, Counted => True));
   end Create;

   Set_Format_Bind : Runtime.Method_Cache;

   procedure Set_Format (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Godot.RenderingDevice.DataFormat) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.DataFormat'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Format_Bind, "RDTextureFormat", "set_format", 565531219, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Format;

   Get_Format_Bind : Runtime.Method_Cache;

   function Get_Format (Self : Godot.RDTextureFormat.RDTextureFormat) return Godot.RenderingDevice.DataFormat is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Format_Bind, "RDTextureFormat", "get_format", 2235804183, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.DataFormat'Enum_Val (Result);
   end Get_Format;

   Set_Width_Bind : Runtime.Method_Cache;

   procedure Set_Width (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Width_Bind, "RDTextureFormat", "set_width", 1286410249, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Width;

   Get_Width_Bind : Runtime.Method_Cache;

   function Get_Width (Self : Godot.RDTextureFormat.RDTextureFormat) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Width_Bind, "RDTextureFormat", "get_width", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Width;

   Set_Height_Bind : Runtime.Method_Cache;

   procedure Set_Height (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Height_Bind, "RDTextureFormat", "set_height", 1286410249, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Height;

   Get_Height_Bind : Runtime.Method_Cache;

   function Get_Height (Self : Godot.RDTextureFormat.RDTextureFormat) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Height_Bind, "RDTextureFormat", "get_height", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Height;

   Set_Depth_Bind : Runtime.Method_Cache;

   procedure Set_Depth (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Depth_Bind, "RDTextureFormat", "set_depth", 1286410249, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Depth;

   Get_Depth_Bind : Runtime.Method_Cache;

   function Get_Depth (Self : Godot.RDTextureFormat.RDTextureFormat) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Depth_Bind, "RDTextureFormat", "get_depth", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Depth;

   Set_Array_Layers_Bind : Runtime.Method_Cache;

   procedure Set_Array_Layers (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Array_Layers_Bind, "RDTextureFormat", "set_array_layers", 1286410249, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Array_Layers;

   Get_Array_Layers_Bind : Runtime.Method_Cache;

   function Get_Array_Layers (Self : Godot.RDTextureFormat.RDTextureFormat) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Array_Layers_Bind, "RDTextureFormat", "get_array_layers", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Array_Layers;

   Set_Mipmaps_Bind : Runtime.Method_Cache;

   procedure Set_Mipmaps (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Mipmaps_Bind, "RDTextureFormat", "set_mipmaps", 1286410249, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Mipmaps;

   Get_Mipmaps_Bind : Runtime.Method_Cache;

   function Get_Mipmaps (Self : Godot.RDTextureFormat.RDTextureFormat) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mipmaps_Bind, "RDTextureFormat", "get_mipmaps", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Mipmaps;

   Set_Texture_Type_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Type
     (Self     : Godot.RDTextureFormat.RDTextureFormat;
      P_Member : Godot.RenderingDevice.TextureType) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.TextureType'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Texture_Type_Bind, "RDTextureFormat", "set_texture_type", 652343381, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Texture_Type;

   Get_Texture_Type_Bind : Runtime.Method_Cache;

   function Get_Texture_Type (Self : Godot.RDTextureFormat.RDTextureFormat) return Godot.RenderingDevice.TextureType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Texture_Type_Bind, "RDTextureFormat", "get_texture_type", 4036357416, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.TextureType'Enum_Val (Result);
   end Get_Texture_Type;

   Set_Samples_Bind : Runtime.Method_Cache;

   procedure Set_Samples
     (Self     : Godot.RDTextureFormat.RDTextureFormat;
      P_Member : Godot.RenderingDevice.TextureSamples) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.TextureSamples'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Samples_Bind, "RDTextureFormat", "set_samples", 3774171498, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Samples;

   Get_Samples_Bind : Runtime.Method_Cache;

   function Get_Samples (Self : Godot.RDTextureFormat.RDTextureFormat) return Godot.RenderingDevice.TextureSamples is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Samples_Bind, "RDTextureFormat", "get_samples", 407791724, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.TextureSamples'Enum_Val (Result);
   end Get_Samples;

   Set_Usage_Bits_Bind : Runtime.Method_Cache;

   procedure Set_Usage_Bits
     (Self     : Godot.RDTextureFormat.RDTextureFormat;
      P_Member : Godot.RenderingDevice.TextureUsageBits) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (P_Member));
   begin
      Runtime.Call (Set_Usage_Bits_Bind, "RDTextureFormat", "set_usage_bits", 245642367, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Usage_Bits;

   Get_Usage_Bits_Bind : Runtime.Method_Cache;

   function Get_Usage_Bits
     (Self : Godot.RDTextureFormat.RDTextureFormat) return Godot.RenderingDevice.TextureUsageBits is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Usage_Bits_Bind, "RDTextureFormat", "get_usage_bits", 1313398998, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.TextureUsageBits (Runtime.To_Unsigned_64 (Result));
   end Get_Usage_Bits;

   Set_Is_Resolve_Buffer_Bind : Runtime.Method_Cache;

   procedure Set_Is_Resolve_Buffer (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Boolean) is
      P_Member_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (P_Member);
   begin
      Runtime.Call (Set_Is_Resolve_Buffer_Bind, "RDTextureFormat", "set_is_resolve_buffer", 2586408642,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Is_Resolve_Buffer;

   Get_Is_Resolve_Buffer_Bind : Runtime.Method_Cache;

   function Get_Is_Resolve_Buffer (Self : Godot.RDTextureFormat.RDTextureFormat) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Is_Resolve_Buffer_Bind, "RDTextureFormat", "get_is_resolve_buffer", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Is_Resolve_Buffer;

   Set_Is_Discardable_Bind : Runtime.Method_Cache;

   procedure Set_Is_Discardable (Self : Godot.RDTextureFormat.RDTextureFormat; P_Member : Boolean) is
      P_Member_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (P_Member);
   begin
      Runtime.Call (Set_Is_Discardable_Bind, "RDTextureFormat", "set_is_discardable", 2586408642, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Is_Discardable;

   Get_Is_Discardable_Bind : Runtime.Method_Cache;

   function Get_Is_Discardable (Self : Godot.RDTextureFormat.RDTextureFormat) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Is_Discardable_Bind, "RDTextureFormat", "get_is_discardable", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Is_Discardable;

   Add_Shareable_Format_Bind : Runtime.Method_Cache;

   procedure Add_Shareable_Format
     (Self   : Godot.RDTextureFormat.RDTextureFormat;
      Format : Godot.RenderingDevice.DataFormat) is
      Format_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingDevice.DataFormat'Enum_Rep (Format);
   begin
      Runtime.Call (Add_Shareable_Format_Bind, "RDTextureFormat", "add_shareable_format", 565531219,
         Godot.Handle (Self), [Format_Argument'Address], System.Null_Address);
   end Add_Shareable_Format;

   Remove_Shareable_Format_Bind : Runtime.Method_Cache;

   procedure Remove_Shareable_Format
     (Self   : Godot.RDTextureFormat.RDTextureFormat;
      Format : Godot.RenderingDevice.DataFormat) is
      Format_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingDevice.DataFormat'Enum_Rep (Format);
   begin
      Runtime.Call (Remove_Shareable_Format_Bind, "RDTextureFormat", "remove_shareable_format", 565531219,
         Godot.Handle (Self), [Format_Argument'Address], System.Null_Address);
   end Remove_Shareable_Format;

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
         Class := Registry.New_Class (Name, "RDTextureFormat", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDTextureFormat", Godot.RDTextureFormat.RDTextureFormat'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.RDTextureFormat;
