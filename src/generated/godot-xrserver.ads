--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.XRInterface;
limited with Godot.XRTracker;

package Godot.XRServer is

   --  Server for AR and VR features.
   --
   --  The AR/VR server is the heart of our Advanced and Virtual Reality solution and handles all the processing.
   type XRServer is new Godot.Object.Object with null record;

   type TrackerType is
      --  The tracker tracks the position of an XR camera (HMD, external camera, phone camera for phone based
      --  AR).
     (TRACKER_CAMERA,
      --  The tracker tracks the location of a controller.
      TRACKER_CONTROLLER,
      --  The tracker tracks the location of a base station.
      TRACKER_BASESTATION,
      --  The tracker tracks the location and size of an AR anchor.
      TRACKER_ANCHOR,
      --  The tracker tracks the location and joints of a hand.
      TRACKER_HAND,
      --  The tracker tracks the location and joints of a body.
      TRACKER_BODY,
      --  The tracker tracks the expressions of a face.
      TRACKER_FACE,
      --  Used internally to filter trackers of any known type.
      TRACKER_ANY_KNOWN,
      --  Used internally if we haven't set the tracker type yet.
      TRACKER_UNKNOWN,
      --  Used internally to select all trackers.
      TRACKER_ANY);
   for TrackerType use
     (TRACKER_CAMERA => 1,
      TRACKER_CONTROLLER => 2,
      TRACKER_BASESTATION => 4,
      TRACKER_ANCHOR => 8,
      TRACKER_HAND => 16,
      TRACKER_BODY => 32,
      TRACKER_FACE => 64,
      TRACKER_ANY_KNOWN => 127,
      TRACKER_UNKNOWN => 128,
      TRACKER_ANY => 255);
   for TrackerType'Size use 64;
   --  The tracker tracks the location of the player's head. This is usually a location centered between the
   --  player's eyes. Note that for handheld AR devices this can be the current location of the device.
   TRACKER_HEAD : constant TrackerType := TRACKER_CAMERA;

   type RotationMode is
      --  Fully reset the orientation of the HMD. Regardless of what direction the user is looking to in the
      --  real world. The user will look dead ahead in the virtual world.
     (RESET_FULL_ROTATION,
      --  Resets the orientation but keeps the tilt of the device. So if we're looking down, we keep looking
      --  down but heading will be reset.
      RESET_BUT_KEEP_TILT,
      --  Does not reset the orientation of the HMD, only the position of the player gets centered.
      DONT_RESET_ROTATION);
   for RotationMode use
     (RESET_FULL_ROTATION => 0,
      RESET_BUT_KEEP_TILT => 1,
      DONT_RESET_ROTATION => 2);
   for RotationMode'Size use 64;

   --  The engine's one instance of this class.
   function Singleton return XRServer;

   --  A new XRServer, like XRServer.new () in GDScript.
   function Create return XRServer'Class;

   --  The scale of the game world compared to the real world. By default, most AR/VR platforms assume that 1
   --  game unit corresponds to 1 real world meter.
   function Get_World_Scale (Self : Godot.XRServer.XRServer) return Long_Float;

   --  The scale of the game world compared to the real world. By default, most AR/VR platforms assume that 1
   --  game unit corresponds to 1 real world meter.
   procedure Set_World_Scale (Self : Godot.XRServer.XRServer; Scale : Long_Float);

   --  The current origin of our tracking space in the virtual world. This is used by the renderer to properly
   --  position the camera with new tracking data.
   --  Note: This property is managed by the current XROrigin3D node. It is exposed for access from GDExtensions.
   function Get_World_Origin (Self : Godot.XRServer.XRServer) return Godot.Transform3D;

   --  The current origin of our tracking space in the virtual world. This is used by the renderer to properly
   --  position the camera with new tracking data.
   --  Note: This property is managed by the current XROrigin3D node. It is exposed for access from GDExtensions.
   procedure Set_World_Origin (Self : Godot.XRServer.XRServer; World_Origin : Godot.Transform3D);

   --  Returns the reference frame transform. Mostly used internally and exposed for GDExtension build
   --  interfaces.
   function Get_Reference_Frame (Self : Godot.XRServer.XRServer) return Godot.Transform3D;

   --  Clears the reference frame that was set by previous calls to Center_On_Hmd.
   procedure Clear_Reference_Frame (Self : Godot.XRServer.XRServer);

   --  This is an important function to understand correctly. AR and VR platforms all handle positioning slightly
   --  differently.
   --  For platforms that do not offer spatial tracking, our origin point (0, 0, 0) is the location of our HMD,
   --  but you have little control over the direction the player is facing in the real world.
   --  For platforms that do offer spatial tracking, our origin point depends very much on the system. For
   --  OpenVR, our origin point is usually the center of the tracking space, on the ground. For other platforms,
   --  it's often the location of the tracking camera.
   --  This method allows you to center your tracker on the location of the HMD. It will take the current
   --  location of the HMD and use that to adjust all your tracking data; in essence, realigning the real world
   --  to your player's current position in the game world.
   --  For this method to produce usable results, tracking information must be available. This often takes a few
   --  frames after starting your game.
   --  You should call this method after a few seconds have passed. For example, when the user requests a
   --  realignment of the display holding a designated button on a controller for a short period of time, or when
   --  implementing a teleport mechanism.
   procedure Center_On_Hmd
     (Self          : Godot.XRServer.XRServer;
      Rotation_Mode : Godot.XRServer.RotationMode;
      Keep_Height   : Boolean);

   --  Returns the primary interface's transformation.
   function Get_Hmd_Transform (Self : Godot.XRServer.XRServer) return Godot.Transform3D;

   --  If set to true, the scene will be rendered as if the camera is locked to the XROrigin3D.
   --  Note: This doesn't provide a very comfortable experience for users. This setting exists for doing
   --  benchmarking or automated testing, where you want to control what is rendered via code.
   procedure Set_Camera_Locked_To_Origin (Self : Godot.XRServer.XRServer; Enabled : Boolean);

   --  If set to true, the scene will be rendered as if the camera is locked to the XROrigin3D.
   --  Note: This doesn't provide a very comfortable experience for users. This setting exists for doing
   --  benchmarking or automated testing, where you want to control what is rendered via code.
   function Is_Camera_Locked_To_Origin (Self : Godot.XRServer.XRServer) return Boolean;

   --  Registers an XRInterface object.
   procedure Add_Interface (Self : Godot.XRServer.XRServer; Interface_Value : Godot.XRInterface.XRInterface'Class);

   --  Returns the number of interfaces currently registered with the AR/VR server. If your project supports
   --  multiple AR/VR platforms, you can look through the available interface, and either present the user with a
   --  selection or simply try to initialize each interface and use the first one that returns true.
   function Get_Interface_Count (Self : Godot.XRServer.XRServer) return Integer;

   --  Removes this Interface_Value.
   procedure Remove_Interface (Self : Godot.XRServer.XRServer; Interface_Value : Godot.XRInterface.XRInterface'Class);

   --  Returns the interface registered at the given Idx index in the list of interfaces.
   function Get_Interface (Self : Godot.XRServer.XRServer; Idx : Integer) return Godot.XRInterface.XRInterface'Class;

   --  Returns a list of available interfaces the ID and name of each interface.
   --  Godot types: the result is Array[Dictionary].
   function Get_Interfaces (Self : Godot.XRServer.XRServer) return Godot.GArray;

   --  Finds an interface by its Name. For example, if your project uses capabilities of an AR/VR platform, you
   --  can find the interface for that platform by name and initialize it.
   function Find_Interface
     (Self : Godot.XRServer.XRServer;
      Name : Godot.GString) return Godot.XRInterface.XRInterface'Class;

   --  Registers a new XRTracker that tracks a physical object.
   procedure Add_Tracker (Self : Godot.XRServer.XRServer; Tracker : Godot.XRTracker.XRTracker'Class);

   --  Removes this Tracker.
   procedure Remove_Tracker (Self : Godot.XRServer.XRServer; Tracker : Godot.XRTracker.XRTracker'Class);

   --  Returns a dictionary of trackers for Tracker_Types.
   function Get_Trackers (Self : Godot.XRServer.XRServer; Tracker_Types : Integer) return Godot.Dictionary;

   --  Returns the positional tracker with the given Tracker_Name.
   function Get_Tracker
     (Self         : Godot.XRServer.XRServer;
      Tracker_Name : Godot.StringName) return Godot.XRTracker.XRTracker'Class;

   --  Gets an array of projection matrices for each view for tracker Tracker_Name. Tracker_Name must refer to an
   --  XRPositionalTracker used as a camera.
   --  Will check our primary interface first, then check each active interface. Returns empty if no interfaces
   --  manage this tracker.
   --  Godot types: the result is Array[Projection].
   function Get_Camera_Projections
     (Self         : Godot.XRServer.XRServer;
      Tracker_Name : Godot.StringName;
      Aspect       : Long_Float;
      Near         : Long_Float;
      Far          : Long_Float) return Godot.GArray;

   --  Gets an array of offset transforms for each view for tracker Tracker_Name. Tracker_Name must refer to an
   --  XRPositionalTracker used as a camera.
   --  Will check our primary interface first, then check each active interface. Returns empty if no interfaces
   --  manage this tracker.
   --  Godot types: the result is Array[Transform3D].
   function Get_Camera_Offsets (Self : Godot.XRServer.XRServer; Tracker_Name : Godot.StringName) return Godot.GArray;

   --  The primary XRInterface currently bound to the XRServer.
   function Get_Primary_Interface (Self : Godot.XRServer.XRServer) return Godot.XRInterface.XRInterface'Class;

   --  The primary XRInterface currently bound to the XRServer.
   procedure Set_Primary_Interface
     (Self            : Godot.XRServer.XRServer;
      Interface_Value : Godot.XRInterface.XRInterface'Class);

   --  The methods above, called on the Singleton.
   function Get_World_Scale return Long_Float;
   procedure Set_World_Scale (Scale : Long_Float);
   function Get_World_Origin return Godot.Transform3D;
   procedure Set_World_Origin (World_Origin : Godot.Transform3D);
   function Get_Reference_Frame return Godot.Transform3D;
   procedure Clear_Reference_Frame;
   procedure Center_On_Hmd (Rotation_Mode : Godot.XRServer.RotationMode; Keep_Height : Boolean);
   function Get_Hmd_Transform return Godot.Transform3D;
   procedure Set_Camera_Locked_To_Origin (Enabled : Boolean);
   function Is_Camera_Locked_To_Origin return Boolean;
   procedure Add_Interface (Interface_Value : Godot.XRInterface.XRInterface'Class);
   function Get_Interface_Count return Integer;
   procedure Remove_Interface (Interface_Value : Godot.XRInterface.XRInterface'Class);
   function Get_Interface (Idx : Integer) return Godot.XRInterface.XRInterface'Class;
   function Get_Interfaces return Godot.GArray;
   function Find_Interface (Name : Godot.GString) return Godot.XRInterface.XRInterface'Class;
   procedure Add_Tracker (Tracker : Godot.XRTracker.XRTracker'Class);
   procedure Remove_Tracker (Tracker : Godot.XRTracker.XRTracker'Class);
   function Get_Trackers (Tracker_Types : Integer) return Godot.Dictionary;
   function Get_Tracker (Tracker_Name : Godot.StringName) return Godot.XRTracker.XRTracker'Class;
   function Get_Camera_Projections
     (Tracker_Name : Godot.StringName;
      Aspect       : Long_Float;
      Near         : Long_Float;
      Far          : Long_Float) return Godot.GArray;
   function Get_Camera_Offsets (Tracker_Name : Godot.StringName) return Godot.GArray;
   function Get_Primary_Interface return Godot.XRInterface.XRInterface'Class;
   procedure Set_Primary_Interface (Interface_Value : Godot.XRInterface.XRInterface'Class);

   --  Make Extended, an Ada type derived from XRServer, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.XRServer.XRServer with private;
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
        (Extended, Name, "XRServer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.XRServer;
