--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.WebRTCDataChannelExtension;

package body Godot.WebRTCDataChannelExtension is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.WebRTCDataChannelExtension.WebRTCDataChannelExtension do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return WebRTCDataChannelExtension'Class is
   begin
      return WebRTCDataChannelExtension'Class (Runtime.Construct_Object ("WebRTCDataChannelExtension",
        WebRTCDataChannelExtension'Tag, Counted => True));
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
        is new Godot.Virtuals.WebRTCDataChannelExtension.Get_Packet
          (Extended, Get_Packet_Callback);
      Put_Packet_Callback :
        access function
          (Self        : in out Extended;
           Buffer      : System.Address;
           Buffer_Size : Integer)
          return Godot.Global_Scope.Error := Put_Packet;
      procedure Put_Packet_Thunk
        is new Godot.Virtuals.WebRTCDataChannelExtension.Put_Packet
          (Extended, Put_Packet_Callback);
      Get_Available_Packet_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Available_Packet_Count;
      procedure Get_Available_Packet_Count_Thunk
        is new Godot.Virtuals.WebRTCDataChannelExtension.Get_Available_Packet_Count
          (Extended, Get_Available_Packet_Count_Callback);
      Get_Max_Packet_Size_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Max_Packet_Size;
      procedure Get_Max_Packet_Size_Thunk
        is new Godot.Virtuals.WebRTCDataChannelExtension.Get_Max_Packet_Size
          (Extended, Get_Max_Packet_Size_Callback);
      Poll_Callback :
        access function
          (Self : in out Extended)
          return Godot.Global_Scope.Error := Poll;
      procedure Poll_Thunk
        is new Godot.Virtuals.WebRTCDataChannelExtension.Poll
          (Extended, Poll_Callback);
      Close_Callback :
        access procedure
          (Self : in out Extended) := Close;
      procedure Close_Thunk
        is new Godot.Virtuals.WebRTCDataChannelExtension.Close
          (Extended, Close_Callback);
      Set_Write_Mode_Callback :
        access procedure
          (Self       : in out Extended;
           Write_Mode : Godot.WebRTCDataChannel.WriteMode) := Set_Write_Mode;
      procedure Set_Write_Mode_Thunk
        is new Godot.Virtuals.WebRTCDataChannelExtension.Set_Write_Mode
          (Extended, Set_Write_Mode_Callback);
      Get_Write_Mode_Callback :
        access function
          (Self : in out Extended)
          return Godot.WebRTCDataChannel.WriteMode := Get_Write_Mode;
      procedure Get_Write_Mode_Thunk
        is new Godot.Virtuals.WebRTCDataChannelExtension.Get_Write_Mode
          (Extended, Get_Write_Mode_Callback);
      Was_String_Packet_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Was_String_Packet;
      procedure Was_String_Packet_Thunk
        is new Godot.Virtuals.WebRTCDataChannelExtension.Was_String_Packet
          (Extended, Was_String_Packet_Callback);
      Get_Ready_State_Callback :
        access function
          (Self : in out Extended)
          return Godot.WebRTCDataChannel.ChannelState := Get_Ready_State;
      procedure Get_Ready_State_Thunk
        is new Godot.Virtuals.WebRTCDataChannelExtension.Get_Ready_State
          (Extended, Get_Ready_State_Callback);
      Get_Label_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Label;
      procedure Get_Label_Thunk
        is new Godot.Virtuals.WebRTCDataChannelExtension.Get_Label
          (Extended, Get_Label_Callback);
      Is_Ordered_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Ordered;
      procedure Is_Ordered_Thunk
        is new Godot.Virtuals.WebRTCDataChannelExtension.Is_Ordered
          (Extended, Is_Ordered_Callback);
      Get_Id_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Id;
      procedure Get_Id_Thunk
        is new Godot.Virtuals.WebRTCDataChannelExtension.Get_Id
          (Extended, Get_Id_Callback);
      Get_Max_Packet_Life_Time_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Max_Packet_Life_Time;
      procedure Get_Max_Packet_Life_Time_Thunk
        is new Godot.Virtuals.WebRTCDataChannelExtension.Get_Max_Packet_Life_Time
          (Extended, Get_Max_Packet_Life_Time_Callback);
      Get_Max_Retransmits_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Max_Retransmits;
      procedure Get_Max_Retransmits_Thunk
        is new Godot.Virtuals.WebRTCDataChannelExtension.Get_Max_Retransmits
          (Extended, Get_Max_Retransmits_Callback);
      Get_Protocol_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Protocol;
      procedure Get_Protocol_Thunk
        is new Godot.Virtuals.WebRTCDataChannelExtension.Get_Protocol
          (Extended, Get_Protocol_Callback);
      Is_Negotiated_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Negotiated;
      procedure Is_Negotiated_Thunk
        is new Godot.Virtuals.WebRTCDataChannelExtension.Is_Negotiated
          (Extended, Is_Negotiated_Callback);
      Get_Buffered_Amount_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Buffered_Amount;
      procedure Get_Buffered_Amount_Thunk
        is new Godot.Virtuals.WebRTCDataChannelExtension.Get_Buffered_Amount
          (Extended, Get_Buffered_Amount_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "WebRTCDataChannelExtension", New_Instance'Unrestricted_Access,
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
         if Poll /= null then
            Registry.Add_Virtual (Class, "_poll", Poll_Thunk'Unrestricted_Access);
         end if;
         if Close /= null then
            Registry.Add_Virtual (Class, "_close", Close_Thunk'Unrestricted_Access);
         end if;
         if Set_Write_Mode /= null then
            Registry.Add_Virtual (Class, "_set_write_mode", Set_Write_Mode_Thunk'Unrestricted_Access);
         end if;
         if Get_Write_Mode /= null then
            Registry.Add_Virtual (Class, "_get_write_mode", Get_Write_Mode_Thunk'Unrestricted_Access);
         end if;
         if Was_String_Packet /= null then
            Registry.Add_Virtual (Class, "_was_string_packet", Was_String_Packet_Thunk'Unrestricted_Access);
         end if;
         if Get_Ready_State /= null then
            Registry.Add_Virtual (Class, "_get_ready_state", Get_Ready_State_Thunk'Unrestricted_Access);
         end if;
         if Get_Label /= null then
            Registry.Add_Virtual (Class, "_get_label", Get_Label_Thunk'Unrestricted_Access);
         end if;
         if Is_Ordered /= null then
            Registry.Add_Virtual (Class, "_is_ordered", Is_Ordered_Thunk'Unrestricted_Access);
         end if;
         if Get_Id /= null then
            Registry.Add_Virtual (Class, "_get_id", Get_Id_Thunk'Unrestricted_Access);
         end if;
         if Get_Max_Packet_Life_Time /= null then
            Registry.Add_Virtual (Class, "_get_max_packet_life_time",
              Get_Max_Packet_Life_Time_Thunk'Unrestricted_Access);
         end if;
         if Get_Max_Retransmits /= null then
            Registry.Add_Virtual (Class, "_get_max_retransmits", Get_Max_Retransmits_Thunk'Unrestricted_Access);
         end if;
         if Get_Protocol /= null then
            Registry.Add_Virtual (Class, "_get_protocol", Get_Protocol_Thunk'Unrestricted_Access);
         end if;
         if Is_Negotiated /= null then
            Registry.Add_Virtual (Class, "_is_negotiated", Is_Negotiated_Thunk'Unrestricted_Access);
         end if;
         if Get_Buffered_Amount /= null then
            Registry.Add_Virtual (Class, "_get_buffered_amount", Get_Buffered_Amount_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("WebRTCDataChannelExtension",
        Godot.WebRTCDataChannelExtension.WebRTCDataChannelExtension'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.WebRTCDataChannelExtension;
