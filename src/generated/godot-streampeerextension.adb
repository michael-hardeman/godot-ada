--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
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
      return StreamPeerExtension'Class (Runtime.Construct_Object ("StreamPeerExtension", StreamPeerExtension'Tag));
   end Create;

   package body Extension is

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
         Shared.Start_Class;
         if Get_Data /= null then
            Shared.Add_Virtual ("_get_data", Get_Data_Thunk'Unrestricted_Access);
         end if;
         if Get_Partial_Data /= null then
            Shared.Add_Virtual ("_get_partial_data", Get_Partial_Data_Thunk'Unrestricted_Access);
         end if;
         if Put_Data /= null then
            Shared.Add_Virtual ("_put_data", Put_Data_Thunk'Unrestricted_Access);
         end if;
         if Put_Partial_Data /= null then
            Shared.Add_Virtual ("_put_partial_data", Put_Partial_Data_Thunk'Unrestricted_Access);
         end if;
         if Get_Available_Bytes /= null then
            Shared.Add_Virtual ("_get_available_bytes", Get_Available_Bytes_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("StreamPeerExtension", Godot.StreamPeerExtension.StreamPeerExtension'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.StreamPeerExtension;
