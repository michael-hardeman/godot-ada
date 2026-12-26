--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderingDevice;
with Godot.Runtime;
with Interfaces;
with System;

package body Godot.RDTextureView is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDTextureView.RDTextureView do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDTextureView'Class is
   begin
      return RDTextureView'Class (Runtime.Construct_Object ("RDTextureView", RDTextureView'Tag));
   end Create;

   Set_Format_Override_Bind : Runtime.Method_Cache;

   procedure Set_Format_Override
     (Self     : Godot.RDTextureView.RDTextureView;
      P_Member : Godot.RenderingDevice.DataFormat) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.DataFormat'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Format_Override_Bind, "RDTextureView", "set_format_override", 565531219,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Format_Override;

   Get_Format_Override_Bind : Runtime.Method_Cache;

   function Get_Format_Override (Self : Godot.RDTextureView.RDTextureView) return Godot.RenderingDevice.DataFormat is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Format_Override_Bind, "RDTextureView", "get_format_override", 2235804183,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.DataFormat'Enum_Val (Result);
   end Get_Format_Override;

   Set_Swizzle_R_Bind : Runtime.Method_Cache;

   procedure Set_Swizzle_R
     (Self     : Godot.RDTextureView.RDTextureView;
      P_Member : Godot.RenderingDevice.TextureSwizzle) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.TextureSwizzle'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Swizzle_R_Bind, "RDTextureView", "set_swizzle_r", 3833362581,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Swizzle_R;

   Get_Swizzle_R_Bind : Runtime.Method_Cache;

   function Get_Swizzle_R (Self : Godot.RDTextureView.RDTextureView) return Godot.RenderingDevice.TextureSwizzle is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Swizzle_R_Bind, "RDTextureView", "get_swizzle_r", 4150792614,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.TextureSwizzle'Enum_Val (Result);
   end Get_Swizzle_R;

   Set_Swizzle_G_Bind : Runtime.Method_Cache;

   procedure Set_Swizzle_G
     (Self     : Godot.RDTextureView.RDTextureView;
      P_Member : Godot.RenderingDevice.TextureSwizzle) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.TextureSwizzle'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Swizzle_G_Bind, "RDTextureView", "set_swizzle_g", 3833362581,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Swizzle_G;

   Get_Swizzle_G_Bind : Runtime.Method_Cache;

   function Get_Swizzle_G (Self : Godot.RDTextureView.RDTextureView) return Godot.RenderingDevice.TextureSwizzle is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Swizzle_G_Bind, "RDTextureView", "get_swizzle_g", 4150792614,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.TextureSwizzle'Enum_Val (Result);
   end Get_Swizzle_G;

   Set_Swizzle_B_Bind : Runtime.Method_Cache;

   procedure Set_Swizzle_B
     (Self     : Godot.RDTextureView.RDTextureView;
      P_Member : Godot.RenderingDevice.TextureSwizzle) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.TextureSwizzle'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Swizzle_B_Bind, "RDTextureView", "set_swizzle_b", 3833362581,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Swizzle_B;

   Get_Swizzle_B_Bind : Runtime.Method_Cache;

   function Get_Swizzle_B (Self : Godot.RDTextureView.RDTextureView) return Godot.RenderingDevice.TextureSwizzle is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Swizzle_B_Bind, "RDTextureView", "get_swizzle_b", 4150792614,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.TextureSwizzle'Enum_Val (Result);
   end Get_Swizzle_B;

   Set_Swizzle_A_Bind : Runtime.Method_Cache;

   procedure Set_Swizzle_A
     (Self     : Godot.RDTextureView.RDTextureView;
      P_Member : Godot.RenderingDevice.TextureSwizzle) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.TextureSwizzle'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Swizzle_A_Bind, "RDTextureView", "set_swizzle_a", 3833362581,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Swizzle_A;

   Get_Swizzle_A_Bind : Runtime.Method_Cache;

   function Get_Swizzle_A (Self : Godot.RDTextureView.RDTextureView) return Godot.RenderingDevice.TextureSwizzle is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Swizzle_A_Bind, "RDTextureView", "get_swizzle_a", 4150792614,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.TextureSwizzle'Enum_Val (Result);
   end Get_Swizzle_A;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDTextureView", Godot.RDTextureView.RDTextureView'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.RDTextureView;
