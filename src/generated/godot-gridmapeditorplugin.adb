--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Camera3D;
with Godot.ConfigFile;
with Godot.Control;
with Godot.GridMap;
with Godot.InputEvent;
with Godot.Runtime;
with Godot.Texture2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.EditorPlugin;
with Godot.Virtuals.Node;

package body Godot.GridMapEditorPlugin is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GridMapEditorPlugin.GridMapEditorPlugin do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GridMapEditorPlugin'Class is
   begin
      return GridMapEditorPlugin'Class (Runtime.Construct_Object ("GridMapEditorPlugin", GridMapEditorPlugin'Tag));
   end Create;

   Get_Current_Grid_Map_Bind : Runtime.Method_Cache;

   function Get_Current_Grid_Map
     (Self : Godot.GridMapEditorPlugin.GridMapEditorPlugin) return Godot.GridMap.GridMap'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Current_Grid_Map_Bind, "GridMapEditorPlugin", "get_current_grid_map", 1184264483,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GridMap.GridMap'Class (Runtime.Wrap (Result, Godot.GridMap.GridMap'Tag, Owned => False));
   end Get_Current_Grid_Map;

   Set_Selection_Bind : Runtime.Method_Cache;

   procedure Set_Selection
     (Self        : Godot.GridMapEditorPlugin.GridMapEditorPlugin;
      Begin_Value : Godot.Vector3i;
      End_Value   : Godot.Vector3i) is
      Begin_Value_Argument : aliased constant Godot.Vector3i := Begin_Value;
      End_Value_Argument : aliased constant Godot.Vector3i := End_Value;
   begin
      Runtime.Call (Set_Selection_Bind, "GridMapEditorPlugin", "set_selection", 3659408297,
         Runtime.Not_Null (Godot.Handle (Self)), [Begin_Value_Argument'Address, End_Value_Argument'Address],
         System.Null_Address);
   end Set_Selection;

   Clear_Selection_Bind : Runtime.Method_Cache;

   procedure Clear_Selection (Self : Godot.GridMapEditorPlugin.GridMapEditorPlugin) is
   begin
      Runtime.Call (Clear_Selection_Bind, "GridMapEditorPlugin", "clear_selection", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Selection;

   Get_Selection_Bind : Runtime.Method_Cache;

   function Get_Selection (Self : Godot.GridMapEditorPlugin.GridMapEditorPlugin) return Godot.AABB is
      Result : aliased Godot.AABB;
   begin
      Runtime.Call (Get_Selection_Bind, "GridMapEditorPlugin", "get_selection", 1068685055,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Selection;

   Has_Selection_Bind : Runtime.Method_Cache;

   function Has_Selection (Self : Godot.GridMapEditorPlugin.GridMapEditorPlugin) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Selection_Bind, "GridMapEditorPlugin", "has_selection", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Selection;

   Get_Selected_Cells_Bind : Runtime.Method_Cache;

   function Get_Selected_Cells (Self : Godot.GridMapEditorPlugin.GridMapEditorPlugin) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Selected_Cells_Bind, "GridMapEditorPlugin", "get_selected_cells", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Selected_Cells;

   Set_Selected_Palette_Item_Bind : Runtime.Method_Cache;

   procedure Set_Selected_Palette_Item (Self : Godot.GridMapEditorPlugin.GridMapEditorPlugin; Item : Integer) is
      Item_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Item);
   begin
      Runtime.Call (Set_Selected_Palette_Item_Bind, "GridMapEditorPlugin", "set_selected_palette_item", 998575451,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address], System.Null_Address);
   end Set_Selected_Palette_Item;

   Get_Selected_Palette_Item_Bind : Runtime.Method_Cache;

   function Get_Selected_Palette_Item (Self : Godot.GridMapEditorPlugin.GridMapEditorPlugin) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Selected_Palette_Item_Bind, "GridMapEditorPlugin", "get_selected_palette_item", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Selected_Palette_Item;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Forward_Canvas_Gui_Input_Callback :
        access function
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class)
          return Boolean := Forward_Canvas_Gui_Input;
      procedure Forward_Canvas_Gui_Input_Thunk
        is new Godot.Virtuals.EditorPlugin.Forward_Canvas_Gui_Input
          (Extended, Forward_Canvas_Gui_Input_Callback);
      Forward_Canvas_Draw_Over_Viewport_Callback :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := Forward_Canvas_Draw_Over_Viewport;
      procedure Forward_Canvas_Draw_Over_Viewport_Thunk
        is new Godot.Virtuals.EditorPlugin.Forward_Canvas_Draw_Over_Viewport
          (Extended, Forward_Canvas_Draw_Over_Viewport_Callback);
      Forward_Canvas_Force_Draw_Over_Viewport_Callback :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := Forward_Canvas_Force_Draw_Over_Viewport;
      procedure Forward_Canvas_Force_Draw_Over_Viewport_Thunk
        is new Godot.Virtuals.EditorPlugin.Forward_Canvas_Force_Draw_Over_Viewport
          (Extended, Forward_Canvas_Force_Draw_Over_Viewport_Callback);
      Forward_3d_Gui_Input_Callback :
        access function
          (Self            : in out Extended;
           Viewport_Camera : Godot.Camera3D.Camera3D'Class;
           Event           : Godot.InputEvent.InputEvent'Class)
          return Integer := Forward_3d_Gui_Input;
      procedure Forward_3d_Gui_Input_Thunk
        is new Godot.Virtuals.EditorPlugin.Forward_3d_Gui_Input
          (Extended, Forward_3d_Gui_Input_Callback);
      Forward_3d_Draw_Over_Viewport_Callback :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := Forward_3d_Draw_Over_Viewport;
      procedure Forward_3d_Draw_Over_Viewport_Thunk
        is new Godot.Virtuals.EditorPlugin.Forward_3d_Draw_Over_Viewport
          (Extended, Forward_3d_Draw_Over_Viewport_Callback);
      Forward_3d_Force_Draw_Over_Viewport_Callback :
        access procedure
          (Self             : in out Extended;
           Viewport_Control : Godot.Control.Control'Class) := Forward_3d_Force_Draw_Over_Viewport;
      procedure Forward_3d_Force_Draw_Over_Viewport_Thunk
        is new Godot.Virtuals.EditorPlugin.Forward_3d_Force_Draw_Over_Viewport
          (Extended, Forward_3d_Force_Draw_Over_Viewport_Callback);
      Get_Plugin_Name_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Plugin_Name;
      procedure Get_Plugin_Name_Thunk
        is new Godot.Virtuals.EditorPlugin.Get_Plugin_Name
          (Extended, Get_Plugin_Name_Callback);
      Get_Plugin_Icon_Callback :
        access function
          (Self : in out Extended)
          return Godot.Texture2D.Texture2D'Class := Get_Plugin_Icon;
      procedure Get_Plugin_Icon_Thunk
        is new Godot.Virtuals.EditorPlugin.Get_Plugin_Icon
          (Extended, Get_Plugin_Icon_Callback);
      Has_Main_Screen_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Has_Main_Screen;
      procedure Has_Main_Screen_Thunk
        is new Godot.Virtuals.EditorPlugin.Has_Main_Screen
          (Extended, Has_Main_Screen_Callback);
      Make_Visible_Callback :
        access procedure
          (Self    : in out Extended;
           Visible : Boolean) := Make_Visible;
      procedure Make_Visible_Thunk
        is new Godot.Virtuals.EditorPlugin.Make_Visible
          (Extended, Make_Visible_Callback);
      Edit_Callback :
        access procedure
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class) := Edit;
      procedure Edit_Thunk
        is new Godot.Virtuals.EditorPlugin.Edit
          (Extended, Edit_Callback);
      Handles_Callback :
        access function
          (Self         : in out Extended;
           Object_Value : Godot.Object.Object'Class)
          return Boolean := Handles;
      procedure Handles_Thunk
        is new Godot.Virtuals.EditorPlugin.Handles
          (Extended, Handles_Callback);
      Get_State_Callback :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := Get_State;
      procedure Get_State_Thunk
        is new Godot.Virtuals.EditorPlugin.Get_State
          (Extended, Get_State_Callback);
      Set_State_Callback :
        access procedure
          (Self  : in out Extended;
           State : Godot.Dictionary) := Set_State;
      procedure Set_State_Thunk
        is new Godot.Virtuals.EditorPlugin.Set_State
          (Extended, Set_State_Callback);
      Clear_Callback :
        access procedure
          (Self : in out Extended) := Clear;
      procedure Clear_Thunk
        is new Godot.Virtuals.EditorPlugin.Clear
          (Extended, Clear_Callback);
      Get_Unsaved_Status_Callback :
        access function
          (Self      : in out Extended;
           For_Scene : Godot.GString)
          return Godot.GString := Get_Unsaved_Status;
      procedure Get_Unsaved_Status_Thunk
        is new Godot.Virtuals.EditorPlugin.Get_Unsaved_Status
          (Extended, Get_Unsaved_Status_Callback);
      Save_External_Data_Callback :
        access procedure
          (Self : in out Extended) := Save_External_Data;
      procedure Save_External_Data_Thunk
        is new Godot.Virtuals.EditorPlugin.Save_External_Data
          (Extended, Save_External_Data_Callback);
      Apply_Changes_Callback :
        access procedure
          (Self : in out Extended) := Apply_Changes;
      procedure Apply_Changes_Thunk
        is new Godot.Virtuals.EditorPlugin.Apply_Changes
          (Extended, Apply_Changes_Callback);
      Get_Breakpoints_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Breakpoints;
      procedure Get_Breakpoints_Thunk
        is new Godot.Virtuals.EditorPlugin.Get_Breakpoints
          (Extended, Get_Breakpoints_Callback);
      Set_Window_Layout_Callback :
        access procedure
          (Self          : in out Extended;
           Configuration : Godot.ConfigFile.ConfigFile'Class) := Set_Window_Layout;
      procedure Set_Window_Layout_Thunk
        is new Godot.Virtuals.EditorPlugin.Set_Window_Layout
          (Extended, Set_Window_Layout_Callback);
      Get_Window_Layout_Callback :
        access procedure
          (Self          : in out Extended;
           Configuration : Godot.ConfigFile.ConfigFile'Class) := Get_Window_Layout;
      procedure Get_Window_Layout_Thunk
        is new Godot.Virtuals.EditorPlugin.Get_Window_Layout
          (Extended, Get_Window_Layout_Callback);
      Build_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Build;
      procedure Build_Thunk
        is new Godot.Virtuals.EditorPlugin.Build
          (Extended, Build_Callback);
      Run_Scene_Callback :
        access function
          (Self  : in out Extended;
           Scene : Godot.GString;
           Args  : Godot.PackedStringArray)
          return Godot.PackedStringArray := Run_Scene;
      procedure Run_Scene_Thunk
        is new Godot.Virtuals.EditorPlugin.Run_Scene
          (Extended, Run_Scene_Callback);
      Enable_Plugin_Callback :
        access procedure
          (Self : in out Extended) := Enable_Plugin;
      procedure Enable_Plugin_Thunk
        is new Godot.Virtuals.EditorPlugin.Enable_Plugin
          (Extended, Enable_Plugin_Callback);
      Disable_Plugin_Callback :
        access procedure
          (Self : in out Extended) := Disable_Plugin;
      procedure Disable_Plugin_Thunk
        is new Godot.Virtuals.EditorPlugin.Disable_Plugin
          (Extended, Disable_Plugin_Callback);
      Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.Node.Process
          (Extended, Process_Callback);
      Physics_Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.Node.Physics_Process
          (Extended, Physics_Process_Callback);
      Enter_Tree_Callback :
        access procedure
          (Self : in out Extended) := Enter_Tree;
      procedure Enter_Tree_Thunk
        is new Godot.Virtuals.Node.Enter_Tree
          (Extended, Enter_Tree_Callback);
      Exit_Tree_Callback :
        access procedure
          (Self : in out Extended) := Exit_Tree;
      procedure Exit_Tree_Thunk
        is new Godot.Virtuals.Node.Exit_Tree
          (Extended, Exit_Tree_Callback);
      Ready_Callback :
        access procedure
          (Self : in out Extended) := Ready;
      procedure Ready_Thunk
        is new Godot.Virtuals.Node.Ready
          (Extended, Ready_Callback);
      Get_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Configuration_Warnings;
      procedure Get_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Configuration_Warnings
          (Extended, Get_Configuration_Warnings_Callback);
      Get_Accessibility_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Accessibility_Configuration_Warnings;
      procedure Get_Accessibility_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Accessibility_Configuration_Warnings
          (Extended, Get_Accessibility_Configuration_Warnings_Callback);
      Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Input;
      procedure Input_Thunk
        is new Godot.Virtuals.Node.Input
          (Extended, Input_Callback);
      Shortcut_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Shortcut_Input;
      procedure Shortcut_Input_Thunk
        is new Godot.Virtuals.Node.Shortcut_Input
          (Extended, Shortcut_Input_Callback);
      Unhandled_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Input;
      procedure Unhandled_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Input
          (Extended, Unhandled_Input_Callback);
      Unhandled_Key_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Key_Input;
      procedure Unhandled_Key_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Key_Input
          (Extended, Unhandled_Key_Input_Callback);
      Get_Focused_Accessibility_Element_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Focused_Accessibility_Element;
      procedure Get_Focused_Accessibility_Element_Thunk
        is new Godot.Virtuals.Node.Get_Focused_Accessibility_Element
          (Extended, Get_Focused_Accessibility_Element_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "GridMapEditorPlugin", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Forward_Canvas_Gui_Input /= null then
            Registry.Add_Virtual (Class, "_forward_canvas_gui_input",
              Forward_Canvas_Gui_Input_Thunk'Unrestricted_Access);
         end if;
         if Forward_Canvas_Draw_Over_Viewport /= null then
            Registry.Add_Virtual (Class, "_forward_canvas_draw_over_viewport",
              Forward_Canvas_Draw_Over_Viewport_Thunk'Unrestricted_Access);
         end if;
         if Forward_Canvas_Force_Draw_Over_Viewport /= null then
            Registry.Add_Virtual (Class, "_forward_canvas_force_draw_over_viewport",
              Forward_Canvas_Force_Draw_Over_Viewport_Thunk'Unrestricted_Access);
         end if;
         if Forward_3d_Gui_Input /= null then
            Registry.Add_Virtual (Class, "_forward_3d_gui_input", Forward_3d_Gui_Input_Thunk'Unrestricted_Access);
         end if;
         if Forward_3d_Draw_Over_Viewport /= null then
            Registry.Add_Virtual (Class, "_forward_3d_draw_over_viewport",
              Forward_3d_Draw_Over_Viewport_Thunk'Unrestricted_Access);
         end if;
         if Forward_3d_Force_Draw_Over_Viewport /= null then
            Registry.Add_Virtual (Class, "_forward_3d_force_draw_over_viewport",
              Forward_3d_Force_Draw_Over_Viewport_Thunk'Unrestricted_Access);
         end if;
         if Get_Plugin_Name /= null then
            Registry.Add_Virtual (Class, "_get_plugin_name", Get_Plugin_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Plugin_Icon /= null then
            Registry.Add_Virtual (Class, "_get_plugin_icon", Get_Plugin_Icon_Thunk'Unrestricted_Access);
         end if;
         if Has_Main_Screen /= null then
            Registry.Add_Virtual (Class, "_has_main_screen", Has_Main_Screen_Thunk'Unrestricted_Access);
         end if;
         if Make_Visible /= null then
            Registry.Add_Virtual (Class, "_make_visible", Make_Visible_Thunk'Unrestricted_Access);
         end if;
         if Edit /= null then
            Registry.Add_Virtual (Class, "_edit", Edit_Thunk'Unrestricted_Access);
         end if;
         if Handles /= null then
            Registry.Add_Virtual (Class, "_handles", Handles_Thunk'Unrestricted_Access);
         end if;
         if Get_State /= null then
            Registry.Add_Virtual (Class, "_get_state", Get_State_Thunk'Unrestricted_Access);
         end if;
         if Set_State /= null then
            Registry.Add_Virtual (Class, "_set_state", Set_State_Thunk'Unrestricted_Access);
         end if;
         if Clear /= null then
            Registry.Add_Virtual (Class, "_clear", Clear_Thunk'Unrestricted_Access);
         end if;
         if Get_Unsaved_Status /= null then
            Registry.Add_Virtual (Class, "_get_unsaved_status", Get_Unsaved_Status_Thunk'Unrestricted_Access);
         end if;
         if Save_External_Data /= null then
            Registry.Add_Virtual (Class, "_save_external_data", Save_External_Data_Thunk'Unrestricted_Access);
         end if;
         if Apply_Changes /= null then
            Registry.Add_Virtual (Class, "_apply_changes", Apply_Changes_Thunk'Unrestricted_Access);
         end if;
         if Get_Breakpoints /= null then
            Registry.Add_Virtual (Class, "_get_breakpoints", Get_Breakpoints_Thunk'Unrestricted_Access);
         end if;
         if Set_Window_Layout /= null then
            Registry.Add_Virtual (Class, "_set_window_layout", Set_Window_Layout_Thunk'Unrestricted_Access);
         end if;
         if Get_Window_Layout /= null then
            Registry.Add_Virtual (Class, "_get_window_layout", Get_Window_Layout_Thunk'Unrestricted_Access);
         end if;
         if Build /= null then
            Registry.Add_Virtual (Class, "_build", Build_Thunk'Unrestricted_Access);
         end if;
         if Run_Scene /= null then
            Registry.Add_Virtual (Class, "_run_scene", Run_Scene_Thunk'Unrestricted_Access);
         end if;
         if Enable_Plugin /= null then
            Registry.Add_Virtual (Class, "_enable_plugin", Enable_Plugin_Thunk'Unrestricted_Access);
         end if;
         if Disable_Plugin /= null then
            Registry.Add_Virtual (Class, "_disable_plugin", Disable_Plugin_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Registry.Add_Virtual (Class, "_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Enter_Tree /= null then
            Registry.Add_Virtual (Class, "_enter_tree", Enter_Tree_Thunk'Unrestricted_Access);
         end if;
         if Exit_Tree /= null then
            Registry.Add_Virtual (Class, "_exit_tree", Exit_Tree_Thunk'Unrestricted_Access);
         end if;
         if Ready /= null then
            Registry.Add_Virtual (Class, "_ready", Ready_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_configuration_warnings",
              Get_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_configuration_warnings",
              Get_Accessibility_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Input /= null then
            Registry.Add_Virtual (Class, "_input", Input_Thunk'Unrestricted_Access);
         end if;
         if Shortcut_Input /= null then
            Registry.Add_Virtual (Class, "_shortcut_input", Shortcut_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_input", Unhandled_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Key_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_key_input", Unhandled_Key_Input_Thunk'Unrestricted_Access);
         end if;
         if Get_Focused_Accessibility_Element /= null then
            Registry.Add_Virtual (Class, "_get_focused_accessibility_element",
              Get_Focused_Accessibility_Element_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("GridMapEditorPlugin", Godot.GridMapEditorPlugin.GridMapEditorPlugin'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.GridMapEditorPlugin;
