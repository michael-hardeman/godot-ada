--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.XRInterface;
with Interfaces;

package Godot.XRInterfaceExtension is

   --  Base class for XR interface extensions (plugins).
   --
   --  External XR interface plugins should inherit from this class.
   type XRInterfaceExtension is new Godot.XRInterface.XRInterface with null record;

   --  A new XRInterfaceExtension, like XRInterfaceExtension.new () in GDScript.
   function Create return XRInterfaceExtension'Class;

   function Get_Color_Texture (Self : Godot.XRInterfaceExtension.XRInterfaceExtension) return Godot.RID;

   function Get_Depth_Texture (Self : Godot.XRInterfaceExtension.XRInterfaceExtension) return Godot.RID;

   function Get_Velocity_Texture (Self : Godot.XRInterfaceExtension.XRInterfaceExtension) return Godot.RID;

   --  Blits our render results to screen optionally applying lens distortion. This can only be called while
   --  processing _commit_views.
   procedure Add_Blit
     (Self                  : Godot.XRInterfaceExtension.XRInterfaceExtension;
      Render_Target         : Godot.RID;
      Src_Rect              : Godot.Rect2;
      Dst_Rect              : Godot.Rect2i;
      Use_Layer             : Boolean;
      Layer                 : Interfaces.Unsigned_32;
      Apply_Lens_Distortion : Boolean;
      Eye_Center            : Godot.Vector2;
      K_1                   : Long_Float;
      K_2                   : Long_Float;
      Upscale               : Long_Float;
      Aspect_Ratio          : Long_Float);

   --  Returns a valid RID for a texture to which we should render the current frame if supported by the
   --  interface.
   function Get_Render_Target_Texture
     (Self          : Godot.XRInterfaceExtension.XRInterfaceExtension;
      Render_Target : Godot.RID) return Godot.RID;

   --  Make Extended, an Ada type derived from XRInterfaceExtension, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.XRInterfaceExtension.XRInterfaceExtension with private;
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
      --  Returns the name of this interface.
      Get_Name :
        access function
          (Self : in out Extended)
          return Godot.StringName := null;
      --  Returns the capabilities of this interface.
      Get_Capabilities :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32 := null;
      --  Returns true if this interface has been initialized.
      Is_Initialized :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Initializes the interface, returns true on success.
      Initialize :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Uninitialize the interface.
      Uninitialize :
        access procedure
          (Self : in out Extended) := null;
      --  Returns a Dictionary with system information related to this interface.
      Get_System_Info :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      --  Returns true if this interface supports this play area mode.
      Supports_Play_Area_Mode :
        access function
          (Self : in out Extended;
           Mode : Godot.XRInterface.PlayAreaMode)
          return Boolean := null;
      --  Returns the play area mode that sets up our play area.
      Get_Play_Area_Mode :
        access function
          (Self : in out Extended)
          return Godot.XRInterface.PlayAreaMode := null;
      --  Set the play area mode for this interface.
      Set_Play_Area_Mode :
        access function
          (Self : in out Extended;
           Mode : Godot.XRInterface.PlayAreaMode)
          return Boolean := null;
      --  Returns a PackedVector3Array that represents the play areas boundaries (if applicable).
      Get_Play_Area :
        access function
          (Self : in out Extended)
          return Godot.PackedVector3Array := null;
      --  Returns the size of our render target for this interface, this overrides the size of the Viewport
      --  marked as the xr viewport.
      Get_Render_Target_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      --  Returns the number of views this interface requires, 1 for mono, 2 for stereoscopic.
      Get_View_Count :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32 := null;
      --  Returns the Transform3D that positions the XRCamera3D in the world.
      Get_Camera_Transform :
        access function
          (Self : in out Extended)
          return Godot.Transform3D := null;
      --  Gets an array of projection matrices for each view for tracker Tracker_Name. Tracker_Name must refer
      --  to an XRPositionalTracker used as a camera. Returns an empty array if this interface is not
      --  responsible for this tracker.
      Get_Camera_Projections :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName;
           Aspect       : Long_Float;
           Z_Near       : Long_Float;
           Z_Far        : Long_Float)
          return Godot.GArray := null;
      --  Gets an array of offset transforms for each view for tracker Tracker_Name. Tracker_Name must refer
      --  to an XRPositionalTracker used as a camera. Returns an empty array if this interface is not
      --  responsible for this tracker.
      Get_Camera_Offsets :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName)
          return Godot.GArray := null;
      --  Returns a Transform3D for a given view.
      Get_Transform_For_View :
        access function
          (Self          : in out Extended;
           View          : Interfaces.Unsigned_32;
           Cam_Transform : Godot.Transform3D)
          return Godot.Transform3D := null;
      --  Returns the projection matrix for the given view as a PackedFloat64Array.
      Get_Projection_For_View :
        access function
          (Self   : in out Extended;
           View   : Interfaces.Unsigned_32;
           Aspect : Long_Float;
           Z_Near : Long_Float;
           Z_Far  : Long_Float)
          return Godot.PackedFloat64Array := null;
      Get_Vrs_Texture :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  Returns the format of the texture returned by Get_Vrs_Texture.
      Get_Vrs_Texture_Format :
        access function
          (Self : in out Extended)
          return Godot.XRInterface.VRSTextureFormat := null;
      --  Called if this XRInterfaceExtension is active before our physics and game process is called. Most XR
      --  interfaces will update its XRPositionalTrackers at this point in time.
      Process :
        access procedure
          (Self : in out Extended) := null;
      --  Called if this XRInterfaceExtension is active before rendering starts. Most XR interfaces will sync
      --  tracking at this point in time.
      Pre_Render :
        access procedure
          (Self : in out Extended) := null;
      --  Called if this is our primary XRInterfaceExtension before we start processing a Viewport for every
      --  active XR Viewport, returns true if that viewport should be rendered. An XR interface may return
      --  false if the user has taken off their headset and we can pause rendering.
      Pre_Draw_Viewport :
        access function
          (Self          : in out Extended;
           Render_Target : Godot.RID)
          return Boolean := null;
      --  Called after the XR Viewport draw logic has completed.
      Post_Draw_Viewport :
        access procedure
          (Self          : in out Extended;
           Render_Target : Godot.RID;
           Screen_Rect   : Godot.Rect2) := null;
      --  Called if interface is active and queues have been submitted.
      End_Frame :
        access procedure
          (Self : in out Extended) := null;
      --  Returns a PackedStringArray with tracker names configured by this interface. Note that user
      --  configuration can override this list.
      Get_Suggested_Tracker_Names :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Returns a PackedStringArray with pose names configured by this interface. Note that user
      --  configuration can override this list.
      Get_Suggested_Pose_Names :
        access function
          (Self         : in out Extended;
           Tracker_Name : Godot.StringName)
          return Godot.PackedStringArray := null;
      --  Returns the current status of our tracking.
      Get_Tracking_Status :
        access function
          (Self : in out Extended)
          return Godot.XRInterface.TrackingStatus := null;
      --  Triggers a haptic pulse to be emitted on the specified tracker.
      Trigger_Haptic_Pulse :
        access procedure
          (Self         : in out Extended;
           Action_Name  : Godot.GString;
           Tracker_Name : Godot.StringName;
           Frequency    : Long_Float;
           Amplitude    : Long_Float;
           Duration_Sec : Long_Float;
           Delay_Sec    : Long_Float) := null;
      --  Return true if anchor detection is enabled for this interface.
      Get_Anchor_Detection_Is_Enabled :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Enables anchor detection on this interface if supported.
      Set_Anchor_Detection_Is_Enabled :
        access procedure
          (Self    : in out Extended;
           Enabled : Boolean) := null;
      --  Returns the camera feed ID for the CameraFeed registered with the CameraServer that should be
      --  presented as the background on an AR capable device (if applicable).
      Get_Camera_Feed_Id :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Return color texture into which to render (if applicable).
      Get_Color_Texture :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  Return depth texture into which to render (if applicable).
      Get_Depth_Texture :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  Return velocity texture into which to render (if applicable).
      Get_Velocity_Texture :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "XRInterfaceExtension", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.XRInterfaceExtension;
