--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.EditorInspectorPlugin is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Can_Handle (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Object_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Godot.Object.Object'Class (Runtime.Wrap (Object_Value_Value,
           Godot.Object.Object'Tag, Counted => False, Owned => False)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Can_Handle;

   procedure Parse_Begin (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Object_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.Object.Object'Class (Runtime.Wrap (Object_Value_Value, Godot.Object.Object'Tag,
        Counted => False, Owned => False)));
   end Parse_Begin;

   procedure Parse_Category (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Object_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.Object.Object'Class (Runtime.Wrap (Object_Value_Value, Godot.Object.Object'Tag,
        Counted => False, Owned => False)), Godot.GString_At (Registry.Argument (Arguments, 2)));
   end Parse_Category;

   procedure Parse_Group (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Object_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.Object.Object'Class (Runtime.Wrap (Object_Value_Value, Godot.Object.Object'Tag,
        Counted => False, Owned => False)), Godot.GString_At (Registry.Argument (Arguments, 2)));
   end Parse_Group;

   procedure Parse_Property (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Object_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Type_Value_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Hint_Type_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 4);
      Usage_Flags_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 6);
      Wide_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 7);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Godot.Object.Object'Class (Runtime.Wrap (Object_Value_Value,
           Godot.Object.Object'Tag, Counted => False, Owned => False)), Godot.Variant_Type'Enum_Val (Type_Value_Value),
           Godot.GString_At (Registry.Argument (Arguments, 3)),
           Godot.Global_Scope.PropertyHint'Enum_Val (Hint_Type_Value), Godot.GString_At (Registry.Argument (Arguments,
           5)), Godot.Global_Scope.PropertyUsageFlags (Runtime.To_Unsigned_64 (Usage_Flags_Value)), Wide_Value /= 0);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Parse_Property;

   procedure Parse_End (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Object_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.Object.Object'Class (Runtime.Wrap (Object_Value_Value, Godot.Object.Object'Tag,
        Counted => False, Owned => False)));
   end Parse_End;

end Godot.Virtuals.EditorInspectorPlugin;
