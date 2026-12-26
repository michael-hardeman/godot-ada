--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRSpatialComponentMarkerList;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.OpenXRMarkerTracker is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRMarkerTracker'Class is
   begin
      return OpenXRMarkerTracker'Class (Runtime.Construct_Object ("OpenXRMarkerTracker", OpenXRMarkerTracker'Tag,
        Counted => True));
   end Create;

   Set_Bounds_Size_Bind : Runtime.Method_Cache;

   procedure Set_Bounds_Size (Self : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker; Bounds_Size : Godot.Vector2) is
      Bounds_Size_Argument : aliased constant Godot.Vector2 := Bounds_Size;
   begin
      Runtime.Call (Set_Bounds_Size_Bind, "OpenXRMarkerTracker", "set_bounds_size", 743155724, Godot.Handle (Self),
         [Bounds_Size_Argument'Address], System.Null_Address);
   end Set_Bounds_Size;

   Get_Bounds_Size_Bind : Runtime.Method_Cache;

   function Get_Bounds_Size (Self : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Bounds_Size_Bind, "OpenXRMarkerTracker", "get_bounds_size", 3341600327, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Bounds_Size;

   Set_Marker_Type_Bind : Runtime.Method_Cache;

   procedure Set_Marker_Type
     (Self        : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker;
      Marker_Type : Godot.OpenXRSpatialComponentMarkerList.MarkerType) is
      Marker_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.OpenXRSpatialComponentMarkerList.MarkerType'Enum_Rep (Marker_Type);
   begin
      Runtime.Call (Set_Marker_Type_Bind, "OpenXRMarkerTracker", "set_marker_type", 2156241362, Godot.Handle (Self),
         [Marker_Type_Argument'Address], System.Null_Address);
   end Set_Marker_Type;

   Get_Marker_Type_Bind : Runtime.Method_Cache;

   function Get_Marker_Type
     (Self : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker) return Godot.OpenXRSpatialComponentMarkerList.MarkerType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Marker_Type_Bind, "OpenXRMarkerTracker", "get_marker_type", 612702862, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRSpatialComponentMarkerList.MarkerType'Enum_Val (Result);
   end Get_Marker_Type;

   Set_Marker_Id_Bind : Runtime.Method_Cache;

   procedure Set_Marker_Id (Self : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker; Marker_Id : Interfaces.Unsigned_32) is
      Marker_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Marker_Id);
   begin
      Runtime.Call (Set_Marker_Id_Bind, "OpenXRMarkerTracker", "set_marker_id", 1286410249, Godot.Handle (Self),
         [Marker_Id_Argument'Address], System.Null_Address);
   end Set_Marker_Id;

   Get_Marker_Id_Bind : Runtime.Method_Cache;

   function Get_Marker_Id (Self : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Marker_Id_Bind, "OpenXRMarkerTracker", "get_marker_id", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Marker_Id;

   Set_Marker_Data_Bind : Runtime.Method_Cache;

   procedure Set_Marker_Data (Self : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker; Marker_Data : Godot.Variant) is
   begin
      Runtime.Call (Set_Marker_Data_Bind, "OpenXRMarkerTracker", "set_marker_data", 1114965689, Godot.Handle (Self),
         [Marker_Data.Value.Native'Address], System.Null_Address);
   end Set_Marker_Data;

   Get_Marker_Data_Bind : Runtime.Method_Cache;

   function Get_Marker_Data (Self : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Marker_Data_Bind, "OpenXRMarkerTracker", "get_marker_data", 1214101251, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Marker_Data;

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
         Class := Registry.New_Class (Name, "OpenXRMarkerTracker", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("OpenXRMarkerTracker", Godot.OpenXRMarkerTracker.OpenXRMarkerTracker'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.OpenXRMarkerTracker;
