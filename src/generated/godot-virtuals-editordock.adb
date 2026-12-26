--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.EditorDock is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Update_Layout_And_Slot (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Layout_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Slot_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Integer (Layout_Value), Integer (Slot_Value));
   end Update_Layout_And_Slot;

   procedure Save_Layout_To_Config (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Config_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.ConfigFile.ConfigFile'Class (Runtime.Wrap (Config_Value, Godot.ConfigFile.ConfigFile'Tag,
        Counted => True, Owned => False)), Godot.GString_At (Registry.Argument (Arguments, 2)));
   end Save_Layout_To_Config;

   procedure Load_Layout_From_Config (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Config_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.ConfigFile.ConfigFile'Class (Runtime.Wrap (Config_Value, Godot.ConfigFile.ConfigFile'Tag,
        Counted => True, Owned => False)), Godot.GString_At (Registry.Argument (Arguments, 2)));
   end Load_Layout_From_Config;

   procedure Update_Layout (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Layout_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Integer (Layout_Value));
   end Update_Layout;

end Godot.Virtuals.EditorDock;
