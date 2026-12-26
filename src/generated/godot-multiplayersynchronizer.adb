--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Runtime;
with Godot.SceneReplicationConfig;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;

package body Godot.MultiplayerSynchronizer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return MultiplayerSynchronizer'Class is
   begin
      return MultiplayerSynchronizer'Class (Runtime.Construct_Object ("MultiplayerSynchronizer",
        MultiplayerSynchronizer'Tag, Counted => False));
   end Create;

   Set_Root_Path_Bind : Runtime.Method_Cache;

   procedure Set_Root_Path (Self : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer; Path : Godot.NodePath) is
   begin
      Runtime.Call (Set_Root_Path_Bind, "MultiplayerSynchronizer", "set_root_path", 1348162250, Godot.Handle (Self),
         [Path.Value.Native'Address], System.Null_Address);
   end Set_Root_Path;

   Get_Root_Path_Bind : Runtime.Method_Cache;

   function Get_Root_Path (Self : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Root_Path_Bind, "MultiplayerSynchronizer", "get_root_path", 4075236667, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Root_Path;

   Set_Replication_Interval_Bind : Runtime.Method_Cache;

   procedure Set_Replication_Interval
     (Self         : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer;
      Milliseconds : Long_Float) is
      Milliseconds_Argument : aliased constant Long_Float := Milliseconds;
   begin
      Runtime.Call (Set_Replication_Interval_Bind, "MultiplayerSynchronizer", "set_replication_interval", 373806689,
         Godot.Handle (Self), [Milliseconds_Argument'Address], System.Null_Address);
   end Set_Replication_Interval;

   Get_Replication_Interval_Bind : Runtime.Method_Cache;

   function Get_Replication_Interval (Self : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Replication_Interval_Bind, "MultiplayerSynchronizer", "get_replication_interval", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Replication_Interval;

   Set_Delta_Interval_Bind : Runtime.Method_Cache;

   procedure Set_Delta_Interval
     (Self         : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer;
      Milliseconds : Long_Float) is
      Milliseconds_Argument : aliased constant Long_Float := Milliseconds;
   begin
      Runtime.Call (Set_Delta_Interval_Bind, "MultiplayerSynchronizer", "set_delta_interval", 373806689,
         Godot.Handle (Self), [Milliseconds_Argument'Address], System.Null_Address);
   end Set_Delta_Interval;

   Get_Delta_Interval_Bind : Runtime.Method_Cache;

   function Get_Delta_Interval (Self : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Delta_Interval_Bind, "MultiplayerSynchronizer", "get_delta_interval", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Delta_Interval;

   Set_Replication_Config_Bind : Runtime.Method_Cache;

   procedure Set_Replication_Config
     (Self   : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer;
      Config : Godot.SceneReplicationConfig.SceneReplicationConfig'Class) is
      Config_Argument : aliased constant System.Address := Godot.Handle (Config);
   begin
      Runtime.Call (Set_Replication_Config_Bind, "MultiplayerSynchronizer", "set_replication_config", 3889206742,
         Godot.Handle (Self), [Config_Argument'Address], System.Null_Address);
   end Set_Replication_Config;

   Get_Replication_Config_Bind : Runtime.Method_Cache;

   function Get_Replication_Config
     (Self : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer)
     return Godot.SceneReplicationConfig.SceneReplicationConfig'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Replication_Config_Bind, "MultiplayerSynchronizer", "get_replication_config", 3200254614,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.SceneReplicationConfig.SceneReplicationConfig'Class (Runtime.Wrap (Result,
         Godot.SceneReplicationConfig.SceneReplicationConfig'Tag, Counted => True, Owned => True));
   end Get_Replication_Config;

   Set_Visibility_Update_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Visibility_Update_Mode
     (Self : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer;
      Mode : Godot.MultiplayerSynchronizer.VisibilityUpdateMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.MultiplayerSynchronizer.VisibilityUpdateMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Visibility_Update_Mode_Bind, "MultiplayerSynchronizer", "set_visibility_update_mode",
         3494860300, Godot.Handle (Self), [Mode_Argument'Address], System.Null_Address);
   end Set_Visibility_Update_Mode;

   Get_Visibility_Update_Mode_Bind : Runtime.Method_Cache;

   function Get_Visibility_Update_Mode
     (Self : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer)
     return Godot.MultiplayerSynchronizer.VisibilityUpdateMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Visibility_Update_Mode_Bind, "MultiplayerSynchronizer", "get_visibility_update_mode",
         3352241418, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.MultiplayerSynchronizer.VisibilityUpdateMode'Enum_Val (Result);
   end Get_Visibility_Update_Mode;

   Update_Visibility_Bind : Runtime.Method_Cache;

   procedure Update_Visibility
     (Self     : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer;
      For_Peer : Integer := 0) is
      For_Peer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (For_Peer);
   begin
      Runtime.Call (Update_Visibility_Bind, "MultiplayerSynchronizer", "update_visibility", 1995695955,
         Godot.Handle (Self), [For_Peer_Argument'Address], System.Null_Address);
   end Update_Visibility;

   Set_Visibility_Public_Bind : Runtime.Method_Cache;

   procedure Set_Visibility_Public (Self : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer; Visible : Boolean) is
      Visible_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Visible);
   begin
      Runtime.Call (Set_Visibility_Public_Bind, "MultiplayerSynchronizer", "set_visibility_public", 2586408642,
         Godot.Handle (Self), [Visible_Argument'Address], System.Null_Address);
   end Set_Visibility_Public;

   Is_Visibility_Public_Bind : Runtime.Method_Cache;

   function Is_Visibility_Public (Self : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Visibility_Public_Bind, "MultiplayerSynchronizer", "is_visibility_public", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Visibility_Public;

   Add_Visibility_Filter_Bind : Runtime.Method_Cache;

   procedure Add_Visibility_Filter
     (Self   : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer;
      Filter : Godot.Callable) is
   begin
      Runtime.Call (Add_Visibility_Filter_Bind, "MultiplayerSynchronizer", "add_visibility_filter", 1611583062,
         Godot.Handle (Self), [Filter.Value.Native'Address], System.Null_Address);
   end Add_Visibility_Filter;

   Remove_Visibility_Filter_Bind : Runtime.Method_Cache;

   procedure Remove_Visibility_Filter
     (Self   : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer;
      Filter : Godot.Callable) is
   begin
      Runtime.Call (Remove_Visibility_Filter_Bind, "MultiplayerSynchronizer", "remove_visibility_filter", 1611583062,
         Godot.Handle (Self), [Filter.Value.Native'Address], System.Null_Address);
   end Remove_Visibility_Filter;

   Set_Visibility_For_Bind : Runtime.Method_Cache;

   procedure Set_Visibility_For
     (Self    : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer;
      Peer    : Integer;
      Visible : Boolean) is
      Peer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Peer);
      Visible_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Visible);
   begin
      Runtime.Call (Set_Visibility_For_Bind, "MultiplayerSynchronizer", "set_visibility_for", 300928843,
         Godot.Handle (Self), [Peer_Argument'Address, Visible_Argument'Address], System.Null_Address);
   end Set_Visibility_For;

   Get_Visibility_For_Bind : Runtime.Method_Cache;

   function Get_Visibility_For
     (Self : Godot.MultiplayerSynchronizer.MultiplayerSynchronizer;
      Peer : Integer) return Boolean is
      Peer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Peer);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Visibility_For_Bind, "MultiplayerSynchronizer", "get_visibility_for", 1116898809,
         Godot.Handle (Self), [Peer_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Visibility_For;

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
         Class := Registry.New_Class (Name, "MultiplayerSynchronizer", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("MultiplayerSynchronizer", Godot.MultiplayerSynchronizer.MultiplayerSynchronizer'Tag,
        Make'Access);
   end Register;

begin
   Register;
end Godot.MultiplayerSynchronizer;
