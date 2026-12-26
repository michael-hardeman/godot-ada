--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.PacketPeerExtension;

package body Godot.PacketPeerExtension is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PacketPeerExtension.PacketPeerExtension do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PacketPeerExtension'Class is
   begin
      return PacketPeerExtension'Class (Runtime.Construct_Object ("PacketPeerExtension", PacketPeerExtension'Tag,
        Counted => True));
   end Create;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Packet_Callback :
        access function
          (Self          : in out Extended;
           R_Buffer      : System.Address;
           R_Buffer_Size : System.Address)
          return Godot.Global_Scope.Error := Get_Packet;
      procedure Get_Packet_Thunk
        is new Godot.Virtuals.PacketPeerExtension.Get_Packet
          (Extended, Get_Packet_Callback);
      Put_Packet_Callback :
        access function
          (Self        : in out Extended;
           Buffer      : System.Address;
           Buffer_Size : Integer)
          return Godot.Global_Scope.Error := Put_Packet;
      procedure Put_Packet_Thunk
        is new Godot.Virtuals.PacketPeerExtension.Put_Packet
          (Extended, Put_Packet_Callback);
      Get_Available_Packet_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Available_Packet_Count;
      procedure Get_Available_Packet_Count_Thunk
        is new Godot.Virtuals.PacketPeerExtension.Get_Available_Packet_Count
          (Extended, Get_Available_Packet_Count_Callback);
      Get_Max_Packet_Size_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Max_Packet_Size;
      procedure Get_Max_Packet_Size_Thunk
        is new Godot.Virtuals.PacketPeerExtension.Get_Max_Packet_Size
          (Extended, Get_Max_Packet_Size_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "PacketPeerExtension", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Packet /= null then
            Registry.Add_Virtual (Class, "_get_packet", Get_Packet_Thunk'Unrestricted_Access);
         end if;
         if Put_Packet /= null then
            Registry.Add_Virtual (Class, "_put_packet", Put_Packet_Thunk'Unrestricted_Access);
         end if;
         if Get_Available_Packet_Count /= null then
            Registry.Add_Virtual (Class, "_get_available_packet_count",
              Get_Available_Packet_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Max_Packet_Size /= null then
            Registry.Add_Virtual (Class, "_get_max_packet_size", Get_Max_Packet_Size_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PacketPeerExtension", Godot.PacketPeerExtension.PacketPeerExtension'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.PacketPeerExtension;
