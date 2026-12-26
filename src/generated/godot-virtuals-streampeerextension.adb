--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.StreamPeerExtension is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Get_Data (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      R_Buffer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      R_Bytes_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      R_Received_Value : System.Address with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self, R_Buffer_Value, Integer (R_Bytes_Value),
           R_Received_Value);
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Get_Data;

   procedure Get_Partial_Data (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      R_Buffer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      R_Bytes_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      R_Received_Value : System.Address with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self, R_Buffer_Value, Integer (R_Bytes_Value),
           R_Received_Value);
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Get_Partial_Data;

   procedure Put_Data (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Data_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Bytes_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      R_Sent_Value : System.Address with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self, Data_Value, Integer (Bytes_Value), R_Sent_Value);
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Put_Data;

   procedure Put_Partial_Data (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Data_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Bytes_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      R_Sent_Value : System.Address with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self, Data_Value, Integer (Bytes_Value), R_Sent_Value);
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Put_Partial_Data;

   procedure Get_Available_Bytes (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Get_Available_Bytes;

end Godot.Virtuals.StreamPeerExtension;
