--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.RenderSceneDataExtension is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Get_Cam_Transform (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Transform3D with Import, Address => Result;
         Value  : constant Godot.Transform3D := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Cam_Transform;

   procedure Get_Cam_Projection (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Projection with Import, Address => Result;
         Value  : constant Godot.Projection := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Cam_Projection;

   procedure Get_View_Count (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Interfaces.Unsigned_32 := Callback (Self);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Get_View_Count;

   procedure Get_View_Eye_Offset (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      View_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector3 with Import, Address => Result;
         Value  : constant Godot.Vector3 := Callback (Self, Interfaces.Unsigned_32 (View_Value));
      begin
         Stored := Value;
      end;
   end Get_View_Eye_Offset;

   procedure Get_View_Projection (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      View_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Projection with Import, Address => Result;
         Value  : constant Godot.Projection := Callback (Self, Interfaces.Unsigned_32 (View_Value));
      begin
         Stored := Value;
      end;
   end Get_View_Projection;

   procedure Get_Uniform_Buffer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self);
      begin
         Stored := Value;
      end;
   end Get_Uniform_Buffer;

end Godot.Virtuals.RenderSceneDataExtension;
