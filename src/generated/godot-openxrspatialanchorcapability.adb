--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRAnchorTracker;
with Godot.OpenXRFutureResult;
with Godot.OpenXRInteractionProfileMetadata;
with Godot.OpenXRStructureBase;
with Godot.Runtime;
with Godot.Virtuals;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.OpenXRExtensionWrapper;

package body Godot.OpenXRSpatialAnchorCapability is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRSpatialAnchorCapability'Class is
   begin
      return OpenXRSpatialAnchorCapability'Class (Runtime.Construct_Object ("OpenXRSpatialAnchorCapability",
        OpenXRSpatialAnchorCapability'Tag));
   end Create;

   Is_Spatial_Anchor_Supported_Bind : Runtime.Method_Cache;

   function Is_Spatial_Anchor_Supported
     (Self : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Spatial_Anchor_Supported_Bind, "OpenXRSpatialAnchorCapability", "is_spatial_anchor_supported",
         2240911060, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Spatial_Anchor_Supported;

   Is_Spatial_Persistence_Supported_Bind : Runtime.Method_Cache;

   function Is_Spatial_Persistence_Supported
     (Self : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Spatial_Persistence_Supported_Bind, "OpenXRSpatialAnchorCapability",
         "is_spatial_persistence_supported", 2240911060, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Is_Spatial_Persistence_Supported;

   Is_Persistence_Scope_Supported_Bind : Runtime.Method_Cache;

   function Is_Persistence_Scope_Supported
     (Self  : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Scope : Godot.OpenXRSpatialAnchorCapability.PersistenceScope) return Boolean is
      Scope_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.OpenXRSpatialAnchorCapability.PersistenceScope'Enum_Rep (Scope);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Persistence_Scope_Supported_Bind, "OpenXRSpatialAnchorCapability",
         "is_persistence_scope_supported", 3651771626, Runtime.Not_Null (Godot.Handle (Self)),
         [Scope_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Persistence_Scope_Supported;

   Create_Default_Persistence_Context_Bind : Runtime.Method_Cache;

   function Create_Default_Persistence_Context
     (Self          : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      User_Callback : Godot.Callable := Godot.Empty) return Godot.OpenXRFutureResult.OpenXRFutureResult'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Default_Persistence_Context_Bind, "OpenXRSpatialAnchorCapability",
         "create_default_persistence_context", 1401033661, Runtime.Not_Null (Godot.Handle (Self)),
         [User_Callback.Value.Native'Address], Result'Address);
      return Godot.OpenXRFutureResult.OpenXRFutureResult'Class (Runtime.Wrap (Result,
         Godot.OpenXRFutureResult.OpenXRFutureResult'Tag, Owned => True));
   end Create_Default_Persistence_Context;

   Create_Persistence_Context_Bind : Runtime.Method_Cache;

   function Create_Persistence_Context
     (Self          : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Scope         : Godot.OpenXRSpatialAnchorCapability.PersistenceScope;
      User_Callback : Godot.Callable := Godot.Empty) return Godot.OpenXRFutureResult.OpenXRFutureResult'Class is
      Scope_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.OpenXRSpatialAnchorCapability.PersistenceScope'Enum_Rep (Scope);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Persistence_Context_Bind, "OpenXRSpatialAnchorCapability", "create_persistence_context",
         856276630, Runtime.Not_Null (Godot.Handle (Self)), [Scope_Argument'Address,
         User_Callback.Value.Native'Address], Result'Address);
      return Godot.OpenXRFutureResult.OpenXRFutureResult'Class (Runtime.Wrap (Result,
         Godot.OpenXRFutureResult.OpenXRFutureResult'Tag, Owned => True));
   end Create_Persistence_Context;

   Get_Persistence_Context_Handle_Bind : Runtime.Method_Cache;

   function Get_Persistence_Context_Handle
     (Self                : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Persistence_Context : Godot.RID) return Interfaces.Unsigned_64 is
      Persistence_Context_Argument : aliased constant Godot.RID := Persistence_Context;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Persistence_Context_Handle_Bind, "OpenXRSpatialAnchorCapability",
         "get_persistence_context_handle", 2198884583, Runtime.Not_Null (Godot.Handle (Self)),
         [Persistence_Context_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Persistence_Context_Handle;

   Free_Persistence_Context_Bind : Runtime.Method_Cache;

   procedure Free_Persistence_Context
     (Self                : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Persistence_Context : Godot.RID) is
      Persistence_Context_Argument : aliased constant Godot.RID := Persistence_Context;
   begin
      Runtime.Call (Free_Persistence_Context_Bind, "OpenXRSpatialAnchorCapability", "free_persistence_context",
         2722037293, Runtime.Not_Null (Godot.Handle (Self)), [Persistence_Context_Argument'Address],
         System.Null_Address);
   end Free_Persistence_Context;

   Create_New_Anchor_Bind : Runtime.Method_Cache;

   function Create_New_Anchor
     (Self            : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Transform       : Godot.Transform3D;
      Spatial_Context : Godot.RID := Godot.Empty;
      Next            : Godot.OpenXRStructureBase.OpenXRStructureBase'Class)
     return Godot.OpenXRAnchorTracker.OpenXRAnchorTracker'Class is
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
      Spatial_Context_Argument : aliased constant Godot.RID := Spatial_Context;
      Next_Argument : aliased constant System.Address := Godot.Handle (Next);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_New_Anchor_Bind, "OpenXRSpatialAnchorCapability", "create_new_anchor", 4088043487,
         Runtime.Not_Null (Godot.Handle (Self)), [Transform_Argument'Address, Spatial_Context_Argument'Address,
         Next_Argument'Address], Result'Address);
      return Godot.OpenXRAnchorTracker.OpenXRAnchorTracker'Class (Runtime.Wrap (Result,
         Godot.OpenXRAnchorTracker.OpenXRAnchorTracker'Tag, Owned => True));
   end Create_New_Anchor;

   function Create_New_Anchor
     (Self            : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Transform       : Godot.Transform3D;
      Spatial_Context : Godot.RID := Godot.Empty) return Godot.OpenXRAnchorTracker.OpenXRAnchorTracker'Class is
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
      Spatial_Context_Argument : aliased constant Godot.RID := Spatial_Context;
      Next_Argument : aliased constant System.Address := System.Null_Address;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_New_Anchor_Bind, "OpenXRSpatialAnchorCapability", "create_new_anchor", 4088043487,
         Runtime.Not_Null (Godot.Handle (Self)), [Transform_Argument'Address, Spatial_Context_Argument'Address,
         Next_Argument'Address], Result'Address);
      return Godot.OpenXRAnchorTracker.OpenXRAnchorTracker'Class (Runtime.Wrap (Result,
         Godot.OpenXRAnchorTracker.OpenXRAnchorTracker'Tag, Owned => True));
   end Create_New_Anchor;

   Remove_Anchor_Bind : Runtime.Method_Cache;

   procedure Remove_Anchor
     (Self           : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Anchor_Tracker : Godot.OpenXRAnchorTracker.OpenXRAnchorTracker'Class) is
      Anchor_Tracker_Argument : aliased constant System.Address := Godot.Handle (Anchor_Tracker);
   begin
      Runtime.Call (Remove_Anchor_Bind, "OpenXRSpatialAnchorCapability", "remove_anchor", 3579451518,
         Runtime.Not_Null (Godot.Handle (Self)), [Anchor_Tracker_Argument'Address], System.Null_Address);
   end Remove_Anchor;

   Persist_Anchor_Bind : Runtime.Method_Cache;

   function Persist_Anchor
     (Self                : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Anchor_Tracker      : Godot.OpenXRAnchorTracker.OpenXRAnchorTracker'Class;
      Persistence_Context : Godot.RID := Godot.Empty;
      User_Callback       : Godot.Callable := Godot.Empty) return Godot.OpenXRFutureResult.OpenXRFutureResult'Class is
      Anchor_Tracker_Argument : aliased constant System.Address := Godot.Handle (Anchor_Tracker);
      Persistence_Context_Argument : aliased constant Godot.RID := Persistence_Context;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Persist_Anchor_Bind, "OpenXRSpatialAnchorCapability", "persist_anchor", 4244202513,
         Runtime.Not_Null (Godot.Handle (Self)), [Anchor_Tracker_Argument'Address,
         Persistence_Context_Argument'Address, User_Callback.Value.Native'Address], Result'Address);
      return Godot.OpenXRFutureResult.OpenXRFutureResult'Class (Runtime.Wrap (Result,
         Godot.OpenXRFutureResult.OpenXRFutureResult'Tag, Owned => True));
   end Persist_Anchor;

   Unpersist_Anchor_Bind : Runtime.Method_Cache;

   function Unpersist_Anchor
     (Self                : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Anchor_Tracker      : Godot.OpenXRAnchorTracker.OpenXRAnchorTracker'Class;
      Persistence_Context : Godot.RID := Godot.Empty;
      User_Callback       : Godot.Callable := Godot.Empty) return Godot.OpenXRFutureResult.OpenXRFutureResult'Class is
      Anchor_Tracker_Argument : aliased constant System.Address := Godot.Handle (Anchor_Tracker);
      Persistence_Context_Argument : aliased constant Godot.RID := Persistence_Context;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Unpersist_Anchor_Bind, "OpenXRSpatialAnchorCapability", "unpersist_anchor", 4244202513,
         Runtime.Not_Null (Godot.Handle (Self)), [Anchor_Tracker_Argument'Address,
         Persistence_Context_Argument'Address, User_Callback.Value.Native'Address], Result'Address);
      return Godot.OpenXRFutureResult.OpenXRFutureResult'Class (Runtime.Wrap (Result,
         Godot.OpenXRFutureResult.OpenXRFutureResult'Tag, Owned => True));
   end Unpersist_Anchor;

   Start_Entity_Discovery_Bind : Runtime.Method_Cache;

   function Start_Entity_Discovery
     (Self                 : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Spatial_Context      : Godot.RID;
      Component_Data       : Godot.GArray;
      Next_Snapshot_Create : Godot.OpenXRStructureBase.OpenXRStructureBase'Class;
      Next_Snapshot_Query  : Godot.OpenXRStructureBase.OpenXRStructureBase'Class;
      User_Callback        : Godot.Callable := Godot.Empty) return Godot.OpenXRFutureResult.OpenXRFutureResult'Class is
      Spatial_Context_Argument : aliased constant Godot.RID := Spatial_Context;
      Next_Snapshot_Create_Argument : aliased constant System.Address := Godot.Handle (Next_Snapshot_Create);
      Next_Snapshot_Query_Argument : aliased constant System.Address := Godot.Handle (Next_Snapshot_Query);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Start_Entity_Discovery_Bind, "OpenXRSpatialAnchorCapability", "start_entity_discovery",
         3452714169, Runtime.Not_Null (Godot.Handle (Self)), [Spatial_Context_Argument'Address,
         Component_Data.Value.Native'Address, Next_Snapshot_Create_Argument'Address,
         Next_Snapshot_Query_Argument'Address, User_Callback.Value.Native'Address], Result'Address);
      return Godot.OpenXRFutureResult.OpenXRFutureResult'Class (Runtime.Wrap (Result,
         Godot.OpenXRFutureResult.OpenXRFutureResult'Tag, Owned => True));
   end Start_Entity_Discovery;

   function Start_Entity_Discovery
     (Self            : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Spatial_Context : Godot.RID;
      Component_Data  : Godot.GArray;
      User_Callback   : Godot.Callable := Godot.Empty) return Godot.OpenXRFutureResult.OpenXRFutureResult'Class is
      Spatial_Context_Argument : aliased constant Godot.RID := Spatial_Context;
      Next_Snapshot_Create_Argument : aliased constant System.Address := System.Null_Address;
      Next_Snapshot_Query_Argument : aliased constant System.Address := System.Null_Address;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Start_Entity_Discovery_Bind, "OpenXRSpatialAnchorCapability", "start_entity_discovery",
         3452714169, Runtime.Not_Null (Godot.Handle (Self)), [Spatial_Context_Argument'Address,
         Component_Data.Value.Native'Address, Next_Snapshot_Create_Argument'Address,
         Next_Snapshot_Query_Argument'Address, User_Callback.Value.Native'Address], Result'Address);
      return Godot.OpenXRFutureResult.OpenXRFutureResult'Class (Runtime.Wrap (Result,
         Godot.OpenXRFutureResult.OpenXRFutureResult'Tag, Owned => True));
   end Start_Entity_Discovery;

   Do_Entity_Update_Bind : Runtime.Method_Cache;

   procedure Do_Entity_Update
     (Self                 : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Spatial_Context      : Godot.RID;
      Component_Data       : Godot.GArray;
      Next_Snapshot_Create : Godot.OpenXRStructureBase.OpenXRStructureBase'Class;
      Next_Snapshot_Query  : Godot.OpenXRStructureBase.OpenXRStructureBase'Class) is
      Spatial_Context_Argument : aliased constant Godot.RID := Spatial_Context;
      Next_Snapshot_Create_Argument : aliased constant System.Address := Godot.Handle (Next_Snapshot_Create);
      Next_Snapshot_Query_Argument : aliased constant System.Address := Godot.Handle (Next_Snapshot_Query);
   begin
      Runtime.Call (Do_Entity_Update_Bind, "OpenXRSpatialAnchorCapability", "do_entity_update", 3138044275,
         Runtime.Not_Null (Godot.Handle (Self)), [Spatial_Context_Argument'Address,
         Component_Data.Value.Native'Address, Next_Snapshot_Create_Argument'Address,
         Next_Snapshot_Query_Argument'Address], System.Null_Address);
   end Do_Entity_Update;

   procedure Do_Entity_Update
     (Self            : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Spatial_Context : Godot.RID;
      Component_Data  : Godot.GArray) is
      Spatial_Context_Argument : aliased constant Godot.RID := Spatial_Context;
      Next_Snapshot_Create_Argument : aliased constant System.Address := System.Null_Address;
      Next_Snapshot_Query_Argument : aliased constant System.Address := System.Null_Address;
   begin
      Runtime.Call (Do_Entity_Update_Bind, "OpenXRSpatialAnchorCapability", "do_entity_update", 3138044275,
         Runtime.Not_Null (Godot.Handle (Self)), [Spatial_Context_Argument'Address,
         Component_Data.Value.Native'Address, Next_Snapshot_Create_Argument'Address,
         Next_Snapshot_Query_Argument'Address], System.Null_Address);
   end Do_Entity_Update;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Requested_Extensions_Callback :
        access function
          (Self       : in out Extended;
           Xr_Version : Interfaces.Unsigned_64)
          return Godot.Dictionary := Get_Requested_Extensions;
      procedure Get_Requested_Extensions_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Get_Requested_Extensions
          (Extended, Get_Requested_Extensions_Callback);
      Set_System_Properties_And_Get_Next_Pointer_Callback :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := Set_System_Properties_And_Get_Next_Pointer;
      procedure Set_System_Properties_And_Get_Next_Pointer_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Set_System_Properties_And_Get_Next_Pointer
          (Extended, Set_System_Properties_And_Get_Next_Pointer_Callback);
      Set_Instance_Create_Info_And_Get_Next_Pointer_Callback :
        access function
          (Self         : in out Extended;
           Xr_Version   : Interfaces.Unsigned_64;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := Set_Instance_Create_Info_And_Get_Next_Pointer;
      procedure Set_Instance_Create_Info_And_Get_Next_Pointer_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Set_Instance_Create_Info_And_Get_Next_Pointer
          (Extended, Set_Instance_Create_Info_And_Get_Next_Pointer_Callback);
      Set_Session_Create_And_Get_Next_Pointer_Callback :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := Set_Session_Create_And_Get_Next_Pointer;
      procedure Set_Session_Create_And_Get_Next_Pointer_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Set_Session_Create_And_Get_Next_Pointer
          (Extended, Set_Session_Create_And_Get_Next_Pointer_Callback);
      Set_Swapchain_Create_Info_And_Get_Next_Pointer_Callback :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := Set_Swapchain_Create_Info_And_Get_Next_Pointer;
      procedure Set_Swapchain_Create_Info_And_Get_Next_Pointer_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Set_Swapchain_Create_Info_And_Get_Next_Pointer
          (Extended, Set_Swapchain_Create_Info_And_Get_Next_Pointer_Callback);
      Set_Hand_Joint_Locations_And_Get_Next_Pointer_Callback :
        access function
          (Self         : in out Extended;
           Hand_Index   : Integer;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := Set_Hand_Joint_Locations_And_Get_Next_Pointer;
      procedure Set_Hand_Joint_Locations_And_Get_Next_Pointer_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Set_Hand_Joint_Locations_And_Get_Next_Pointer
          (Extended, Set_Hand_Joint_Locations_And_Get_Next_Pointer_Callback);
      Set_Projection_Views_And_Get_Next_Pointer_Callback :
        access function
          (Self         : in out Extended;
           View_Index   : Integer;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := Set_Projection_Views_And_Get_Next_Pointer;
      procedure Set_Projection_Views_And_Get_Next_Pointer_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Set_Projection_Views_And_Get_Next_Pointer
          (Extended, Set_Projection_Views_And_Get_Next_Pointer_Callback);
      Set_Frame_Wait_Info_And_Get_Next_Pointer_Callback :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := Set_Frame_Wait_Info_And_Get_Next_Pointer;
      procedure Set_Frame_Wait_Info_And_Get_Next_Pointer_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Set_Frame_Wait_Info_And_Get_Next_Pointer
          (Extended, Set_Frame_Wait_Info_And_Get_Next_Pointer_Callback);
      Set_Frame_End_Info_And_Get_Next_Pointer_Callback :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := Set_Frame_End_Info_And_Get_Next_Pointer;
      procedure Set_Frame_End_Info_And_Get_Next_Pointer_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Set_Frame_End_Info_And_Get_Next_Pointer
          (Extended, Set_Frame_End_Info_And_Get_Next_Pointer_Callback);
      Set_Projection_Layer_And_Get_Next_Pointer_Callback :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := Set_Projection_Layer_And_Get_Next_Pointer;
      procedure Set_Projection_Layer_And_Get_Next_Pointer_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Set_Projection_Layer_And_Get_Next_Pointer
          (Extended, Set_Projection_Layer_And_Get_Next_Pointer_Callback);
      Set_View_Locate_Info_And_Get_Next_Pointer_Callback :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := Set_View_Locate_Info_And_Get_Next_Pointer;
      procedure Set_View_Locate_Info_And_Get_Next_Pointer_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Set_View_Locate_Info_And_Get_Next_Pointer
          (Extended, Set_View_Locate_Info_And_Get_Next_Pointer_Callback);
      Set_Spatial_Container_Views_Locate_Info_And_Get_Next_Pointer_Callback :
        access function
          (Self              : in out Extended;
           Spatial_Container : Godot.RID;
           Next_Pointer      : System.Address)
          return Interfaces.Unsigned_64 := Set_Spatial_Container_Views_Locate_Info_And_Get_Next_Pointer;
      procedure Set_Spatial_Container_Views_Locate_Info_And_Get_Next_Pointer_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Set_Spatial_Container_Views_Locate_Info_And_Get_Next_Pointer
          (Extended, Set_Spatial_Container_Views_Locate_Info_And_Get_Next_Pointer_Callback);
      Set_Reference_Space_Create_Info_And_Get_Next_Pointer_Callback :
        access function
          (Self                 : in out Extended;
           Reference_Space_Type : Integer;
           Next_Pointer         : System.Address)
          return Interfaces.Unsigned_64 := Set_Reference_Space_Create_Info_And_Get_Next_Pointer;
      procedure Set_Reference_Space_Create_Info_And_Get_Next_Pointer_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Set_Reference_Space_Create_Info_And_Get_Next_Pointer
          (Extended, Set_Reference_Space_Create_Info_And_Get_Next_Pointer_Callback);
      Set_Spatial_Container_Create_Info_And_Get_Next_Pointer_Callback :
        access function
          (Self              : in out Extended;
           Spatial_Container : Godot.RID;
           Next_Pointer      : System.Address)
          return Interfaces.Unsigned_64 := Set_Spatial_Container_Create_Info_And_Get_Next_Pointer;
      procedure Set_Spatial_Container_Create_Info_And_Get_Next_Pointer_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Set_Spatial_Container_Create_Info_And_Get_Next_Pointer
          (Extended, Set_Spatial_Container_Create_Info_And_Get_Next_Pointer_Callback);
      Prepare_View_Configuration_Callback :
        access procedure
          (Self       : in out Extended;
           View_Count : Integer) := Prepare_View_Configuration;
      procedure Prepare_View_Configuration_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Prepare_View_Configuration
          (Extended, Prepare_View_Configuration_Callback);
      Set_View_Configuration_And_Get_Next_Pointer_Callback :
        access function
          (Self         : in out Extended;
           View         : Interfaces.Unsigned_32;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := Set_View_Configuration_And_Get_Next_Pointer;
      procedure Set_View_Configuration_And_Get_Next_Pointer_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Set_View_Configuration_And_Get_Next_Pointer
          (Extended, Set_View_Configuration_And_Get_Next_Pointer_Callback);
      Print_View_Configuration_Info_Callback :
        access procedure
          (Self : in out Extended;
           View : Integer) := Print_View_Configuration_Info;
      procedure Print_View_Configuration_Info_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Print_View_Configuration_Info
          (Extended, Print_View_Configuration_Info_Callback);
      Get_Composition_Layer_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Composition_Layer_Count;
      procedure Get_Composition_Layer_Count_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Get_Composition_Layer_Count
          (Extended, Get_Composition_Layer_Count_Callback);
      Get_Composition_Layer_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_64 := Get_Composition_Layer;
      procedure Get_Composition_Layer_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Get_Composition_Layer
          (Extended, Get_Composition_Layer_Callback);
      Get_Composition_Layer_Order_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := Get_Composition_Layer_Order;
      procedure Get_Composition_Layer_Order_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Get_Composition_Layer_Order
          (Extended, Get_Composition_Layer_Order_Callback);
      Get_Suggested_Tracker_Names_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Suggested_Tracker_Names;
      procedure Get_Suggested_Tracker_Names_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Get_Suggested_Tracker_Names
          (Extended, Get_Suggested_Tracker_Names_Callback);
      On_Register_Metadata_Callback :
        access procedure
          (Self                         : in out Extended;
           Interaction_Profile_Metadata :
               Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata'Class) := On_Register_Metadata;
      procedure On_Register_Metadata_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.On_Register_Metadata
          (Extended, On_Register_Metadata_Callback);
      On_Before_Instance_Created_Callback :
        access procedure
          (Self : in out Extended) := On_Before_Instance_Created;
      procedure On_Before_Instance_Created_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.On_Before_Instance_Created
          (Extended, On_Before_Instance_Created_Callback);
      On_Instance_Created_Callback :
        access procedure
          (Self     : in out Extended;
           Instance : Interfaces.Unsigned_64) := On_Instance_Created;
      procedure On_Instance_Created_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.On_Instance_Created
          (Extended, On_Instance_Created_Callback);
      On_Instance_Destroyed_Callback :
        access procedure
          (Self : in out Extended) := On_Instance_Destroyed;
      procedure On_Instance_Destroyed_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.On_Instance_Destroyed
          (Extended, On_Instance_Destroyed_Callback);
      On_Session_Created_Callback :
        access procedure
          (Self    : in out Extended;
           Session : Interfaces.Unsigned_64) := On_Session_Created;
      procedure On_Session_Created_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.On_Session_Created
          (Extended, On_Session_Created_Callback);
      On_Process_Callback :
        access procedure
          (Self : in out Extended) := On_Process;
      procedure On_Process_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.On_Process
          (Extended, On_Process_Callback);
      On_Sync_Actions_Callback :
        access procedure
          (Self : in out Extended) := On_Sync_Actions;
      procedure On_Sync_Actions_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.On_Sync_Actions
          (Extended, On_Sync_Actions_Callback);
      On_Pre_Render_Callback :
        access procedure
          (Self : in out Extended) := On_Pre_Render;
      procedure On_Pre_Render_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.On_Pre_Render
          (Extended, On_Pre_Render_Callback);
      On_Main_Swapchains_Created_Callback :
        access procedure
          (Self : in out Extended) := On_Main_Swapchains_Created;
      procedure On_Main_Swapchains_Created_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.On_Main_Swapchains_Created
          (Extended, On_Main_Swapchains_Created_Callback);
      On_Pre_Draw_Viewport_Callback :
        access procedure
          (Self     : in out Extended;
           Viewport : Godot.RID) := On_Pre_Draw_Viewport;
      procedure On_Pre_Draw_Viewport_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.On_Pre_Draw_Viewport
          (Extended, On_Pre_Draw_Viewport_Callback);
      On_Post_Draw_Viewport_Callback :
        access procedure
          (Self     : in out Extended;
           Viewport : Godot.RID) := On_Post_Draw_Viewport;
      procedure On_Post_Draw_Viewport_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.On_Post_Draw_Viewport
          (Extended, On_Post_Draw_Viewport_Callback);
      On_Session_Destroyed_Callback :
        access procedure
          (Self : in out Extended) := On_Session_Destroyed;
      procedure On_Session_Destroyed_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.On_Session_Destroyed
          (Extended, On_Session_Destroyed_Callback);
      On_State_Idle_Callback :
        access procedure
          (Self : in out Extended) := On_State_Idle;
      procedure On_State_Idle_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.On_State_Idle
          (Extended, On_State_Idle_Callback);
      On_State_Ready_Callback :
        access procedure
          (Self : in out Extended) := On_State_Ready;
      procedure On_State_Ready_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.On_State_Ready
          (Extended, On_State_Ready_Callback);
      On_State_Synchronized_Callback :
        access procedure
          (Self : in out Extended) := On_State_Synchronized;
      procedure On_State_Synchronized_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.On_State_Synchronized
          (Extended, On_State_Synchronized_Callback);
      On_State_Visible_Callback :
        access procedure
          (Self : in out Extended) := On_State_Visible;
      procedure On_State_Visible_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.On_State_Visible
          (Extended, On_State_Visible_Callback);
      On_State_Focused_Callback :
        access procedure
          (Self : in out Extended) := On_State_Focused;
      procedure On_State_Focused_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.On_State_Focused
          (Extended, On_State_Focused_Callback);
      On_State_Stopping_Callback :
        access procedure
          (Self : in out Extended) := On_State_Stopping;
      procedure On_State_Stopping_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.On_State_Stopping
          (Extended, On_State_Stopping_Callback);
      On_State_Loss_Pending_Callback :
        access procedure
          (Self : in out Extended) := On_State_Loss_Pending;
      procedure On_State_Loss_Pending_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.On_State_Loss_Pending
          (Extended, On_State_Loss_Pending_Callback);
      On_State_Exiting_Callback :
        access procedure
          (Self : in out Extended) := On_State_Exiting;
      procedure On_State_Exiting_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.On_State_Exiting
          (Extended, On_State_Exiting_Callback);
      On_Event_Polled_Callback :
        access function
          (Self  : in out Extended;
           Event : System.Address)
          return Boolean := On_Event_Polled;
      procedure On_Event_Polled_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.On_Event_Polled
          (Extended, On_Event_Polled_Callback);
      Set_Viewport_Composition_Layer_And_Get_Next_Pointer_Callback :
        access function
          (Self            : in out Extended;
           Layer           : System.Address;
           Property_Values : Godot.Dictionary;
           Next_Pointer    : System.Address)
          return Interfaces.Unsigned_64 := Set_Viewport_Composition_Layer_And_Get_Next_Pointer;
      procedure Set_Viewport_Composition_Layer_And_Get_Next_Pointer_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Set_Viewport_Composition_Layer_And_Get_Next_Pointer
          (Extended, Set_Viewport_Composition_Layer_And_Get_Next_Pointer_Callback);
      Get_Viewport_Composition_Layer_Extension_Properties_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Get_Viewport_Composition_Layer_Extension_Properties;
      procedure Get_Viewport_Composition_Layer_Extension_Properties_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Get_Viewport_Composition_Layer_Extension_Properties
          (Extended, Get_Viewport_Composition_Layer_Extension_Properties_Callback);
      Get_Viewport_Composition_Layer_Extension_Property_Defaults_Callback :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := Get_Viewport_Composition_Layer_Extension_Property_Defaults;
      procedure Get_Viewport_Composition_Layer_Extension_Property_Defaults_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Get_Viewport_Composition_Layer_Extension_Property_Defaults
          (Extended, Get_Viewport_Composition_Layer_Extension_Property_Defaults_Callback);
      On_Viewport_Composition_Layer_Destroyed_Callback :
        access procedure
          (Self  : in out Extended;
           Layer : System.Address) := On_Viewport_Composition_Layer_Destroyed;
      procedure On_Viewport_Composition_Layer_Destroyed_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.On_Viewport_Composition_Layer_Destroyed
          (Extended, On_Viewport_Composition_Layer_Destroyed_Callback);
      Set_Android_Surface_Swapchain_Create_Info_And_Get_Next_Pointer_Callback :
        access function
          (Self            : in out Extended;
           Property_Values : Godot.Dictionary;
           Next_Pointer    : System.Address)
          return Interfaces.Unsigned_64 := Set_Android_Surface_Swapchain_Create_Info_And_Get_Next_Pointer;
      procedure Set_Android_Surface_Swapchain_Create_Info_And_Get_Next_Pointer_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Set_Android_Surface_Swapchain_Create_Info_And_Get_Next_Pointer
          (Extended, Set_Android_Surface_Swapchain_Create_Info_And_Get_Next_Pointer_Callback);
      Get_Camera_Projections_Callback :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName;
           Aspect       : Long_Float;
           Z_Near       : Long_Float;
           Z_Far        : Long_Float)
          return Godot.GArray := Get_Camera_Projections;
      procedure Get_Camera_Projections_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Get_Camera_Projections
          (Extended, Get_Camera_Projections_Callback);
      Get_Camera_Offsets_Callback :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName)
          return Godot.GArray := Get_Camera_Offsets;
      procedure Get_Camera_Offsets_Thunk
        is new Godot.Virtuals.OpenXRExtensionWrapper.Get_Camera_Offsets
          (Extended, Get_Camera_Offsets_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "OpenXRSpatialAnchorCapability", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Requested_Extensions /= null then
            Registry.Add_Virtual (Class, "_get_requested_extensions",
              Get_Requested_Extensions_Thunk'Unrestricted_Access);
         end if;
         if Set_System_Properties_And_Get_Next_Pointer /= null then
            Registry.Add_Virtual (Class, "_set_system_properties_and_get_next_pointer",
              Set_System_Properties_And_Get_Next_Pointer_Thunk'Unrestricted_Access);
         end if;
         if Set_Instance_Create_Info_And_Get_Next_Pointer /= null then
            Registry.Add_Virtual (Class, "_set_instance_create_info_and_get_next_pointer",
              Set_Instance_Create_Info_And_Get_Next_Pointer_Thunk'Unrestricted_Access);
         end if;
         if Set_Session_Create_And_Get_Next_Pointer /= null then
            Registry.Add_Virtual (Class, "_set_session_create_and_get_next_pointer",
              Set_Session_Create_And_Get_Next_Pointer_Thunk'Unrestricted_Access);
         end if;
         if Set_Swapchain_Create_Info_And_Get_Next_Pointer /= null then
            Registry.Add_Virtual (Class, "_set_swapchain_create_info_and_get_next_pointer",
              Set_Swapchain_Create_Info_And_Get_Next_Pointer_Thunk'Unrestricted_Access);
         end if;
         if Set_Hand_Joint_Locations_And_Get_Next_Pointer /= null then
            Registry.Add_Virtual (Class, "_set_hand_joint_locations_and_get_next_pointer",
              Set_Hand_Joint_Locations_And_Get_Next_Pointer_Thunk'Unrestricted_Access);
         end if;
         if Set_Projection_Views_And_Get_Next_Pointer /= null then
            Registry.Add_Virtual (Class, "_set_projection_views_and_get_next_pointer",
              Set_Projection_Views_And_Get_Next_Pointer_Thunk'Unrestricted_Access);
         end if;
         if Set_Frame_Wait_Info_And_Get_Next_Pointer /= null then
            Registry.Add_Virtual (Class, "_set_frame_wait_info_and_get_next_pointer",
              Set_Frame_Wait_Info_And_Get_Next_Pointer_Thunk'Unrestricted_Access);
         end if;
         if Set_Frame_End_Info_And_Get_Next_Pointer /= null then
            Registry.Add_Virtual (Class, "_set_frame_end_info_and_get_next_pointer",
              Set_Frame_End_Info_And_Get_Next_Pointer_Thunk'Unrestricted_Access);
         end if;
         if Set_Projection_Layer_And_Get_Next_Pointer /= null then
            Registry.Add_Virtual (Class, "_set_projection_layer_and_get_next_pointer",
              Set_Projection_Layer_And_Get_Next_Pointer_Thunk'Unrestricted_Access);
         end if;
         if Set_View_Locate_Info_And_Get_Next_Pointer /= null then
            Registry.Add_Virtual (Class, "_set_view_locate_info_and_get_next_pointer",
              Set_View_Locate_Info_And_Get_Next_Pointer_Thunk'Unrestricted_Access);
         end if;
         if Set_Spatial_Container_Views_Locate_Info_And_Get_Next_Pointer /= null then
            Registry.Add_Virtual (Class, "_set_spatial_container_views_locate_info_and_get_next_pointer",
              Set_Spatial_Container_Views_Locate_Info_And_Get_Next_Pointer_Thunk'Unrestricted_Access);
         end if;
         if Set_Reference_Space_Create_Info_And_Get_Next_Pointer /= null then
            Registry.Add_Virtual (Class, "_set_reference_space_create_info_and_get_next_pointer",
              Set_Reference_Space_Create_Info_And_Get_Next_Pointer_Thunk'Unrestricted_Access);
         end if;
         if Set_Spatial_Container_Create_Info_And_Get_Next_Pointer /= null then
            Registry.Add_Virtual (Class, "_set_spatial_container_create_info_and_get_next_pointer",
              Set_Spatial_Container_Create_Info_And_Get_Next_Pointer_Thunk'Unrestricted_Access);
         end if;
         if Prepare_View_Configuration /= null then
            Registry.Add_Virtual (Class, "_prepare_view_configuration",
              Prepare_View_Configuration_Thunk'Unrestricted_Access);
         end if;
         if Set_View_Configuration_And_Get_Next_Pointer /= null then
            Registry.Add_Virtual (Class, "_set_view_configuration_and_get_next_pointer",
              Set_View_Configuration_And_Get_Next_Pointer_Thunk'Unrestricted_Access);
         end if;
         if Print_View_Configuration_Info /= null then
            Registry.Add_Virtual (Class, "_print_view_configuration_info",
              Print_View_Configuration_Info_Thunk'Unrestricted_Access);
         end if;
         if Get_Composition_Layer_Count /= null then
            Registry.Add_Virtual (Class, "_get_composition_layer_count",
              Get_Composition_Layer_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Composition_Layer /= null then
            Registry.Add_Virtual (Class, "_get_composition_layer", Get_Composition_Layer_Thunk'Unrestricted_Access);
         end if;
         if Get_Composition_Layer_Order /= null then
            Registry.Add_Virtual (Class, "_get_composition_layer_order",
              Get_Composition_Layer_Order_Thunk'Unrestricted_Access);
         end if;
         if Get_Suggested_Tracker_Names /= null then
            Registry.Add_Virtual (Class, "_get_suggested_tracker_names",
              Get_Suggested_Tracker_Names_Thunk'Unrestricted_Access);
         end if;
         if On_Register_Metadata /= null then
            Registry.Add_Virtual (Class, "_on_register_metadata", On_Register_Metadata_Thunk'Unrestricted_Access);
         end if;
         if On_Before_Instance_Created /= null then
            Registry.Add_Virtual (Class, "_on_before_instance_created",
              On_Before_Instance_Created_Thunk'Unrestricted_Access);
         end if;
         if On_Instance_Created /= null then
            Registry.Add_Virtual (Class, "_on_instance_created", On_Instance_Created_Thunk'Unrestricted_Access);
         end if;
         if On_Instance_Destroyed /= null then
            Registry.Add_Virtual (Class, "_on_instance_destroyed", On_Instance_Destroyed_Thunk'Unrestricted_Access);
         end if;
         if On_Session_Created /= null then
            Registry.Add_Virtual (Class, "_on_session_created", On_Session_Created_Thunk'Unrestricted_Access);
         end if;
         if On_Process /= null then
            Registry.Add_Virtual (Class, "_on_process", On_Process_Thunk'Unrestricted_Access);
         end if;
         if On_Sync_Actions /= null then
            Registry.Add_Virtual (Class, "_on_sync_actions", On_Sync_Actions_Thunk'Unrestricted_Access);
         end if;
         if On_Pre_Render /= null then
            Registry.Add_Virtual (Class, "_on_pre_render", On_Pre_Render_Thunk'Unrestricted_Access);
         end if;
         if On_Main_Swapchains_Created /= null then
            Registry.Add_Virtual (Class, "_on_main_swapchains_created",
              On_Main_Swapchains_Created_Thunk'Unrestricted_Access);
         end if;
         if On_Pre_Draw_Viewport /= null then
            Registry.Add_Virtual (Class, "_on_pre_draw_viewport", On_Pre_Draw_Viewport_Thunk'Unrestricted_Access);
         end if;
         if On_Post_Draw_Viewport /= null then
            Registry.Add_Virtual (Class, "_on_post_draw_viewport", On_Post_Draw_Viewport_Thunk'Unrestricted_Access);
         end if;
         if On_Session_Destroyed /= null then
            Registry.Add_Virtual (Class, "_on_session_destroyed", On_Session_Destroyed_Thunk'Unrestricted_Access);
         end if;
         if On_State_Idle /= null then
            Registry.Add_Virtual (Class, "_on_state_idle", On_State_Idle_Thunk'Unrestricted_Access);
         end if;
         if On_State_Ready /= null then
            Registry.Add_Virtual (Class, "_on_state_ready", On_State_Ready_Thunk'Unrestricted_Access);
         end if;
         if On_State_Synchronized /= null then
            Registry.Add_Virtual (Class, "_on_state_synchronized", On_State_Synchronized_Thunk'Unrestricted_Access);
         end if;
         if On_State_Visible /= null then
            Registry.Add_Virtual (Class, "_on_state_visible", On_State_Visible_Thunk'Unrestricted_Access);
         end if;
         if On_State_Focused /= null then
            Registry.Add_Virtual (Class, "_on_state_focused", On_State_Focused_Thunk'Unrestricted_Access);
         end if;
         if On_State_Stopping /= null then
            Registry.Add_Virtual (Class, "_on_state_stopping", On_State_Stopping_Thunk'Unrestricted_Access);
         end if;
         if On_State_Loss_Pending /= null then
            Registry.Add_Virtual (Class, "_on_state_loss_pending", On_State_Loss_Pending_Thunk'Unrestricted_Access);
         end if;
         if On_State_Exiting /= null then
            Registry.Add_Virtual (Class, "_on_state_exiting", On_State_Exiting_Thunk'Unrestricted_Access);
         end if;
         if On_Event_Polled /= null then
            Registry.Add_Virtual (Class, "_on_event_polled", On_Event_Polled_Thunk'Unrestricted_Access);
         end if;
         if Set_Viewport_Composition_Layer_And_Get_Next_Pointer /= null then
            Registry.Add_Virtual (Class, "_set_viewport_composition_layer_and_get_next_pointer",
              Set_Viewport_Composition_Layer_And_Get_Next_Pointer_Thunk'Unrestricted_Access);
         end if;
         if Get_Viewport_Composition_Layer_Extension_Properties /= null then
            Registry.Add_Virtual (Class, "_get_viewport_composition_layer_extension_properties",
              Get_Viewport_Composition_Layer_Extension_Properties_Thunk'Unrestricted_Access);
         end if;
         if Get_Viewport_Composition_Layer_Extension_Property_Defaults /= null then
            Registry.Add_Virtual (Class, "_get_viewport_composition_layer_extension_property_defaults",
              Get_Viewport_Composition_Layer_Extension_Property_Defaults_Thunk'Unrestricted_Access);
         end if;
         if On_Viewport_Composition_Layer_Destroyed /= null then
            Registry.Add_Virtual (Class, "_on_viewport_composition_layer_destroyed",
              On_Viewport_Composition_Layer_Destroyed_Thunk'Unrestricted_Access);
         end if;
         if Set_Android_Surface_Swapchain_Create_Info_And_Get_Next_Pointer /= null then
            Registry.Add_Virtual (Class, "_set_android_surface_swapchain_create_info_and_get_next_pointer",
              Set_Android_Surface_Swapchain_Create_Info_And_Get_Next_Pointer_Thunk'Unrestricted_Access);
         end if;
         if Get_Camera_Projections /= null then
            Registry.Add_Virtual (Class, "_get_camera_projections", Get_Camera_Projections_Thunk'Unrestricted_Access);
         end if;
         if Get_Camera_Offsets /= null then
            Registry.Add_Virtual (Class, "_get_camera_offsets", Get_Camera_Offsets_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("OpenXRSpatialAnchorCapability",
        Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.OpenXRSpatialAnchorCapability;
