--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Camera3D;
with Godot.ConfigFile;
with Godot.Control;
with Godot.EditorPlugin;
with Godot.InputEvent;
with Godot.Object;
with Godot.Texture2D;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EditorPlugin.
package Godot.Virtuals.EditorPlugin is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access function
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class)
          return Boolean;
   procedure Forward_Canvas_Gui_Input (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class);
   procedure Forward_Canvas_Draw_Over_Viewport (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class);
   procedure Forward_Canvas_Force_Draw_Over_Viewport (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access function
          (Self            : in out Extended;
           Viewport_Camera : Godot.Camera3D.Camera3D'Class;
           Event           : Godot.InputEvent.InputEvent'Class)
          return Integer;
   procedure Forward_3d_Gui_Input (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class);
   procedure Forward_3d_Draw_Over_Viewport (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class);
   procedure Forward_3d_Force_Draw_Over_Viewport (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Plugin_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Texture2D.Texture2D'Class;
   procedure Get_Plugin_Icon (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Has_Main_Screen (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Visible : Boolean);
   procedure Make_Visible (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class);
   procedure Edit (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access function
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class)
          return Boolean;
   procedure Handles (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Dictionary;
   procedure Get_State (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           State : Godot.Dictionary);
   procedure Set_State (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Clear (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access function
          (Self      : in out Extended;
           For_Scene : Godot.GString)
          return Godot.GString;
   procedure Get_Unsaved_Status (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Save_External_Data (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Apply_Changes (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray;
   procedure Get_Breakpoints (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access procedure
          (Self          : in out Extended;
           Configuration : Godot.ConfigFile.ConfigFile'Class);
   procedure Set_Window_Layout (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access procedure
          (Self          : in out Extended;
           Configuration : Godot.ConfigFile.ConfigFile'Class);
   procedure Get_Window_Layout (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Build (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access function
          (Self  : in out Extended;
           Scene : Godot.GString;
           Args  : Godot.PackedStringArray)
          return Godot.PackedStringArray;
   procedure Run_Scene (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Enable_Plugin (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorPlugin.EditorPlugin with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Disable_Plugin (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorPlugin;
