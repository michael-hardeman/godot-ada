--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorPlugin;
with Godot.Object;
limited with Godot.Camera3D;
limited with Godot.ConfigFile;
limited with Godot.Control;
limited with Godot.GridMap;
limited with Godot.InputEvent;
limited with Godot.Texture2D;

package Godot.GridMapEditorPlugin is

   type GridMapEditorPlugin is new Godot.EditorPlugin.EditorPlugin with null record;

   --  A new GridMapEditorPlugin, like GridMapEditorPlugin.new () in GDScript.
   function Create return GridMapEditorPlugin'Class;

   function Get_Current_Grid_Map
     (Self : Godot.GridMapEditorPlugin.GridMapEditorPlugin) return Godot.GridMap.GridMap'Class;

   procedure Set_Selection
     (Self        : Godot.GridMapEditorPlugin.GridMapEditorPlugin;
      Begin_Value : Godot.Vector3i;
      End_Value   : Godot.Vector3i);

   procedure Clear_Selection (Self : Godot.GridMapEditorPlugin.GridMapEditorPlugin);

   function Get_Selection (Self : Godot.GridMapEditorPlugin.GridMapEditorPlugin) return Godot.AABB;

   function Has_Selection (Self : Godot.GridMapEditorPlugin.GridMapEditorPlugin) return Boolean;

   function Get_Selected_Cells (Self : Godot.GridMapEditorPlugin.GridMapEditorPlugin) return Godot.GArray;

   procedure Set_Selected_Palette_Item (Self : Godot.GridMapEditorPlugin.GridMapEditorPlugin; Item : Integer);

   function Get_Selected_Palette_Item (Self : Godot.GridMapEditorPlugin.GridMapEditorPlugin) return Integer;

   --  Make Extended, an Ada type derived from GridMapEditorPlugin, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GridMapEditorPlugin.GridMapEditorPlugin with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Forward_Canvas_Gui_Input :
        access function
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class)
          return Boolean := null;
      Forward_Canvas_Draw_Over_Viewport :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := null;
      Forward_Canvas_Force_Draw_Over_Viewport :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := null;
      Forward_3d_Gui_Input :
        access function
          (Self            : in out Extended;
           Viewport_Camera : Godot.Camera3D.Camera3D'Class;
           Event           : Godot.InputEvent.InputEvent'Class)
          return Integer := null;
      Forward_3d_Draw_Over_Viewport :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := null;
      Forward_3d_Force_Draw_Over_Viewport :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := null;
      Get_Plugin_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Plugin_Icon :
        access function
          (Self : in out Extended)
          return Godot.Texture2D.Texture2D'Class := null;
      Has_Main_Screen :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Make_Visible :
        access procedure
          (Self    : in out Extended;
           Visible : Boolean) := null;
      Edit :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class) := null;
      Handles :
        access function
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class)
          return Boolean := null;
      Get_State :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      Set_State :
        access procedure
          (Self  : in out Extended;
           State : Godot.Dictionary) := null;
      Clear :
        access procedure
          (Self : in out Extended) := null;
      Get_Unsaved_Status :
        access function
          (Self      : in out Extended;
           For_Scene : Godot.GString)
          return Godot.GString := null;
      Save_External_Data :
        access procedure
          (Self : in out Extended) := null;
      Apply_Changes :
        access procedure
          (Self : in out Extended) := null;
      Get_Breakpoints :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Set_Window_Layout :
        access procedure
          (Self          : in out Extended;
           Configuration : Godot.ConfigFile.ConfigFile'Class) := null;
      Get_Window_Layout :
        access procedure
          (Self          : in out Extended;
           Configuration : Godot.ConfigFile.ConfigFile'Class) := null;
      Build :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Run_Scene :
        access function
          (Self  : in out Extended;
           Scene : Godot.GString;
           Args  : Godot.PackedStringArray)
          return Godot.PackedStringArray := null;
      Enable_Plugin :
        access procedure
          (Self : in out Extended) := null;
      Disable_Plugin :
        access procedure
          (Self : in out Extended) := null;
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

end Godot.GridMapEditorPlugin;
