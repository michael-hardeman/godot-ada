--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.OpenXRExtensionWrapper;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
with System;
limited with Godot.OpenXRAnchorTracker;
limited with Godot.OpenXRFutureResult;
limited with Godot.OpenXRInteractionProfileMetadata;
limited with Godot.OpenXRStructureBase;

package Godot.OpenXRSpatialAnchorCapability is

   --  Implementation for handling spatial entity anchor logic.
   --
   --  This is an internal class that handles the OpenXR anchor spatial entity extension.
   type OpenXRSpatialAnchorCapability is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with null record;

   type PersistenceScope is
      --  Provides the application with read-only access (i.e. application cannot modify this scope) to
      --  spatial entities persisted and managed by the system. The application can use the UUID in the
      --  persistence component for this scope to correlate entities across spatial contexts and device
      --  reboots.
     (PERSISTENCE_SCOPE_SYSTEM_MANAGED,
      --  Persistence operations and data access is limited to spatial anchors, on the same device, for the
      --  same user and same app (using Persist_Anchor and Unpersist_Anchor functions)
      PERSISTENCE_SCOPE_LOCAL_ANCHORS);
   for PersistenceScope use
     (PERSISTENCE_SCOPE_SYSTEM_MANAGED => 1,
      PERSISTENCE_SCOPE_LOCAL_ANCHORS => 1000781000);
   for PersistenceScope'Size use 64;

   --  A new OpenXRSpatialAnchorCapability, like OpenXRSpatialAnchorCapability.new () in GDScript.
   function Create return OpenXRSpatialAnchorCapability'Class;

   --  Returns true if spatial anchors are supported by the hardware. Only returns a valid value after OpenXR has
   --  been initialized.
   function Is_Spatial_Anchor_Supported
     (Self : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability) return Boolean;

   --  Returns true if persistent spatial anchors are supported by the hardware. Only returns a valid value after
   --  OpenXR has been initialized.
   function Is_Spatial_Persistence_Supported
     (Self : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability) return Boolean;

   --  Returns true if this persistence scope is supported by our spatial anchor capability.
   --  Note: Only valid after an OpenXR instance has been created.
   function Is_Persistence_Scope_Supported
     (Self  : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Scope : Godot.OpenXRSpatialAnchorCapability.PersistenceScope) return Boolean;

   --  Calls Create_Persistence_Context with a configuration that likely works with the XR runtime.
   --  User_Callback is called when the context is created.
   function Create_Default_Persistence_Context
     (Self          : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      User_Callback : Godot.Callable := Godot.Empty) return Godot.OpenXRFutureResult.OpenXRFutureResult'Class;

   --  Creates a new persistence context for storing persistent data.
   --  Note: This is an asynchronous method and returns an OpenXRFutureResult object with which to track the
   --  status, discarding this object will not cancel the creation process. On success User_Callback will be
   --  called if specified. The result value for this function is the RID for our persistence context.
   function Create_Persistence_Context
     (Self          : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Scope         : Godot.OpenXRSpatialAnchorCapability.PersistenceScope;
      User_Callback : Godot.Callable := Godot.Empty) return Godot.OpenXRFutureResult.OpenXRFutureResult'Class;

   --  Returns the internal handle for this persistence context.
   --  Note: For GDExtension implementations.
   function Get_Persistence_Context_Handle
     (Self                : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Persistence_Context : Godot.RID) return Interfaces.Unsigned_64;

   --  Frees a persistence context previously created with Create_Persistence_Context.
   procedure Free_Persistence_Context
     (Self                : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Persistence_Context : Godot.RID);

   --  Creates a new anchor that will be tracked by the XR runtime. The Transform should be a transform in the
   --  local space of your XROrigin3D node. If Spatial_Context is not specified the default will be used, this
   --  requires ProjectSettings.xr/openxr/extensions/spatial_entity/enable_builtin_anchor_detection to be set.
   --  The returned tracker will track the location in case our reference space changes.
   --  Next must be a valid next object for the XrSpatialAnchorCreateInfoEXT chain.
   function Create_New_Anchor
     (Self            : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Transform       : Godot.Transform3D;
      Spatial_Context : Godot.RID := Godot.Empty;
      Next            : Godot.OpenXRStructureBase.OpenXRStructureBase'Class)
     return Godot.OpenXRAnchorTracker.OpenXRAnchorTracker'Class;

   --  Create_New_Anchor with Next at its default.
   function Create_New_Anchor
     (Self            : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Transform       : Godot.Transform3D;
      Spatial_Context : Godot.RID := Godot.Empty) return Godot.OpenXRAnchorTracker.OpenXRAnchorTracker'Class;

   --  Remove an anchor previously created with Create_New_Anchor. If this anchor was persistent you must first
   --  call Unpersist_Anchor and await its callback.
   procedure Remove_Anchor
     (Self           : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Anchor_Tracker : Godot.OpenXRAnchorTracker.OpenXRAnchorTracker'Class);

   --  Changes this anchor into a persistent anchor. This means its location will be stored on the device and the
   --  anchor will be restored the next time your application starts. If Persistence_Context is not specified the
   --  default will be used, this requires
   --  ProjectSettings.xr/openxr/extensions/spatial_entity/enable_builtin_anchor_detection to be set.
   --  Note: This is an asynchronous method and returns an OpenXRFutureResult object with which to track the
   --  status, discarding this object will not cancel the creation process. On success User_Callback will be
   --  called if specified. The result value for this function is a boolean which will be set to true on
   --  successful completion.
   function Persist_Anchor
     (Self                : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Anchor_Tracker      : Godot.OpenXRAnchorTracker.OpenXRAnchorTracker'Class;
      Persistence_Context : Godot.RID := Godot.Empty;
      User_Callback       : Godot.Callable := Godot.Empty) return Godot.OpenXRFutureResult.OpenXRFutureResult'Class;

   --  Removes the persistent data from this anchor. The runtime will not recreate the anchor when your
   --  application restarts. If Persistence_Context is not specified the default will be used, this requires
   --  ProjectSettings.xr/openxr/extensions/spatial_entity/enabled to be set.
   --  Note: This is an asynchronous method and returns an OpenXRFutureResult object with which to track the
   --  status, discarding this object will not cancel the creation process. On success User_Callback will be
   --  called if specified. The result value for this function is a boolean which will be set to true on
   --  successful completion.
   function Unpersist_Anchor
     (Self                : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Anchor_Tracker      : Godot.OpenXRAnchorTracker.OpenXRAnchorTracker'Class;
      Persistence_Context : Godot.RID := Godot.Empty;
      User_Callback       : Godot.Callable := Godot.Empty) return Godot.OpenXRFutureResult.OpenXRFutureResult'Class;

   --  Calls OpenXRSpatialEntityExtension.Discover_Spatial_Entities and
   --  OpenXRSpatialEntityExtension.Query_Snapshot with the anchor entities associated with Spatial_Context.
   --  Component_Data are the OpenXRSpatialComponentDatas to discover for this anchor capability.
   --  If Next_Snapshot_Create is non-null, then pass this to the next parameter in
   --  OpenXRSpatialEntityExtension.Discover_Spatial_Entities.
   --  If Next_Snapshot_Query is non-null, then pass this to the next parameter in
   --  OpenXRSpatialEntityExtension.Query_Snapshot.
   --  User_Callback, when non-null, is called with two parameters usually twice. The first parameter is the RID
   --  of the discovery snapshot and the second parameter is a boolean where false indicates the discovery
   --  snapshot is about to be processed, and true indicates the discovery snapshot has been processed and
   --  Component_Data has valid data. The second call is skipped if an error was encountered.
   --  The returned OpenXRFutureResult is identical to the return from
   --  OpenXRSpatialEntityExtension.Discover_Spatial_Entities.
   --  Godot types: Component_Data is Array[OpenXRSpatialComponentData].
   function Start_Entity_Discovery
     (Self                 : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Spatial_Context      : Godot.RID;
      Component_Data       : Godot.GArray;
      Next_Snapshot_Create : Godot.OpenXRStructureBase.OpenXRStructureBase'Class;
      Next_Snapshot_Query  : Godot.OpenXRStructureBase.OpenXRStructureBase'Class;
      User_Callback        : Godot.Callable := Godot.Empty) return Godot.OpenXRFutureResult.OpenXRFutureResult'Class;

   --  Start_Entity_Discovery with Next_Snapshot_Create, Next_Snapshot_Query at their defaults.
   function Start_Entity_Discovery
     (Self            : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Spatial_Context : Godot.RID;
      Component_Data  : Godot.GArray;
      User_Callback   : Godot.Callable := Godot.Empty) return Godot.OpenXRFutureResult.OpenXRFutureResult'Class;

   --  Calls OpenXRSpatialEntityExtension.Update_Spatial_Entities and OpenXRSpatialEntityExtension.Query_Snapshot
   --  with the anchor entities associated with Spatial_Context.
   --  Component_Data are the OpenXRSpatialComponentDatas to update for this anchor capability.
   --  If Next_Snapshot_Create is non-null, then pass this to the next parameter in
   --  OpenXRSpatialEntityExtension.Update_Spatial_Entities.
   --  If Next_Snapshot_Query is non-null, then pass this to the next parameter in
   --  OpenXRSpatialEntityExtension.Query_Snapshot.
   --  Godot types: Component_Data is Array[OpenXRSpatialComponentData].
   procedure Do_Entity_Update
     (Self                 : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Spatial_Context      : Godot.RID;
      Component_Data       : Godot.GArray;
      Next_Snapshot_Create : Godot.OpenXRStructureBase.OpenXRStructureBase'Class;
      Next_Snapshot_Query  : Godot.OpenXRStructureBase.OpenXRStructureBase'Class);

   --  Do_Entity_Update with Next_Snapshot_Create, Next_Snapshot_Query at their defaults.
   procedure Do_Entity_Update
     (Self            : Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability;
      Spatial_Context : Godot.RID;
      Component_Data  : Godot.GArray);

   --  Make Extended, an Ada type derived from OpenXRSpatialAnchorCapability, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRSpatialAnchorCapability.OpenXRSpatialAnchorCapability with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
      --  Returns a Dictionary of OpenXR extensions related to this extension. Xr_Version specifies the OpenXR
      --  version we're instantiating. This will be zero if the editor requests this list to flag supported
      --  features. The Dictionary should contain the name of the extension, mapped to a bool * cast to an
      --  integer: (Godot's _get_requested_extensions; in full: Godot.OpenXRExtensionWrapper.Extension)
      Get_Requested_Extensions :
        access function
          (Self       : in out Extended;
           Xr_Version : Interfaces.Unsigned_64)
          return Godot.Dictionary := null;
      --  Add additional data structures when querying OpenXR system abilities. (Godot's
      --  _set_system_properties_and_get_next_pointer; in full: Godot.OpenXRExtensionWrapper.Extension)
      Set_System_Properties_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Add additional data structures when the OpenXR instance is created. Xr_Version specifies the OpenXR
      --  version we're instantiating. (Godot's _set_instance_create_info_and_get_next_pointer; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      Set_Instance_Create_Info_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Xr_Version   : Interfaces.Unsigned_64;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Add additional data structures when the OpenXR session is created. (Godot's
      --  _set_session_create_and_get_next_pointer; in full: Godot.OpenXRExtensionWrapper.Extension)
      Set_Session_Create_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Add additional data structures when creating OpenXR swapchains. (Godot's
      --  _set_swapchain_create_info_and_get_next_pointer; in full: Godot.OpenXRExtensionWrapper.Extension)
      Set_Swapchain_Create_Info_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Add additional data structures when each hand tracker is created. (Godot's
      --  _set_hand_joint_locations_and_get_next_pointer; in full: Godot.OpenXRExtensionWrapper.Extension)
      Set_Hand_Joint_Locations_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Hand_Index   : Integer;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Add additional data structures to the projection view of the given View_Index. (Godot's
      --  _set_projection_views_and_get_next_pointer; in full: Godot.OpenXRExtensionWrapper.Extension)
      Set_Projection_Views_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           View_Index   : Integer;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Add additional data structures to XrFrameWaitInfo. (Godot's
      --  _set_frame_wait_info_and_get_next_pointer; in full: Godot.OpenXRExtensionWrapper.Extension)
      Set_Frame_Wait_Info_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Add additional data structures to XrFrameEndInfo. (Godot's _set_frame_end_info_and_get_next_pointer;
      --  in full: Godot.OpenXRExtensionWrapper.Extension)
      Set_Frame_End_Info_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Adds additional data structures to XrCompositionLayerProjection. (Godot's
      --  _set_projection_layer_and_get_next_pointer; in full: Godot.OpenXRExtensionWrapper.Extension)
      Set_Projection_Layer_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Add additional data structures to XrViewLocateInfo. (Godot's
      --  _set_view_locate_info_and_get_next_pointer; in full: Godot.OpenXRExtensionWrapper.Extension)
      Set_View_Locate_Info_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Add additional data structures to XrSpatialContainerViewsLocateInfoEXT for the spatial container
      --  specified by Spatial_Container. (Godot's
      --  _set_spatial_container_views_locate_info_and_get_next_pointer; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      Set_Spatial_Container_Views_Locate_Info_And_Get_Next_Pointer :
        access function
          (Self              : in out Extended;
           Spatial_Container : Godot.RID;
           Next_Pointer      : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Add additional data structures to XrReferenceSpaceCreateInfo. (Godot's
      --  _set_reference_space_create_info_and_get_next_pointer; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      Set_Reference_Space_Create_Info_And_Get_Next_Pointer :
        access function
          (Self                 : in out Extended;
           Reference_Space_Type : Integer;
           Next_Pointer         : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Add additional data structures when the spatial container is created. (Godot's
      --  _set_spatial_container_create_info_and_get_next_pointer; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      Set_Spatial_Container_Create_Info_And_Get_Next_Pointer :
        access function
          (Self              : in out Extended;
           Spatial_Container : Godot.RID;
           Next_Pointer      : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Called before Set_View_Configuration_And_Get_Next_Pointer to allow the extension to reserve data for
      --  the given number of views. (Godot's _prepare_view_configuration; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      Prepare_View_Configuration :
        access procedure
          (Self       : in out Extended;
           View_Count : Integer) := null;
      --  Add additional data structures when querying OpenXR view configuration. (Godot's
      --  _set_view_configuration_and_get_next_pointer; in full: Godot.OpenXRExtensionWrapper.Extension)
      Set_View_Configuration_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           View         : Interfaces.Unsigned_32;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Called to allow an extension to print additional information about its view configuration, if
      --  applicable. This will only be called if verbose output is enabled. (Godot's
      --  _print_view_configuration_info; in full: Godot.OpenXRExtensionWrapper.Extension)
      Print_View_Configuration_Info :
        access procedure
          (Self : in out Extended;
           View : Integer) := null;
      --  Returns the number of composition layers this extension wrapper provides via Get_Composition_Layer.
      --  (Godot's _get_composition_layer_count; in full: Godot.OpenXRExtensionWrapper.Extension)
      Get_Composition_Layer_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Returns a pointer to an XrCompositionLayerBaseHeader struct to provide the given composition layer.
      --  (Godot's _get_composition_layer; in full: Godot.OpenXRExtensionWrapper.Extension)
      Get_Composition_Layer :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_64 := null;
      --  Returns an integer that will be used to sort the given composition layer provided via
      --  Get_Composition_Layer. Lower numbers will move the layer to the front of the list, and higher
      --  numbers to the end. The default projection layer has an order of 0, so layers provided by this
      --  method should probably be above or below (but not exactly) 0. (Godot's _get_composition_layer_order;
      --  in full: Godot.OpenXRExtensionWrapper.Extension)
      Get_Composition_Layer_Order :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := null;
      --  Returns a PackedStringArray of positional tracker names that are used within the extension wrapper.
      --  (Godot's _get_suggested_tracker_names; in full: Godot.OpenXRExtensionWrapper.Extension)
      Get_Suggested_Tracker_Names :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Allows extensions to register additional controller metadata. This function is called even when the
      --  OpenXR API is not constructed as the metadata needs to be available to the editor. (Godot's
      --  _on_register_metadata; in full: Godot.OpenXRExtensionWrapper.Extension)
      On_Register_Metadata :
        access procedure
          (Self                         : in out Extended;
           Interaction_Profile_Metadata :
               Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata'Class) := null;
      --  Called before the OpenXR instance is created. (Godot's _on_before_instance_created; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      On_Before_Instance_Created :
        access procedure
          (Self : in out Extended) := null;
      --  Called right after the OpenXR instance is created. (Godot's _on_instance_created; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      On_Instance_Created :
        access procedure
          (Self     : in out Extended;
           Instance : Interfaces.Unsigned_64) := null;
      --  Called right before the OpenXR instance is destroyed. (Godot's _on_instance_destroyed; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      On_Instance_Destroyed :
        access procedure
          (Self : in out Extended) := null;
      --  Called right after the OpenXR session is created. (Godot's _on_session_created; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      On_Session_Created :
        access procedure
          (Self    : in out Extended;
           Session : Interfaces.Unsigned_64) := null;
      --  Called as part of the OpenXR process handling. This happens right before general and physics
      --  processing steps of the main loop. During this step controller data is queried and made available to
      --  game logic. (Godot's _on_process; in full: Godot.OpenXRExtensionWrapper.Extension)
      On_Process :
        access procedure
          (Self : in out Extended) := null;
      --  Called when OpenXR has performed its action sync. (Godot's _on_sync_actions; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      On_Sync_Actions :
        access procedure
          (Self : in out Extended) := null;
      --  Called right before the XR viewports begin their rendering step. (Godot's _on_pre_render; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      On_Pre_Render :
        access procedure
          (Self : in out Extended) := null;
      --  Called right after the main swapchains are (re)created. (Godot's _on_main_swapchains_created; in
      --  full: Godot.OpenXRExtensionWrapper.Extension)
      On_Main_Swapchains_Created :
        access procedure
          (Self : in out Extended) := null;
      --  Called right before the given viewport is rendered. (Godot's _on_pre_draw_viewport; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      On_Pre_Draw_Viewport :
        access procedure
          (Self     : in out Extended;
           Viewport : Godot.RID) := null;
      --  Called right after the given viewport is rendered. (Godot's _on_post_draw_viewport; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      On_Post_Draw_Viewport :
        access procedure
          (Self     : in out Extended;
           Viewport : Godot.RID) := null;
      --  Called right before the OpenXR session is destroyed. (Godot's _on_session_destroyed; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      On_Session_Destroyed :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the OpenXR session state is changed to idle. (Godot's _on_state_idle; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      On_State_Idle :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the OpenXR session state is changed to ready. This means OpenXR is ready to set up the
      --  session. (Godot's _on_state_ready; in full: Godot.OpenXRExtensionWrapper.Extension)
      On_State_Ready :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the OpenXR session state is changed to synchronized. OpenXR also returns to this state
      --  when the application loses focus. (Godot's _on_state_synchronized; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      On_State_Synchronized :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the OpenXR session state is changed to visible. This means OpenXR is now ready to
      --  receive frames. (Godot's _on_state_visible; in full: Godot.OpenXRExtensionWrapper.Extension)
      On_State_Visible :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the OpenXR session state is changed to focused. This state is the active state when the
      --  game runs. (Godot's _on_state_focused; in full: Godot.OpenXRExtensionWrapper.Extension)
      On_State_Focused :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the OpenXR session state is changed to stopping. (Godot's _on_state_stopping; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      On_State_Stopping :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the OpenXR session state is changed to loss pending. (Godot's _on_state_loss_pending; in
      --  full: Godot.OpenXRExtensionWrapper.Extension)
      On_State_Loss_Pending :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the OpenXR session state is changed to exiting. (Godot's _on_state_exiting; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      On_State_Exiting :
        access procedure
          (Self : in out Extended) := null;
      --  Called when there is an OpenXR event to process. When implementing, return true if the event was
      --  handled, return false otherwise. (Godot's _on_event_polled; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      On_Event_Polled :
        access function
          (Self  : in out Extended;
           Event : System.Address)
          return Boolean := null;
      --  Add additional data structures to composition layers created by OpenXRCompositionLayer. (Godot's
      --  _set_viewport_composition_layer_and_get_next_pointer; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      Set_Viewport_Composition_Layer_And_Get_Next_Pointer :
        access function
          (Self            : in out Extended;
           Layer           : System.Address;
           Property_Values : Godot.Dictionary;
           Next_Pointer    : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Gets an array of Dictionarys that represent properties, just like Object.Get_Property_List, that
      --  will be added to OpenXRCompositionLayer nodes. (Godot's
      --  _get_viewport_composition_layer_extension_properties; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      Get_Viewport_Composition_Layer_Extension_Properties :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      --  Gets a Dictionary containing the default values for the properties returned by
      --  Get_Viewport_Composition_Layer_Extension_Properties. (Godot's
      --  _get_viewport_composition_layer_extension_property_defaults; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      Get_Viewport_Composition_Layer_Extension_Property_Defaults :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      --  Called when a composition layer created via OpenXRCompositionLayer is destroyed. (Godot's
      --  _on_viewport_composition_layer_destroyed; in full: Godot.OpenXRExtensionWrapper.Extension)
      On_Viewport_Composition_Layer_Destroyed :
        access procedure
          (Self  : in out Extended;
           Layer : System.Address) := null;
      --  Add additional data structures to Android surface swapchains created by OpenXRCompositionLayer.
      --  (Godot's _set_android_surface_swapchain_create_info_and_get_next_pointer; in full:
      --  Godot.OpenXRExtensionWrapper.Extension)
      Set_Android_Surface_Swapchain_Create_Info_And_Get_Next_Pointer :
        access function
          (Self            : in out Extended;
           Property_Values : Godot.Dictionary;
           Next_Pointer    : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Returns an array of projections for each view rendered for the given camera, if this camera is
      --  handled by this extension. Tracker_Name refers to the camera tracker for which we're retrieving
      --  this. (Godot's _get_camera_projections; in full: Godot.OpenXRExtensionWrapper.Extension)
      Get_Camera_Projections :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName;
           Aspect       : Long_Float;
           Z_Near       : Long_Float;
           Z_Far        : Long_Float)
          return Godot.GArray := null;
      --  Returns an array of offsets for each view rendered for the given camera, if this camera is handled
      --  by this extension. Tracker_Name refers to the camera tracker for which we're retrieving this.
      --  (Godot's _get_camera_offsets; in full: Godot.OpenXRExtensionWrapper.Extension)
      Get_Camera_Offsets :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName)
          return Godot.GArray := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "OpenXRSpatialAnchorCapability", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon,
          Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.OpenXRSpatialAnchorCapability;
