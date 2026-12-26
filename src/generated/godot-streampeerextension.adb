--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.StreamPeerExtension;

package body Godot.StreamPeerExtension is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.StreamPeerExtension.StreamPeerExtension do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return StreamPeerExtension'Class is
   begin
      return StreamPeerExtension'Class (Runtime.Construct_Object ("StreamPeerExtension", StreamPeerExtension'Tag,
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
      Get_Data_Callback :
        access function
          (Self       : in out Extended;
           R_Buffer   : System.Address;
           R_Bytes    : Integer;
           R_Received : System.Address)
          return Godot.Global_Scope.Error := Get_Data;
      procedure Get_Data_Thunk
        is new Godot.Virtuals.StreamPeerExtension.Get_Data
          (Extended, Get_Data_Callback);
      Get_Partial_Data_Callback :
        access function
          (Self       : in out Extended;
           R_Buffer   : System.Address;
           R_Bytes    : Integer;
           R_Received : System.Address)
          return Godot.Global_Scope.Error := Get_Partial_Data;
      procedure Get_Partial_Data_Thunk
        is new Godot.Virtuals.StreamPeerExtension.Get_Partial_Data
          (Extended, Get_Partial_Data_Callback);
      Put_Data_Callback :
        access function
          (Self   : in out Extended;
           Data   : System.Address;
           Bytes  : Integer;
           R_Sent : System.Address)
          return Godot.Global_Scope.Error := Put_Data;
      procedure Put_Data_Thunk
        is new Godot.Virtuals.StreamPeerExtension.Put_Data
          (Extended, Put_Data_Callback);
      Put_Partial_Data_Callback :
        access function
          (Self   : in out Extended;
           Data   : System.Address;
           Bytes  : Integer;
           R_Sent : System.Address)
          return Godot.Global_Scope.Error := Put_Partial_Data;
      procedure Put_Partial_Data_Thunk
        is new Godot.Virtuals.StreamPeerExtension.Put_Partial_Data
          (Extended, Put_Partial_Data_Callback);
      Get_Available_Bytes_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Available_Bytes;
      procedure Get_Available_Bytes_Thunk
        is new Godot.Virtuals.StreamPeerExtension.Get_Available_Bytes
          (Extended, Get_Available_Bytes_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "StreamPeerExtension", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Data /= null then
            Registry.Add_Virtual (Class, "_get_data", Get_Data_Thunk'Unrestricted_Access);
         end if;
         if Get_Partial_Data /= null then
            Registry.Add_Virtual (Class, "_get_partial_data", Get_Partial_Data_Thunk'Unrestricted_Access);
         end if;
         if Put_Data /= null then
            Registry.Add_Virtual (Class, "_put_data", Put_Data_Thunk'Unrestricted_Access);
         end if;
         if Put_Partial_Data /= null then
            Registry.Add_Virtual (Class, "_put_partial_data", Put_Partial_Data_Thunk'Unrestricted_Access);
         end if;
         if Get_Available_Bytes /= null then
            Registry.Add_Virtual (Class, "_get_available_bytes", Get_Available_Bytes_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("StreamPeerExtension", Godot.StreamPeerExtension.StreamPeerExtension'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.StreamPeerExtension;
