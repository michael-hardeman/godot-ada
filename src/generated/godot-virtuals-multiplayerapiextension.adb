--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.MultiplayerAPIExtension is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Poll (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self);
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Poll;

   procedure Set_Multiplayer_Peer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Multiplayer_Peer_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.MultiplayerPeer.MultiplayerPeer'Class (Runtime.Wrap (Multiplayer_Peer_Value,
        Godot.MultiplayerPeer.MultiplayerPeer'Tag, Counted => True, Owned => False)));
   end Set_Multiplayer_Peer;

   procedure Get_Multiplayer_Peer (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.MultiplayerPeer.MultiplayerPeer'Class := Callback (Self);
      begin
         Stored := Godot.Handle (Value);
         if Stored /= System.Null_Address then
            Runtime.Reference (Stored);  --  The engine takes this reference.
         end if;
      end;
   end Get_Multiplayer_Peer;

   procedure Get_Unique_Id (Instance, Arguments, Result : System.Address) is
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
   end Get_Unique_Id;

   procedure Get_Peer_Ids (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Peer_Ids;

   procedure Rpc (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Peer_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Object_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self, Integer (Peer_Value),
           Godot.Object.Object'Class (Runtime.Wrap (Object_Value_Value, Godot.Object.Object'Tag, Counted => False,
           Owned => False)), Godot.StringName_At (Registry.Argument (Arguments, 3)),
           Godot.GArray_At (Registry.Argument (Arguments, 4)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Rpc;

   procedure Get_Remote_Sender_Id (Instance, Arguments, Result : System.Address) is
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
   end Get_Remote_Sender_Id;

   procedure Object_Configuration_Add (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Object_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.Object.Object'Class (Runtime.Wrap (Object_Value_Value, Godot.Object.Object'Tag, Counted => False,
           Owned => False)), Godot.Variant_At (Registry.Argument (Arguments, 2)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Object_Configuration_Add;

   procedure Object_Configuration_Remove (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Object_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.Object.Object'Class (Runtime.Wrap (Object_Value_Value, Godot.Object.Object'Tag, Counted => False,
           Owned => False)), Godot.Variant_At (Registry.Argument (Arguments, 2)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Object_Configuration_Remove;

end Godot.Virtuals.MultiplayerAPIExtension;
