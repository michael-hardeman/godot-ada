--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.XRInterface;
limited with Godot.XRControllerTracker;

package Godot.WebXRInterface is

   type WebXRInterface is new Godot.XRInterface.XRInterface with null record;

   type TargetRayMode is
     (TARGET_RAY_MODE_UNKNOWN,
      TARGET_RAY_MODE_GAZE,
      TARGET_RAY_MODE_TRACKED_POINTER,
      TARGET_RAY_MODE_SCREEN);
   for TargetRayMode use
     (TARGET_RAY_MODE_UNKNOWN => 0,
      TARGET_RAY_MODE_GAZE => 1,
      TARGET_RAY_MODE_TRACKED_POINTER => 2,
      TARGET_RAY_MODE_SCREEN => 3);
   for TargetRayMode'Size use 64;

   procedure Is_Session_Supported (Self : Godot.WebXRInterface.WebXRInterface; Session_Mode : Godot.GString);

   procedure Set_Session_Mode (Self : Godot.WebXRInterface.WebXRInterface; Session_Mode : Godot.GString);

   function Get_Session_Mode (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GString;

   procedure Set_Required_Features (Self : Godot.WebXRInterface.WebXRInterface; Required_Features : Godot.GString);

   function Get_Required_Features (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GString;

   procedure Set_Optional_Features (Self : Godot.WebXRInterface.WebXRInterface; Optional_Features : Godot.GString);

   function Get_Optional_Features (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GString;

   function Get_Reference_Space_Type (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GString;

   function Get_Enabled_Features (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GString;

   procedure Set_Requested_Reference_Space_Types
     (Self                            : Godot.WebXRInterface.WebXRInterface;
      Requested_Reference_Space_Types : Godot.GString);

   function Get_Requested_Reference_Space_Types (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GString;

   procedure Set_Disable_Webxr_Layers (Self : Godot.WebXRInterface.WebXRInterface; Disable : Boolean);

   function Get_Disable_Webxr_Layers (Self : Godot.WebXRInterface.WebXRInterface) return Boolean;

   function Is_Input_Source_Active
     (Self            : Godot.WebXRInterface.WebXRInterface;
      Input_Source_Id : Integer) return Boolean;

   function Get_Input_Source_Tracker
     (Self            : Godot.WebXRInterface.WebXRInterface;
      Input_Source_Id : Integer) return Godot.XRControllerTracker.XRControllerTracker'Class;

   function Get_Input_Source_Target_Ray_Mode
     (Self            : Godot.WebXRInterface.WebXRInterface;
      Input_Source_Id : Integer) return Godot.WebXRInterface.TargetRayMode;

   function Get_Visibility_State (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GString;

   function Get_Display_Refresh_Rate (Self : Godot.WebXRInterface.WebXRInterface) return Float;

   procedure Set_Display_Refresh_Rate (Self : Godot.WebXRInterface.WebXRInterface; Refresh_Rate : Float);

   function Get_Available_Display_Refresh_Rates (Self : Godot.WebXRInterface.WebXRInterface) return Godot.GArray;

   --  Make Extended, an Ada type derived from WebXRInterface, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.WebXRInterface.WebXRInterface with private;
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

end Godot.WebXRInterface;
