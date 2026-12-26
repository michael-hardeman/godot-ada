--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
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

      package Shared is new Godot.Classes (Extended, Name, "XRServer", Runs_In_Editor, Notification);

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

end Godot.XRServer;
