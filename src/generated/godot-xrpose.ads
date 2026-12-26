--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.XRPose is

   type XRPose is new Godot.RefCounted.RefCounted with null record;

   type TrackingConfidence is
     (XR_TRACKING_CONFIDENCE_NONE,
      XR_TRACKING_CONFIDENCE_LOW,
      XR_TRACKING_CONFIDENCE_HIGH);
   for TrackingConfidence use
     (XR_TRACKING_CONFIDENCE_NONE => 0,
      XR_TRACKING_CONFIDENCE_LOW => 1,
      XR_TRACKING_CONFIDENCE_HIGH => 2);
   for TrackingConfidence'Size use 64;

   --  A new XRPose, like XRPose.new () in GDScript.
   function Create return XRPose'Class;

   procedure Set_Has_Tracking_Data (Self : Godot.XRPose.XRPose; Has_Tracking_Data : Boolean);

   function Get_Has_Tracking_Data (Self : Godot.XRPose.XRPose) return Boolean;

   procedure Set_Name (Self : Godot.XRPose.XRPose; Name : Godot.StringName);

   function Get_Name (Self : Godot.XRPose.XRPose) return Godot.StringName;

   procedure Set_Transform (Self : Godot.XRPose.XRPose; Transform : Godot.Transform3D);

   function Get_Transform (Self : Godot.XRPose.XRPose) return Godot.Transform3D;

   function Get_Adjusted_Transform (Self : Godot.XRPose.XRPose) return Godot.Transform3D;

   procedure Set_Linear_Velocity (Self : Godot.XRPose.XRPose; Velocity : Godot.Vector3);

   function Get_Linear_Velocity (Self : Godot.XRPose.XRPose) return Godot.Vector3;

   procedure Set_Angular_Velocity (Self : Godot.XRPose.XRPose; Velocity : Godot.Vector3);

   function Get_Angular_Velocity (Self : Godot.XRPose.XRPose) return Godot.Vector3;

   procedure Set_Tracking_Confidence
     (Self                : Godot.XRPose.XRPose;
      Tracking_Confidence : Godot.XRPose.TrackingConfidence);

   function Get_Tracking_Confidence (Self : Godot.XRPose.XRPose) return Godot.XRPose.TrackingConfidence;

   --  Make Extended, an Ada type derived from XRPose, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.XRPose.XRPose with private;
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

end Godot.XRPose;
