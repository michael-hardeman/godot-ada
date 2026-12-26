--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.ResourceFormatSaver is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Save (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Resource_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Flags_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.Resource.Resource'Class (Runtime.Wrap (Resource_Value_Value, Godot.Resource.Resource'Tag,
           Counted => True, Owned => False)), Godot.GString_At (Registry.Argument (Arguments, 2)),
           Interfaces.Unsigned_32 (Flags_Value));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Save;

   procedure Set_Uid (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Uid_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self, Godot.GString_At (Registry.Argument (Arguments,
           1)), Long_Long_Integer (Uid_Value));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Set_Uid;

   procedure Recognize (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Resource_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self,
           Godot.Resource.Resource'Class (Runtime.Wrap (Resource_Value_Value, Godot.Resource.Resource'Tag,
           Counted => True, Owned => False)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Recognize;

   procedure Get_Recognized_Extensions (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Resource_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.Resource.Resource'Class (Runtime.Wrap (Resource_Value_Value,
        Godot.Resource.Resource'Tag, Counted => True, Owned => False))));
   end Get_Recognized_Extensions;

   procedure Recognize_Path (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Resource_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self,
           Godot.Resource.Resource'Class (Runtime.Wrap (Resource_Value_Value, Godot.Resource.Resource'Tag,
           Counted => True, Owned => False)), Godot.GString_At (Registry.Argument (Arguments, 2)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Recognize_Path;

end Godot.Virtuals.ResourceFormatSaver;
