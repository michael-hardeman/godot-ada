--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;

package body Godot.MultiplayerSpawner is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.MultiplayerSpawner.MultiplayerSpawner do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return MultiplayerSpawner'Class is
   begin
      return MultiplayerSpawner'Class (Runtime.Construct_Object ("MultiplayerSpawner", MultiplayerSpawner'Tag,
        Counted => False));
   end Create;

   Add_Spawnable_Scene_Bind : Runtime.Method_Cache;

   procedure Add_Spawnable_Scene (Self : Godot.MultiplayerSpawner.MultiplayerSpawner; Path : Godot.GString) is
   begin
      Runtime.Call (Add_Spawnable_Scene_Bind, "MultiplayerSpawner", "add_spawnable_scene", 83702148,
         Godot.Handle (Self), [Path.Value.Native'Address], System.Null_Address);
   end Add_Spawnable_Scene;

   Get_Spawnable_Scene_Count_Bind : Runtime.Method_Cache;

   function Get_Spawnable_Scene_Count (Self : Godot.MultiplayerSpawner.MultiplayerSpawner) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Spawnable_Scene_Count_Bind, "MultiplayerSpawner", "get_spawnable_scene_count", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Spawnable_Scene_Count;

   Get_Spawnable_Scene_Bind : Runtime.Method_Cache;

   function Get_Spawnable_Scene
     (Self  : Godot.MultiplayerSpawner.MultiplayerSpawner;
      Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Spawnable_Scene_Bind, "MultiplayerSpawner", "get_spawnable_scene", 844755477,
         Godot.Handle (Self), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Spawnable_Scene;

   Clear_Spawnable_Scenes_Bind : Runtime.Method_Cache;

   procedure Clear_Spawnable_Scenes (Self : Godot.MultiplayerSpawner.MultiplayerSpawner) is
   begin
      Runtime.Call (Clear_Spawnable_Scenes_Bind, "MultiplayerSpawner", "clear_spawnable_scenes", 3218959716,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Spawnable_Scenes;

   Spawn_Bind : Runtime.Method_Cache;

   function Spawn
     (Self : Godot.MultiplayerSpawner.MultiplayerSpawner;
      Data : Godot.Variant := Godot.NIL) return Godot.Node.Node'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Spawn_Bind, "MultiplayerSpawner", "spawn", 1991184589, Godot.Handle (Self),
         [Data.Value.Native'Address], Result'Address);
      return Godot.Node.Node'Class (Runtime.Wrap (Result, Godot.Node.Node'Tag, Counted => False, Owned => True));
   end Spawn;

   Get_Spawn_Path_Bind : Runtime.Method_Cache;

   function Get_Spawn_Path (Self : Godot.MultiplayerSpawner.MultiplayerSpawner) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Spawn_Path_Bind, "MultiplayerSpawner", "get_spawn_path", 4075236667, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Spawn_Path;

   Set_Spawn_Path_Bind : Runtime.Method_Cache;

   procedure Set_Spawn_Path (Self : Godot.MultiplayerSpawner.MultiplayerSpawner; Path : Godot.NodePath) is
   begin
      Runtime.Call (Set_Spawn_Path_Bind, "MultiplayerSpawner", "set_spawn_path", 1348162250, Godot.Handle (Self),
         [Path.Value.Native'Address], System.Null_Address);
   end Set_Spawn_Path;

   Get_Spawn_Limit_Bind : Runtime.Method_Cache;

   function Get_Spawn_Limit (Self : Godot.MultiplayerSpawner.MultiplayerSpawner) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Spawn_Limit_Bind, "MultiplayerSpawner", "get_spawn_limit", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Spawn_Limit;

   Set_Spawn_Limit_Bind : Runtime.Method_Cache;

   procedure Set_Spawn_Limit (Self : Godot.MultiplayerSpawner.MultiplayerSpawner; Limit : Interfaces.Unsigned_32) is
      Limit_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Limit);
   begin
      Runtime.Call (Set_Spawn_Limit_Bind, "MultiplayerSpawner", "set_spawn_limit", 1286410249, Godot.Handle (Self),
         [Limit_Argument'Address], System.Null_Address);
   end Set_Spawn_Limit;

   Get_Spawn_Function_Bind : Runtime.Method_Cache;

   function Get_Spawn_Function (Self : Godot.MultiplayerSpawner.MultiplayerSpawner) return Godot.Callable is
      Result : aliased Godot.Callable;
   begin
      Runtime.Call (Get_Spawn_Function_Bind, "MultiplayerSpawner", "get_spawn_function", 1307783378,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Spawn_Function;

   Set_Spawn_Function_Bind : Runtime.Method_Cache;

   procedure Set_Spawn_Function (Self : Godot.MultiplayerSpawner.MultiplayerSpawner; Spawn_Function : Godot.Callable) is
   begin
      Runtime.Call (Set_Spawn_Function_Bind, "MultiplayerSpawner", "set_spawn_function", 1611583062,
         Godot.Handle (Self), [Spawn_Function.Value.Native'Address], System.Null_Address);
   end Set_Spawn_Function;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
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
         Class := Registry.New_Class (Name, "MultiplayerSpawner", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("MultiplayerSpawner", Godot.MultiplayerSpawner.MultiplayerSpawner'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.MultiplayerSpawner;
