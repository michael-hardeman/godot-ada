--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;
with System;
limited with Godot.OpenXRExtensionWrapper;

package Godot.OpenXRAPIExtension is

   --  Makes the OpenXR API available for GDExtension.
   --
   --  OpenXRAPIExtension makes OpenXR available for GDExtension. It provides the OpenXR API to GDExtension
   --  through the Get_Instance_Proc_Addr method, and the OpenXR instance through Get_Instance.
   --  It also provides methods for querying the status of OpenXR initialization, and helper methods for ease of
   --  use of the API with GDExtension.
   type OpenXRAPIExtension is new Godot.RefCounted.RefCounted with null record;

   type OpenXRAlphaBlendModeSupport is
      --  Means that XRInterface.XR_ENV_BLEND_MODE_ALPHA_BLEND isn't supported at all.
     (OPENXR_ALPHA_BLEND_MODE_SUPPORT_NONE,
      --  Means that XRInterface.XR_ENV_BLEND_MODE_ALPHA_BLEND is really supported.
      OPENXR_ALPHA_BLEND_MODE_SUPPORT_REAL,
      --  Means that XRInterface.XR_ENV_BLEND_MODE_ALPHA_BLEND is emulated.
      OPENXR_ALPHA_BLEND_MODE_SUPPORT_EMULATING);
   for OpenXRAlphaBlendModeSupport use
     (OPENXR_ALPHA_BLEND_MODE_SUPPORT_NONE => 0,
      OPENXR_ALPHA_BLEND_MODE_SUPPORT_REAL => 1,
      OPENXR_ALPHA_BLEND_MODE_SUPPORT_EMULATING => 2);
   for OpenXRAlphaBlendModeSupport'Size use 64;

   --  A new OpenXRAPIExtension, like OpenXRAPIExtension.new () in GDScript.
   function Create return OpenXRAPIExtension'Class;

   --  Returns the version of OpenXR that was initialized. Only valid after the OpenXR instance has been created.
   --  See XR_MAKE_VERSION (https://registry.khronos.org/OpenXR/specs/1.1/html/xrspec.html#XR_MAKE_VERSION) for
   --  how the version is calculated.
   function Get_Openxr_Version (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_64;

   --  Returns the XrInstance (https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrInstance.html) created
   --  during the initialization of the OpenXR API.
   function Get_Instance (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_64;

   --  Returns the ID of the system, which is an XrSystemId
   --  (https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrSystemId.html) cast to an integer.
   function Get_System_Id (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_64;

   --  Returns the OpenXR session, which is an XrSession
   --  (https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrSession.html) cast to an integer.
   function Get_Session (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_64;

   --  Creates a Transform3D from an XrPosef
   --  (https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrPosef.html).
   function Transform_From_Pose
     (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Pose : System.Address) return Godot.Transform3D;

   --  Returns true if the provided XrResult
   --  (https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrResult.html) (cast to an integer) is successful.
   --  Otherwise returns false and prints the XrResult
   --  (https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrResult.html) converted to a string, with the
   --  specified additional information.
   function Xr_Result
     (Self         : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Result_Value : Interfaces.Unsigned_64;
      Format       : Godot.GString;
      Args         : Godot.GArray) return Boolean;

   --  Returns true if OpenXR is enabled.
   function Openxr_Is_Enabled (Check_Run_In_Editor : Boolean) return Boolean;

   --  Returns the function pointer of the OpenXR function with the specified name, cast to an integer. If the
   --  function with the given name does not exist, the method returns 0.
   --  Note: openxr/util.h contains utility macros for acquiring OpenXR functions, e.g.
   --  GDEXTENSION_INIT_XR_FUNC_V(xrCreateAction).
   function Get_Instance_Proc_Addr
     (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Name : Godot.GString) return Interfaces.Unsigned_64;

   --  Returns an error string for the given XrResult
   --  (https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrResult.html).
   function Get_Error_String
     (Self         : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Result_Value : Interfaces.Unsigned_64) return Godot.GString;

   --  Returns the name of the specified swapchain format.
   function Get_Swapchain_Format_Name
     (Self             : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Swapchain_Format : Long_Long_Integer) return Godot.GString;

   --  Set the object name of an OpenXR object, used for debug output. Object_Type must be a valid OpenXR
   --  XrObjectType enum and Object_Handle must be a valid OpenXR object handle.
   procedure Set_Object_Name
     (Self          : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Object_Type   : Long_Long_Integer;
      Object_Handle : Interfaces.Unsigned_64;
      Object_Name   : Godot.GString);

   --  Begins a new debug label region, this label will be reported in debug messages for any calls following
   --  this until End_Debug_Label_Region is called. Debug labels can be stacked.
   procedure Begin_Debug_Label_Region
     (Self       : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Label_Name : Godot.GString);

   --  Marks the end of a debug label region. Removes the latest debug label region added by calling
   --  Begin_Debug_Label_Region.
   procedure End_Debug_Label_Region (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension);

   --  Inserts a debug label, this label is reported in any debug message resulting from the OpenXR calls that
   --  follows, until any of Begin_Debug_Label_Region, End_Debug_Label_Region, or Insert_Debug_Label is called.
   procedure Insert_Debug_Label (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension; Label_Name : Godot.GString);

   --  Returns the number of views. It is usually two, one for each eye, but may differ with different view
   --  configurations.
   function Get_View_Count (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_32;

   --  Returns the view count for the primary viewport.
   function Get_Primary_View_Count (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_32;

   --  Returns the view configuration type, which is an XrViewConfigurationType
   --  (https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrViewConfigurationType.html) cast to an integer.
   function Get_View_Configuration (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_64;

   --  Returns true if OpenXR is initialized.
   function Is_Initialized (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Boolean;

   --  Returns true if OpenXR is running (xrBeginSession
   --  (https://registry.khronos.org/OpenXR/specs/1.0/man/html/xrBeginSession.html) was successfully called and
   --  the swapchains were created).
   function Is_Running (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Boolean;

   --  Sets the reference space used by OpenXR to the given XrSpace
   --  (https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrSpace.html) (cast to a void *).
   procedure Set_Custom_Play_Space (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension; Space : System.Address);

   --  Returns the play space, which is an XrSpace
   --  (https://registry.khronos.org/OpenXR/specs/1.0/man/html/XrSpace.html) cast to an integer.
   function Get_Play_Space (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_64;

   --  Returns the predicted display timing for the current frame.
   function Get_Predicted_Display_Time (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Long_Long_Integer;

   --  Returns the predicted display timing for the next frame.
   function Get_Next_Frame_Time (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Long_Long_Integer;

   --  Returns true if OpenXR is initialized for rendering with an XR viewport.
   function Can_Render (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Boolean;

   --  Returns the RID corresponding to an Action of a matching name, optionally limited to a specified action
   --  set.
   function Find_Action
     (Self       : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Name       : Godot.GString;
      Action_Set : Godot.RID) return Godot.RID;

   --  Returns the corresponding XrAction OpenXR handle for the given action RID.
   function Action_Get_Handle
     (Self   : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Action : Godot.RID) return Interfaces.Unsigned_64;

   --  Returns the corresponding XRHandTrackerEXT handle for the given hand index value.
   function Get_Hand_Tracker
     (Self       : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Hand_Index : Integer) return Interfaces.Unsigned_64;

   --  Registers the given extension as a composition layer provider.
   --  Note: This cannot be called after the OpenXR session has started. However, it can be called in
   --  OpenXRExtensionWrapper.On_Session_Created.
   procedure Register_Composition_Layer_Provider
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class);

   --  Unregisters the given extension as a composition layer provider.
   --  Note: This cannot be called while the OpenXR session is still running.
   procedure Unregister_Composition_Layer_Provider
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class);

   --  Registers the given extension as a provider of additional data structures to projections views.
   --  Note: This cannot be called after the OpenXR session has started. However, it can be called in
   --  OpenXRExtensionWrapper.On_Session_Created.
   procedure Register_Projection_Views_Extension
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class);

   --  Unregisters the given extension as a provider of additional data structures to projections views.
   --  Note: This cannot be called while the OpenXR session is still running.
   procedure Unregister_Projection_Views_Extension
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class);

   --  Registers the given extension as modifying frame info via the
   --  OpenXRExtensionWrapper.Set_Frame_Wait_Info_And_Get_Next_Pointer,
   --  OpenXRExtensionWrapper.Set_View_Locate_Info_And_Get_Next_Pointer, or
   --  OpenXRExtensionWrapper.Set_Frame_End_Info_And_Get_Next_Pointer virtual methods.
   --  Note: This cannot be called after the OpenXR session has started. However, it can be called in
   --  OpenXRExtensionWrapper.On_Session_Created.
   procedure Register_Frame_Info_Extension
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class);

   --  Unregisters the given extension as modifying frame info.
   --  Note: This cannot be called while the OpenXR session is still running.
   procedure Unregister_Frame_Info_Extension
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class);

   --  Registers the given extension as modifying XrCompositionLayerProjection via the
   --  OpenXRExtensionWrapper.Set_Projection_Layer_And_Get_Next_Pointer virtual method.
   --  Note: This cannot be called after the OpenXR session has started. However, it can be called in
   --  OpenXRExtensionWrapper.On_Session_Created.
   procedure Register_Projection_Layer_Extension
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class);

   --  Unregisters the given extension as modifying XrCompositionLayerProjection.
   --  Note: This cannot be called while the OpenXR session is still running.
   procedure Unregister_Projection_Layer_Extension
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Extension : Godot.OpenXRExtensionWrapper.OpenXRExtensionWrapper'Class);

   --  Returns the near boundary value of the camera frustum.
   --  Note: This is only accessible in the render thread.
   function Get_Render_State_Z_Near (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Long_Float;

   --  Returns the far boundary value of the camera frustum.
   --  Note: This is only accessible in the render thread.
   function Get_Render_State_Z_Far (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Long_Float;

   --  Sets the render target of the velocity texture.
   procedure Set_Velocity_Texture (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension; Render_Target : Godot.RID);

   --  Sets the render target of the velocity depth texture.
   procedure Set_Velocity_Depth_Texture
     (Self          : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Render_Target : Godot.RID);

   --  Sets the target size of the velocity and velocity depth textures.
   procedure Set_Velocity_Target_Size
     (Self        : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Target_Size : Godot.Vector2i);

   --  Returns an array of supported swapchain formats.
   function Get_Supported_Swapchain_Formats
     (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Godot.PackedInt64Array;

   --  Returns a pointer to a new swapchain created using the provided parameters.
   function Openxr_Swapchain_Create
     (Self             : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Create_Flags     : Interfaces.Unsigned_64;
      Usage_Flags      : Interfaces.Unsigned_64;
      Swapchain_Format : Long_Long_Integer;
      Width            : Interfaces.Unsigned_32;
      Height           : Interfaces.Unsigned_32;
      Sample_Count     : Interfaces.Unsigned_32;
      Array_Size       : Interfaces.Unsigned_32) return Interfaces.Unsigned_64;

   --  Destroys the provided swapchain and frees it from memory.
   procedure Openxr_Swapchain_Free
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Swapchain : Interfaces.Unsigned_64);

   --  Returns the XrSwapchain handle of the provided swapchain.
   function Openxr_Swapchain_Get_Swapchain
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Swapchain : Interfaces.Unsigned_64) return Interfaces.Unsigned_64;

   --  Acquires the image of the provided swapchain.
   procedure Openxr_Swapchain_Acquire
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Swapchain : Interfaces.Unsigned_64);

   --  Returns the RID of the provided swapchain's image.
   function Openxr_Swapchain_Get_Image
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Swapchain : Interfaces.Unsigned_64) return Godot.RID;

   --  Releases the image of the provided swapchain.
   procedure Openxr_Swapchain_Release
     (Self      : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Swapchain : Interfaces.Unsigned_64);

   --  Returns a pointer to the render state's XrCompositionLayerProjection struct.
   --  Note: This method should only be called from the rendering thread.
   function Get_Projection_Layer (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Interfaces.Unsigned_64;

   --  Sets the render region to Render_Region, overriding the normal render target's rect.
   procedure Set_Render_Region (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension; Render_Region : Godot.Rect2i);

   --  If set to true, an OpenXR extension is loaded which is capable of emulating the
   --  XRInterface.XR_ENV_BLEND_MODE_ALPHA_BLEND blend mode.
   procedure Set_Emulate_Environment_Blend_Mode_Alpha_Blend
     (Self    : Godot.OpenXRAPIExtension.OpenXRAPIExtension;
      Enabled : Boolean);

   --  Returns OpenXRAPIExtension.OpenXRAlphaBlendModeSupport denoting if
   --  XRInterface.XR_ENV_BLEND_MODE_ALPHA_BLEND is really supported, emulated or not supported at all.
   function Is_Environment_Blend_Mode_Alpha_Supported
     (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension) return Godot.OpenXRAPIExtension.OpenXRAlphaBlendModeSupport;

   --  Request the recommended resolution from the OpenXR runtime and update the main swapchain size if it has
   --  changed.
   procedure Update_Main_Swapchain_Size (Self : Godot.OpenXRAPIExtension.OpenXRAPIExtension);

   --  Make Extended, an Ada type derived from OpenXRAPIExtension, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRAPIExtension.OpenXRAPIExtension with private;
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
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "OpenXRAPIExtension", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.OpenXRAPIExtension;
