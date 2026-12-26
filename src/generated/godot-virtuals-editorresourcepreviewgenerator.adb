--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.EditorResourcePreviewGenerator is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Handles (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Handles;

   procedure Generate (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Resource_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.Texture2D.Texture2D'Class := Callback (Self,
           Godot.Resource.Resource'Class (Runtime.Wrap (Resource_Value_Value, Godot.Resource.Resource'Tag,
           Counted => True, Owned => False)), Size_Value, Godot.Dictionary_At (Registry.Argument (Arguments, 3)));
      begin
         Stored := Godot.Handle (Value);
         if Stored /= System.Null_Address then
            Runtime.Reference (Stored);  --  The engine takes this reference.
         end if;
      end;
   end Generate;

   procedure Generate_From_Path (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.Texture2D.Texture2D'Class := Callback (Self,
           Godot.GString_At (Registry.Argument (Arguments, 1)), Size_Value,
           Godot.Dictionary_At (Registry.Argument (Arguments, 3)));
      begin
         Stored := Godot.Handle (Value);
         if Stored /= System.Null_Address then
            Runtime.Reference (Stored);  --  The engine takes this reference.
         end if;
      end;
   end Generate_From_Path;

   procedure Generate_Small_Preview_Automatically (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Generate_Small_Preview_Automatically;

   procedure Can_Generate_Small_Preview (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Can_Generate_Small_Preview;

end Godot.Virtuals.EditorResourcePreviewGenerator;
