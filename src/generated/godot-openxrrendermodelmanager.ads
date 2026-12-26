--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node3D;
limited with Godot.InputEvent;

package Godot.OpenXRRenderModelManager is

   type OpenXRRenderModelManager is new Godot.Node3D.Node3D with null record;

   type RenderModelTracker is
     (RENDER_MODEL_TRACKER_ANY,
      RENDER_MODEL_TRACKER_NONE_SET,
      RENDER_MODEL_TRACKER_LEFT_HAND,
      RENDER_MODEL_TRACKER_RIGHT_HAND);
   for RenderModelTracker use
     (RENDER_MODEL_TRACKER_ANY => 0,
      RENDER_MODEL_TRACKER_NONE_SET => 1,
      RENDER_MODEL_TRACKER_LEFT_HAND => 2,
      RENDER_MODEL_TRACKER_RIGHT_HAND => 3);
   for RenderModelTracker'Size use 64;

   --  A new OpenXRRenderModelManager, like OpenXRRenderModelManager.new () in GDScript.
   function Create return OpenXRRenderModelManager'Class;

   function Get_Tracker
     (Self : Godot.OpenXRRenderModelManager.OpenXRRenderModelManager)
     return Godot.OpenXRRenderModelManager.RenderModelTracker;

   procedure Set_Tracker
     (Self    : Godot.OpenXRRenderModelManager.OpenXRRenderModelManager;
      Tracker : Godot.OpenXRRenderModelManager.RenderModelTracker);

   function Get_Make_Local_To_Pose
     (Self : Godot.OpenXRRenderModelManager.OpenXRRenderModelManager) return Godot.GString;

   procedure Set_Make_Local_To_Pose
     (Self               : Godot.OpenXRRenderModelManager.OpenXRRenderModelManager;
      Make_Local_To_Pose : Godot.GString);

   --  Make Extended, an Ada type derived from OpenXRRenderModelManager, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRRenderModelManager.OpenXRRenderModelManager with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.OpenXRRenderModelManager;
