--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
with System;
limited with Godot.OpenXRAPIExtension;
limited with Godot.OpenXRInteractionProfileMetadata;

package Godot.OpenXRExtensionWrapper is

   --  Allows implementing OpenXR extensions with GDExtension.
   --
   --  OpenXRExtensionWrapper allows implementing OpenXR extensions with GDExtension. The extension should be
   --  registered with Register_Extension_Wrapper.
   --  When OpenXRInterface is initialized as the primary interface and any Viewport has Viewport.use_xr set to
   --  true, OpenXR will become involved in Godot's rendering process. If
   --  ProjectSettings.rendering/driver/threads/thread_model is set to "Separate", Godot's renderer will run on
   --  its own thread, and special care must be taken in all OpenXRExtensionWrappers in order to prevent crashes
   --  or unexpected behavior. Some virtual methods will be called on the render thread, and any data they access
   --  should not be directly written to on the main thread. This is to prevent two potential issues:
   --  1. Changes intended for the next frame, taking effect on the current frame. When using the "Separate"
   --  thread model, the main thread will immediately start working on the next frame while the render thread may
   --  still be rendering the current frame. If the main thread changes anything used by the render thread
   --  directly, the change could end up being used one frame earlier than intended.
   --  2. Reading and writing to the same data at the same time from different threads can lead to the render
   --  thread using data in an invalid state.
   --  In most cases, the solution is to use RenderingServer.Call_On_Render_Thread to schedule Callables to write
   --  to any data used on the render thread. When using the "Separate" thread model, these Callables will run
   --  after the renderer finishes the current frame and before it starts rendering the next frame. When not
   --  using this mode, they'll run immediately, so it's recommended to always use
   --  RenderingServer.Call_On_Render_Thread in these cases, which will allow your code to do the right thing
   --  regardless of the thread model.
   --  Any virtual methods that run on the render thread will be noted below.
   type OpenXRExtensionWrapper is new Godot.Object.Object with null record;

   --  A new OpenXRExtensionWrapper, like OpenXRExtensionWrapper.new () in GDScript.
   function Create return OpenXRExtensionWrapper'Class;

   --  Returns the created OpenXRAPIExtension, which can be used to access the OpenXR API.
   function Get_Openxr_Api
     (Self : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper)
     return Godot.OpenXRAPIExtension.OpenXRAPIExtension'Class;

   --  Registers the extension. This should happen at core module initialization level.
   --  Note: This cannot be called once OpenXR has been initialized.
   procedure Register_Extension_Wrapper (Self : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper);

   --  Make Extended, an Ada type derived from OpenXRExtensionWrapper, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper with private;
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
      --  integer:
      --  - If the bool * is a nullptr this extension is mandatory.
      --  - If the bool * points to a boolean, the boolean will be updated to true if the extension is
      --  enabled.
      Get_Requested_Extensions :
        access function
          (Self       : in out Extended;
           Xr_Version : Interfaces.Unsigned_64)
          return Godot.Dictionary := null;
      --  Add additional data structures when querying OpenXR system abilities.
      Set_System_Properties_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Add additional data structures when the OpenXR instance is created. Xr_Version specifies the OpenXR
      --  version we're instantiating.
      Set_Instance_Create_Info_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Xr_Version   : Interfaces.Unsigned_64;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Add additional data structures when the OpenXR session is created.
      Set_Session_Create_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Add additional data structures when creating OpenXR swapchains.
      Set_Swapchain_Create_Info_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Add additional data structures when each hand tracker is created.
      Set_Hand_Joint_Locations_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Hand_Index   : Integer;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Add additional data structures to the projection view of the given View_Index.
      --  Note: This virtual method will be called on the render thread. Additionally, the data it returns
      --  will be used shortly after this method is called, so it needs to remain valid until the next time
      --  On_Pre_Render runs.
      Set_Projection_Views_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           View_Index   : Integer;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Add additional data structures to XrFrameWaitInfo.
      --  This will only be called if the extension previously registered itself with
      --  OpenXRAPIExtension.Register_Frame_Info_Extension.
      --  Note: This virtual method will be called on the render thread.
      Set_Frame_Wait_Info_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Add additional data structures to XrFrameEndInfo.
      --  This will only be called if the extension previously registered itself with
      --  OpenXRAPIExtension.Register_Frame_Info_Extension.
      --  Note: This virtual method will be called on the render thread. Additionally, the data it returns
      --  will be used shortly after this method is called, so it needs to remain valid until the next time
      --  On_Pre_Render runs.
      Set_Frame_End_Info_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Adds additional data structures to XrCompositionLayerProjection.
      --  This will only be called if the extension previously registered itself with
      --  OpenXRAPIExtension.Register_Projection_Layer_Extension.
      Set_Projection_Layer_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Add additional data structures to XrViewLocateInfo.
      --  This will only be called if the extension previously registered itself with
      --  OpenXRAPIExtension.Register_Frame_Info_Extension.
      --  Note: This virtual method will be called on the render thread. Additionally, the data it returns
      --  will be used shortly after this method is called, so it needs to remain valid until the next time
      --  On_Pre_Render runs.
      Set_View_Locate_Info_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Add additional data structures to XrSpatialContainerViewsLocateInfoEXT for the spatial container
      --  specified by Spatial_Container.
      --  This will only be called if the extension previously registered itself with
      --  OpenXRAPIExtension.Register_Frame_Info_Extension.
      --  Note: This virtual method will be called on the render thread. Additionally, the data it returns
      --  will be used shortly after this method is called, so it needs to remain valid until the next time
      --  On_Pre_Render runs.
      Set_Spatial_Container_Views_Locate_Info_And_Get_Next_Pointer :
        access function
          (Self              : in out Extended;
           Spatial_Container : Godot.RID;
           Next_Pointer      : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Add additional data structures to XrReferenceSpaceCreateInfo.
      Set_Reference_Space_Create_Info_And_Get_Next_Pointer :
        access function
          (Self                 : in out Extended;
           Reference_Space_Type : Integer;
           Next_Pointer         : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Add additional data structures when the spatial container is created.
      Set_Spatial_Container_Create_Info_And_Get_Next_Pointer :
        access function
          (Self              : in out Extended;
           Spatial_Container : Godot.RID;
           Next_Pointer      : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Called before Set_View_Configuration_And_Get_Next_Pointer to allow the extension to reserve data for
      --  the given number of views.
      Prepare_View_Configuration :
        access procedure
          (Self       : in out Extended;
           View_Count : Integer) := null;
      --  Add additional data structures when querying OpenXR view configuration.
      Set_View_Configuration_And_Get_Next_Pointer :
        access function
          (Self         : in out Extended;
           View         : Interfaces.Unsigned_32;
           Next_Pointer : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Called to allow an extension to print additional information about its view configuration, if
      --  applicable. This will only be called if verbose output is enabled.
      Print_View_Configuration_Info :
        access procedure
          (Self : in out Extended;
           View : Integer) := null;
      --  Returns the number of composition layers this extension wrapper provides via Get_Composition_Layer.
      --  This will only be called if the extension previously registered itself with
      --  OpenXRAPIExtension.Register_Composition_Layer_Provider.
      --  Note: This virtual method will be called on the render thread. Additionally, the data it returns
      --  will be used shortly after this method is called, so it needs to remain valid until the next time
      --  On_Pre_Render runs.
      Get_Composition_Layer_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Returns a pointer to an XrCompositionLayerBaseHeader struct to provide the given composition layer.
      --  This will only be called if the extension previously registered itself with
      --  OpenXRAPIExtension.Register_Composition_Layer_Provider.
      --  Note: This virtual method will be called on the render thread. Additionally, the data it returns
      --  will be used shortly after this method is called, so it needs to remain valid until the next time
      --  On_Pre_Render runs.
      Get_Composition_Layer :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_64 := null;
      --  Returns an integer that will be used to sort the given composition layer provided via
      --  Get_Composition_Layer. Lower numbers will move the layer to the front of the list, and higher
      --  numbers to the end. The default projection layer has an order of 0, so layers provided by this
      --  method should probably be above or below (but not exactly) 0.
      --  This will only be called if the extension previously registered itself with
      --  OpenXRAPIExtension.Register_Composition_Layer_Provider.
      --  Note: This virtual method will be called on the render thread. Additionally, the data it returns
      --  will be used shortly after this method is called, so it needs to remain valid until the next time
      --  On_Pre_Render runs.
      Get_Composition_Layer_Order :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := null;
      --  Returns a PackedStringArray of positional tracker names that are used within the extension wrapper.
      Get_Suggested_Tracker_Names :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Allows extensions to register additional controller metadata. This function is called even when the
      --  OpenXR API is not constructed as the metadata needs to be available to the editor.
      --  Extensions should also provide metadata regardless of whether they are supported on the host system.
      --  The controller data is used to setup action maps for users who may have access to the relevant
      --  hardware.
      On_Register_Metadata :
        access procedure
          (Self                         : in out Extended;
           Interaction_Profile_Metadata :
               Godot.OpenXRInteractionProfileMetadata.OpenXRInteractionProfileMetadata'Class) := null;
      --  Called before the OpenXR instance is created.
      --  Note: This virtual method will be called on the main thread, however, it will be called before
      --  OpenXR becomes involved in rendering, so it is safe to write to data that will be used by the render
      --  thread.
      On_Before_Instance_Created :
        access procedure
          (Self : in out Extended) := null;
      --  Called right after the OpenXR instance is created.
      --  Note: This virtual method will be called on the main thread, however, it will be called before
      --  OpenXR becomes involved in rendering, so it is safe to write to data that will be used by the render
      --  thread.
      On_Instance_Created :
        access procedure
          (Self     : in out Extended;
           Instance : Interfaces.Unsigned_64) := null;
      --  Called right before the OpenXR instance is destroyed.
      --  Note: This virtual method will be called on the main thread, however, it will be called after OpenXR
      --  is done being involved in rendering, so it is safe to write to data that was used by the render
      --  thread.
      On_Instance_Destroyed :
        access procedure
          (Self : in out Extended) := null;
      --  Called right after the OpenXR session is created.
      --  Note: This virtual method will be called on the main thread, however, it will be called before
      --  OpenXR becomes involved in rendering, so it is safe to write to data that will be used by the render
      --  thread.
      On_Session_Created :
        access procedure
          (Self    : in out Extended;
           Session : Interfaces.Unsigned_64) := null;
      --  Called as part of the OpenXR process handling. This happens right before general and physics
      --  processing steps of the main loop. During this step controller data is queried and made available to
      --  game logic.
      On_Process :
        access procedure
          (Self : in out Extended) := null;
      --  Called when OpenXR has performed its action sync.
      On_Sync_Actions :
        access procedure
          (Self : in out Extended) := null;
      --  Called right before the XR viewports begin their rendering step.
      --  Note: This virtual method will be called on the render thread.
      On_Pre_Render :
        access procedure
          (Self : in out Extended) := null;
      --  Called right after the main swapchains are (re)created.
      --  Note: This virtual method will be called on the render thread.
      On_Main_Swapchains_Created :
        access procedure
          (Self : in out Extended) := null;
      --  Called right before the given viewport is rendered.
      --  Note: This virtual method will be called on the render thread.
      On_Pre_Draw_Viewport :
        access procedure
          (Self     : in out Extended;
           Viewport : Godot.RID) := null;
      --  Called right after the given viewport is rendered.
      --  Note: The draw commands might only be queued at this point, not executed.
      --  Note: This virtual method will be called on the render thread.
      On_Post_Draw_Viewport :
        access procedure
          (Self     : in out Extended;
           Viewport : Godot.RID) := null;
      --  Called right before the OpenXR session is destroyed.
      --  Note: This virtual method will be called on the main thread, however, it will be called after OpenXR
      --  is done being involved in rendering, so it is safe to write to data that was used by the render
      --  thread.
      On_Session_Destroyed :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the OpenXR session state is changed to idle.
      On_State_Idle :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the OpenXR session state is changed to ready. This means OpenXR is ready to set up the
      --  session.
      On_State_Ready :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the OpenXR session state is changed to synchronized. OpenXR also returns to this state
      --  when the application loses focus.
      On_State_Synchronized :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the OpenXR session state is changed to visible. This means OpenXR is now ready to
      --  receive frames.
      On_State_Visible :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the OpenXR session state is changed to focused. This state is the active state when the
      --  game runs.
      On_State_Focused :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the OpenXR session state is changed to stopping.
      On_State_Stopping :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the OpenXR session state is changed to loss pending.
      On_State_Loss_Pending :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the OpenXR session state is changed to exiting.
      On_State_Exiting :
        access procedure
          (Self : in out Extended) := null;
      --  Called when there is an OpenXR event to process. When implementing, return true if the event was
      --  handled, return false otherwise.
      On_Event_Polled :
        access function
          (Self  : in out Extended;
           Event : System.Address)
          return Boolean := null;
      --  Add additional data structures to composition layers created by OpenXRCompositionLayer.
      --  Property_Values contains the values of the properties returned by
      --  Get_Viewport_Composition_Layer_Extension_Properties.
      --  Layer is a pointer to an XrCompositionLayerBaseHeader struct.
      --  Note: This virtual method will be called on the render thread. Additionally, the data it returns
      --  will be used shortly after this method is called, so it needs to remain valid until the next time
      --  On_Pre_Render runs.
      Set_Viewport_Composition_Layer_And_Get_Next_Pointer :
        access function
          (Self            : in out Extended;
           Layer           : System.Address;
           Property_Values : Godot.Dictionary;
           Next_Pointer    : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Gets an array of Dictionarys that represent properties, just like Object.Get_Property_List, that
      --  will be added to OpenXRCompositionLayer nodes.
      --  Note: This virtual method will be called on the render thread.
      Get_Viewport_Composition_Layer_Extension_Properties :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      --  Gets a Dictionary containing the default values for the properties returned by
      --  Get_Viewport_Composition_Layer_Extension_Properties.
      Get_Viewport_Composition_Layer_Extension_Property_Defaults :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      --  Called when a composition layer created via OpenXRCompositionLayer is destroyed.
      --  Layer is a pointer to an XrCompositionLayerBaseHeader struct.
      On_Viewport_Composition_Layer_Destroyed :
        access procedure
          (Self  : in out Extended;
           Layer : System.Address) := null;
      --  Add additional data structures to Android surface swapchains created by OpenXRCompositionLayer.
      --  Property_Values contains the values of the properties returned by
      --  Get_Viewport_Composition_Layer_Extension_Properties.
      --  Note: This virtual method will be called on the render thread.
      Set_Android_Surface_Swapchain_Create_Info_And_Get_Next_Pointer :
        access function
          (Self            : in out Extended;
           Property_Values : Godot.Dictionary;
           Next_Pointer    : System.Address)
          return Interfaces.Unsigned_64 := null;
      --  Returns an array of projections for each view rendered for the given camera, if this camera is
      --  handled by this extension. Tracker_Name refers to the camera tracker for which we're retrieving
      --  this.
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
      Get_Camera_Offsets :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName)
          return Godot.GArray := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "OpenXRExtensionWrapper", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.OpenXRExtensionWrapper;
