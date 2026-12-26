--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;
limited with Godot.XRInterface;
limited with Godot.XRTracker;

package Godot.XRServer is

   type XRServer is new Godot.Object.Object with null record;

   type TrackerType is
     (TRACKER_CAMERA,
      TRACKER_CONTROLLER,
      TRACKER_BASESTATION,
      TRACKER_ANCHOR,
      TRACKER_HAND,
      TRACKER_BODY,
      TRACKER_FACE,
      TRACKER_ANY_KNOWN,
      TRACKER_UNKNOWN,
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
   TRACKER_HEAD : constant TrackerType := TRACKER_CAMERA;

   type RotationMode is
     (RESET_FULL_ROTATION,
      RESET_BUT_KEEP_TILT,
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

   function Get_World_Scale (Self : Godot.XRServer.XRServer) return Long_Float;

   procedure Set_World_Scale (Self : Godot.XRServer.XRServer; Scale : Long_Float);

   function Get_World_Origin (Self : Godot.XRServer.XRServer) return Godot.Transform3D;

   procedure Set_World_Origin (Self : Godot.XRServer.XRServer; World_Origin : Godot.Transform3D);

   function Get_Reference_Frame (Self : Godot.XRServer.XRServer) return Godot.Transform3D;

   procedure Clear_Reference_Frame (Self : Godot.XRServer.XRServer);

   procedure Center_On_Hmd
     (Self          : Godot.XRServer.XRServer;
      Rotation_Mode : Godot.XRServer.RotationMode;
      Keep_Height   : Boolean);

   function Get_Hmd_Transform (Self : Godot.XRServer.XRServer) return Godot.Transform3D;

   procedure Set_Camera_Locked_To_Origin (Self : Godot.XRServer.XRServer; Enabled : Boolean);

   function Is_Camera_Locked_To_Origin (Self : Godot.XRServer.XRServer) return Boolean;

   procedure Add_Interface (Self : Godot.XRServer.XRServer; Interface_Value : Godot.XRInterface.XRInterface'Class);

   function Get_Interface_Count (Self : Godot.XRServer.XRServer) return Integer;

   procedure Remove_Interface (Self : Godot.XRServer.XRServer; Interface_Value : Godot.XRInterface.XRInterface'Class);

   function Get_Interface (Self : Godot.XRServer.XRServer; Idx : Integer) return Godot.XRInterface.XRInterface'Class;

   --  Godot types: the result is Array[Dictionary].
   function Get_Interfaces (Self : Godot.XRServer.XRServer) return Godot.GArray;

   function Find_Interface
     (Self : Godot.XRServer.XRServer;
      Name : Godot.GString) return Godot.XRInterface.XRInterface'Class;

   procedure Add_Tracker (Self : Godot.XRServer.XRServer; Tracker : Godot.XRTracker.XRTracker'Class);

   procedure Remove_Tracker (Self : Godot.XRServer.XRServer; Tracker : Godot.XRTracker.XRTracker'Class);

   function Get_Trackers (Self : Godot.XRServer.XRServer; Tracker_Types : Integer) return Godot.Dictionary;

   function Get_Tracker
     (Self         : Godot.XRServer.XRServer;
      Tracker_Name : Godot.StringName) return Godot.XRTracker.XRTracker'Class;

   --  Godot types: the result is Array[Projection].
   function Get_Camera_Projections
     (Self         : Godot.XRServer.XRServer;
      Tracker_Name : Godot.StringName;
      Aspect       : Long_Float;
      Near         : Long_Float;
      Far          : Long_Float) return Godot.GArray;

   --  Godot types: the result is Array[Transform3D].
   function Get_Camera_Offsets (Self : Godot.XRServer.XRServer; Tracker_Name : Godot.StringName) return Godot.GArray;

   function Get_Primary_Interface (Self : Godot.XRServer.XRServer) return Godot.XRInterface.XRInterface'Class;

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
   package Extension is

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.XRServer;
