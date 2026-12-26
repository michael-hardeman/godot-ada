--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.OpenXRExtensionWrapper;
with Godot.Signals;
with Interfaces;
with System;
limited with Godot.OpenXRFutureResult;
limited with Godot.OpenXRInteractionProfileMetadata;
limited with Godot.OpenXRSpatialEntityExtension;
limited with Godot.OpenXRStructureBase;

package Godot.OpenXRSpatialMarkerTrackingCapability is

   type OpenXRSpatialMarkerTrackingCapability is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper
     with null record;

   type MarkerTypeFlags is new Interfaces.Unsigned_64;
   MARKER_QR_CODE       : constant MarkerTypeFlags := 1;
   MARKER_MICRO_QR_CODE : constant MarkerTypeFlags := 2;
   MARKER_ARUCO         : constant MarkerTypeFlags := 4;
   MARKER_APRIL_TAG     : constant MarkerTypeFlags := 8;

   --  A new OpenXRSpatialMarkerTrackingCapability, like OpenXRSpatialMarkerTrackingCapability.new () in GDScript.
   function Create return OpenXRSpatialMarkerTrackingCapability'Class;

   function Is_Qrcode_Supported
     (Self : Godot.OpenXRSpatialMarkerTrackingCapability.OpenXRSpatialMarkerTrackingCapability) return Boolean;

   function Is_Micro_Qrcode_Supported
     (Self : Godot.OpenXRSpatialMarkerTrackingCapability.OpenXRSpatialMarkerTrackingCapability) return Boolean;

   function Is_Aruco_Supported
     (Self : Godot.OpenXRSpatialMarkerTrackingCapability.OpenXRSpatialMarkerTrackingCapability) return Boolean;

   function Is_April_Tag_Supported
     (Self : Godot.OpenXRSpatialMarkerTrackingCapability.OpenXRSpatialMarkerTrackingCapability) return Boolean;

   --  Godot types: Component_Data is Array[OpenXRSpatialComponentData].
   function Start_Entity_Discovery
     (Self                 : Godot.OpenXRSpatialMarkerTrackingCapability.OpenXRSpatialMarkerTrackingCapability;
      Spatial_Context      : Godot.RID;
      Component_Data       : Godot.GArray;
      Next_Snapshot_Create : Godot.OpenXRStructureBase.OpenXRStructureBase'Class;
      Next_Snapshot_Query  : Godot.OpenXRStructureBase.OpenXRStructureBase'Class;
      User_Callback        : Godot.Callable := Godot.Empty) return Godot.OpenXRFutureResult.OpenXRFutureResult'Class;

   --  Start_Entity_Discovery with Next_Snapshot_Create, Next_Snapshot_Query at their defaults.
   function Start_Entity_Discovery
     (Self            : Godot.OpenXRSpatialMarkerTrackingCapability.OpenXRSpatialMarkerTrackingCapability;
      Spatial_Context : Godot.RID;
      Component_Data  : Godot.GArray;
      User_Callback   : Godot.Callable := Godot.Empty) return Godot.OpenXRFutureResult.OpenXRFutureResult'Class;

   --  Godot types: Component_Data is Array[OpenXRSpatialComponentData].
   procedure Do_Entity_Update
     (Self                 : Godot.OpenXRSpatialMarkerTrackingCapability.OpenXRSpatialMarkerTrackingCapability;
      Spatial_Context      : Godot.RID;
      Component_Data       : Godot.GArray;
      Next_Snapshot_Create : Godot.OpenXRStructureBase.OpenXRStructureBase'Class;
      Next_Snapshot_Query  : Godot.OpenXRStructureBase.OpenXRStructureBase'Class);

   --  Do_Entity_Update with Next_Snapshot_Create, Next_Snapshot_Query at their defaults.
   procedure Do_Entity_Update
     (Self            : Godot.OpenXRSpatialMarkerTrackingCapability.OpenXRSpatialMarkerTrackingCapability;
      Spatial_Context : Godot.RID;
      Component_Data  : Godot.GArray);

   function Get_Built_In_Tracking_State
     (Self : Godot.OpenXRSpatialMarkerTrackingCapability.OpenXRSpatialMarkerTrackingCapability)
     return Godot.OpenXRSpatialEntityExtension.TrackingState;

   function Start_Built_In_Tracking
     (Self         : Godot.OpenXRSpatialMarkerTrackingCapability.OpenXRSpatialMarkerTrackingCapability;
      Marker_Types : Godot.OpenXRSpatialMarkerTrackingCapability.MarkerTypeFlags) return Boolean;

   procedure Stop_Built_In_Tracking
     (Self           : Godot.OpenXRSpatialMarkerTrackingCapability.OpenXRSpatialMarkerTrackingCapability;
      Clear_Trackers : Boolean := True);

   --  Make Extended, an Ada type derived from OpenXRSpatialMarkerTrackingCapability, a new Godot class named
   --  Name. Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out
   --  the others. Instantiate at library level, and call Register when your library initializes at the Scene
   --  level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRSpatialMarkerTrackingCapability.OpenXRSpatialMarkerTrackingCapability
        with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Get_Requested_Extensions :
        access function
          (Self       : in out Extended;
           Xr_Version : Interfaces.Unsigned_64)
          return Godot.Dictionary := null;
      Set_System_Properties_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_Instance_Create_Info_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Xr_Version   : Interfaces.Unsigned_64;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_Session_Create_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_Swapchain_Create_Info_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_Hand_Joint_Locations_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Hand_Index   : Integer;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_Projection_Views_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           View_Index   : Integer;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_Frame_Wait_Info_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_Frame_End_Info_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_Projection_Layer_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_View_Locate_Info_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_Spatial_Container_Views_Locate_Info_And_Get_Next_Pointer :
        access function
          (Self              : in out Extended;
           Spatial_Container : Godot.RID;
           Next_Pointer      : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_Reference_Space_Create_Info_And_Get_Next_Pointer :
        access function
          (Self                 : in out Extended;
           Reference_Space_Type : Integer;
           Next_Pointer         : System.Address)
          return Interfaces.Unsigned_64 := null;
      Set_Spatial_Container_Create_Info_And_Get_Next_Pointer :
        access function
          (Self              : in out Extended;
           Spatial_Container : Godot.RID;
           Next_Pointer      : System.Address)
          return Interfaces.Unsigned_64 := null;
      Prepare_View_Configuration :
        access procedure
          (Self       : in out Extended;
           View_Count : Integer) := null;
      Set_View_Configuration_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           View         : Interfaces.Unsigned_32;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      Print_View_Configuration_Info :
        access procedure
          (Self : in out Extended;
           View : Integer) := null;
      Get_Composition_Layer_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Composition_Layer :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_64 := null;
      Get_Composition_Layer_Order :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := null;
      Get_Suggested_Tracker_Names :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      On_Register_Metadata :
        access procedure
          (Self                         : in out Extended;
           Interaction_Profile_Metadata :
               Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata'Class) := null;
      On_Before_Instance_Created :
        access procedure
          (Self : in out Extended) := null;
      On_Instance_Created :
        access procedure
          (Self     : in out Extended;
           Instance : Interfaces.Unsigned_64) := null;
      On_Instance_Destroyed :
        access procedure
          (Self : in out Extended) := null;
      On_Session_Created :
        access procedure
          (Self    : in out Extended;
           Session : Interfaces.Unsigned_64) := null;
      On_Process :
        access procedure
          (Self : in out Extended) := null;
      On_Sync_Actions :
        access procedure
          (Self : in out Extended) := null;
      On_Pre_Render :
        access procedure
          (Self : in out Extended) := null;
      On_Main_Swapchains_Created :
        access procedure
          (Self : in out Extended) := null;
      On_Pre_Draw_Viewport :
        access procedure
          (Self     : in out Extended;
           Viewport : Godot.RID) := null;
      On_Post_Draw_Viewport :
        access procedure
          (Self     : in out Extended;
           Viewport : Godot.RID) := null;
      On_Session_Destroyed :
        access procedure
          (Self : in out Extended) := null;
      On_State_Idle :
        access procedure
          (Self : in out Extended) := null;
      On_State_Ready :
        access procedure
          (Self : in out Extended) := null;
      On_State_Synchronized :
        access procedure
          (Self : in out Extended) := null;
      On_State_Visible :
        access procedure
          (Self : in out Extended) := null;
      On_State_Focused :
        access procedure
          (Self : in out Extended) := null;
      On_State_Stopping :
        access procedure
          (Self : in out Extended) := null;
      On_State_Loss_Pending :
        access procedure
          (Self : in out Extended) := null;
      On_State_Exiting :
        access procedure
          (Self : in out Extended) := null;
      On_Event_Polled :
        access function
          (Self  : in out Extended;
           Event : System.Address)
          return Boolean := null;
      Set_Viewport_Composition_Layer_And_Get_Next_Pointer :
        access function
          (Self            : in out Extended;
           Layer           : System.Address;
           Property_Values : Godot.Dictionary;
           Next_Pointer    : System.Address)
          return Interfaces.Unsigned_64 := null;
      Get_Viewport_Composition_Layer_Extension_Properties :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Get_Viewport_Composition_Layer_Extension_Property_Defaults :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      On_Viewport_Composition_Layer_Destroyed :
        access procedure
          (Self  : in out Extended;
           Layer : System.Address) := null;
      Set_Android_Surface_Swapchain_Create_Info_And_Get_Next_Pointer :
        access function
          (Self            : in out Extended;
           Property_Values : Godot.Dictionary;
           Next_Pointer    : System.Address)
          return Interfaces.Unsigned_64 := null;
      Get_Camera_Projections :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName;
           Aspect       : Long_Float;
           Z_Near       : Long_Float;
           Z_Far        : Long_Float)
          return Godot.GArray := null;
      Get_Camera_Offsets :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName)
          return Godot.GArray := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "OpenXRSpatialMarkerTrackingCapability", Runs_In_Editor,
        Notification);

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
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.OpenXRSpatialMarkerTrackingCapability;
