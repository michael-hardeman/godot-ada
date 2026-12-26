--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.PacketPeerExtension is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Get_Packet (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      R_Buffer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      R_Buffer_Size_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self, R_Buffer_Value, R_Buffer_Size_Value);
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Get_Packet;

   procedure Put_Packet (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Buffer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Buffer_Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self, Buffer_Value, Integer (Buffer_Size_Value));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Put_Packet;

   procedure Get_Available_Packet_Count (Instance, Arguments, Result : System.Address) is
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
   end Get_Available_Packet_Count;

   procedure Get_Max_Packet_Size (Instance, Arguments, Result : System.Address) is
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
   end Get_Max_Packet_Size;

end Godot.Virtuals.PacketPeerExtension;
