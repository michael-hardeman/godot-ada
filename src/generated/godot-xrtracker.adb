--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.XRServer;
with Interfaces;
with System;

package body Godot.XRTracker is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.XRTracker.XRTracker do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Get_Tracker_Type_Bind : Runtime.Method_Cache;

   function Get_Tracker_Type (Self : Godot.XRTracker.XRTracker) return Godot.XRServer.TrackerType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tracker_Type_Bind, "XRTracker", "get_tracker_type", 2784508102,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.XRServer.TrackerType'Enum_Val (Result);
   end Get_Tracker_Type;

   Set_Tracker_Type_Bind : Runtime.Method_Cache;

   procedure Set_Tracker_Type (Self : Godot.XRTracker.XRTracker; Type_Value : Godot.XRServer.TrackerType) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.XRServer.TrackerType'Enum_Rep (Type_Value);
   begin
      Runtime.Call (Set_Tracker_Type_Bind, "XRTracker", "set_tracker_type", 3055763575,
         Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address], System.Null_Address);
   end Set_Tracker_Type;

   Get_Tracker_Name_Bind : Runtime.Method_Cache;

   function Get_Tracker_Name (Self : Godot.XRTracker.XRTracker) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Tracker_Name_Bind, "XRTracker", "get_tracker_name", 2002593661,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Tracker_Name;

   Set_Tracker_Name_Bind : Runtime.Method_Cache;

   procedure Set_Tracker_Name (Self : Godot.XRTracker.XRTracker; Name : Godot.StringName) is
   begin
      Runtime.Call (Set_Tracker_Name_Bind, "XRTracker", "set_tracker_name", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Set_Tracker_Name;

   Get_Tracker_Desc_Bind : Runtime.Method_Cache;

   function Get_Tracker_Desc (Self : Godot.XRTracker.XRTracker) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Tracker_Desc_Bind, "XRTracker", "get_tracker_desc", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Tracker_Desc;

   Set_Tracker_Desc_Bind : Runtime.Method_Cache;

   procedure Set_Tracker_Desc (Self : Godot.XRTracker.XRTracker; Description : Godot.GString) is
   begin
      Runtime.Call (Set_Tracker_Desc_Bind, "XRTracker", "set_tracker_desc", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Description.Value.Native'Address], System.Null_Address);
   end Set_Tracker_Desc;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("XRTracker", Godot.XRTracker.XRTracker'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.XRTracker;
