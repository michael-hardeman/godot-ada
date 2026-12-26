--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
limited with Godot.XRServer;

package Godot.XRTracker is

   type XRTracker is new Godot.RefCounted.RefCounted with null record;

   function Get_Tracker_Type (Self : Godot.XRTracker.XRTracker) return Godot.XRServer.TrackerType;

   procedure Set_Tracker_Type (Self : Godot.XRTracker.XRTracker; Type_Value : Godot.XRServer.TrackerType);

   function Get_Tracker_Name (Self : Godot.XRTracker.XRTracker) return Godot.StringName;

   procedure Set_Tracker_Name (Self : Godot.XRTracker.XRTracker; Name : Godot.StringName);

   function Get_Tracker_Desc (Self : Godot.XRTracker.XRTracker) return Godot.GString;

   procedure Set_Tracker_Desc (Self : Godot.XRTracker.XRTracker; Description : Godot.GString);

   --  Make Extended, an Ada type derived from XRTracker, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.XRTracker.XRTracker with private;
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

end Godot.XRTracker;
