--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.PhysicsServer3DRenderingServerHandler is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Set_Vertex (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Vertex_Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Vertex_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Integer (Vertex_Id_Value), Vertex_Value);
   end Set_Vertex;

   procedure Set_Normal (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Vertex_Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Normal_Value : Godot.Vector3 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Integer (Vertex_Id_Value), Normal_Value);
   end Set_Normal;

   procedure Set_Aabb (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Aabb_Value_Value : Godot.AABB with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Aabb_Value_Value);
   end Set_Aabb;

end Godot.Virtuals.PhysicsServer3DRenderingServerHandler;
