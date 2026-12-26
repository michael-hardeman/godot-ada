--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.NavigationPathQueryResult2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return NavigationPathQueryResult2D'Class is
   begin
      return NavigationPathQueryResult2D'Class (Runtime.Construct_Object ("NavigationPathQueryResult2D",
        NavigationPathQueryResult2D'Tag, Counted => True));
   end Create;

   Set_Path_Bind : Runtime.Method_Cache;

   procedure Set_Path
     (Self : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D;
      Path : Godot.PackedVector2Array) is
   begin
      Runtime.Call (Set_Path_Bind, "NavigationPathQueryResult2D", "set_path", 1509147220, Godot.Handle (Self),
         [Path.Value.Native'Address], System.Null_Address);
   end Set_Path;

   Get_Path_Bind : Runtime.Method_Cache;

   function Get_Path
     (Self : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D) return Godot.PackedVector2Array is
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Get_Path_Bind, "NavigationPathQueryResult2D", "get_path", 2961356807, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Path;

   Set_Path_Types_Bind : Runtime.Method_Cache;

   procedure Set_Path_Types
     (Self       : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D;
      Path_Types : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Path_Types_Bind, "NavigationPathQueryResult2D", "set_path_types", 3614634198,
         Godot.Handle (Self), [Path_Types.Value.Native'Address], System.Null_Address);
   end Set_Path_Types;

   Get_Path_Types_Bind : Runtime.Method_Cache;

   function Get_Path_Types
     (Self : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Path_Types_Bind, "NavigationPathQueryResult2D", "get_path_types", 1930428628,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Path_Types;

   Set_Path_Rids_Bind : Runtime.Method_Cache;

   procedure Set_Path_Rids
     (Self      : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D;
      Path_Rids : Godot.GArray) is
   begin
      Runtime.Call (Set_Path_Rids_Bind, "NavigationPathQueryResult2D", "set_path_rids", 381264803,
         Godot.Handle (Self), [Path_Rids.Value.Native'Address], System.Null_Address);
   end Set_Path_Rids;

   Get_Path_Rids_Bind : Runtime.Method_Cache;

   function Get_Path_Rids (Self : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Path_Rids_Bind, "NavigationPathQueryResult2D", "get_path_rids", 3995934104,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Path_Rids;

   Set_Path_Owner_Ids_Bind : Runtime.Method_Cache;

   procedure Set_Path_Owner_Ids
     (Self           : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D;
      Path_Owner_Ids : Godot.PackedInt64Array) is
   begin
      Runtime.Call (Set_Path_Owner_Ids_Bind, "NavigationPathQueryResult2D", "set_path_owner_ids", 3709968205,
         Godot.Handle (Self), [Path_Owner_Ids.Value.Native'Address], System.Null_Address);
   end Set_Path_Owner_Ids;

   Get_Path_Owner_Ids_Bind : Runtime.Method_Cache;

   function Get_Path_Owner_Ids
     (Self : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D) return Godot.PackedInt64Array is
      Result : aliased Godot.PackedInt64Array;
   begin
      Runtime.Call (Get_Path_Owner_Ids_Bind, "NavigationPathQueryResult2D", "get_path_owner_ids", 235988956,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Path_Owner_Ids;

   Set_Path_Length_Bind : Runtime.Method_Cache;

   procedure Set_Path_Length (Self : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D; Length : Float) is
      Length_Argument : aliased constant Long_Float := Long_Float (Length);
   begin
      Runtime.Call (Set_Path_Length_Bind, "NavigationPathQueryResult2D", "set_path_length", 373806689,
         Godot.Handle (Self), [Length_Argument'Address], System.Null_Address);
   end Set_Path_Length;

   Get_Path_Length_Bind : Runtime.Method_Cache;

   function Get_Path_Length (Self : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Path_Length_Bind, "NavigationPathQueryResult2D", "get_path_length", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Path_Length;

   Reset_Bind : Runtime.Method_Cache;

   procedure Reset (Self : Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D) is
   begin
      Runtime.Call (Reset_Bind, "NavigationPathQueryResult2D", "reset", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reset;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "NavigationPathQueryResult2D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("NavigationPathQueryResult2D",
        Godot.NavigationPathQueryResult2D.NavigationPathQueryResult2D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.NavigationPathQueryResult2D;
