--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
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

   function Get_Camera_Projections
     (Self         : Godot.XRServer.XRServer;
      Tracker_Name : Godot.StringName;
      Aspect       : Long_Float;
      Near         : Long_Float;
      Far          : Long_Float) return Godot.GArray;

   function Get_Camera_Offsets (Self : Godot.XRServer.XRServer; Tracker_Name : Godot.StringName) return Godot.GArray;

   function Get_Primary_Interface (Self : Godot.XRServer.XRServer) return Godot.XRInterface.XRInterface'Class;

   procedure Set_Primary_Interface
     (Self            : Godot.XRServer.XRServer;
      Interface_Value : Godot.XRInterface.XRInterface'Class);

   --  Make Extended, an Ada type derived from XRServer, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.XRServer.XRServer with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.XRServer;
