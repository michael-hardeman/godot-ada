--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CameraAttributes;
with Godot.Compositor;
with Godot.Environment;
with Godot.InputEvent;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;

package body Godot.WorldEnvironment is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.WorldEnvironment.WorldEnvironment do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return WorldEnvironment'Class is
   begin
      return WorldEnvironment'Class (Runtime.Construct_Object ("WorldEnvironment", WorldEnvironment'Tag,
        Counted => False));
   end Create;

   Set_Environment_Bind : Runtime.Method_Cache;

   procedure Set_Environment
     (Self : Godot.WorldEnvironment.WorldEnvironment;
      Env  : Godot.Environment.Environment'Class) is
      Env_Argument : aliased constant System.Address := Godot.Handle (Env);
   begin
      Runtime.Call (Set_Environment_Bind, "WorldEnvironment", "set_environment", 4143518816, Godot.Handle (Self),
         [Env_Argument'Address], System.Null_Address);
   end Set_Environment;

   Get_Environment_Bind : Runtime.Method_Cache;

   function Get_Environment
     (Self : Godot.WorldEnvironment.WorldEnvironment) return Godot.Environment.Environment'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Environment_Bind, "WorldEnvironment", "get_environment", 3082064660, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Environment.Environment'Class (Runtime.Wrap (Result, Godot.Environment.Environment'Tag,
         Counted => True, Owned => True));
   end Get_Environment;

   Set_Camera_Attributes_Bind : Runtime.Method_Cache;

   procedure Set_Camera_Attributes
     (Self              : Godot.WorldEnvironment.WorldEnvironment;
      Camera_Attributes : Godot.CameraAttributes.CameraAttributes'Class) is
      Camera_Attributes_Argument : aliased constant System.Address := Godot.Handle (Camera_Attributes);
   begin
      Runtime.Call (Set_Camera_Attributes_Bind, "WorldEnvironment", "set_camera_attributes", 2817810567,
         Godot.Handle (Self), [Camera_Attributes_Argument'Address], System.Null_Address);
   end Set_Camera_Attributes;

   Get_Camera_Attributes_Bind : Runtime.Method_Cache;

   function Get_Camera_Attributes
     (Self : Godot.WorldEnvironment.WorldEnvironment) return Godot.CameraAttributes.CameraAttributes'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Camera_Attributes_Bind, "WorldEnvironment", "get_camera_attributes", 3921283215,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CameraAttributes.CameraAttributes'Class (Runtime.Wrap (Result,
         Godot.CameraAttributes.CameraAttributes'Tag, Counted => True, Owned => True));
   end Get_Camera_Attributes;

   Set_Compositor_Bind : Runtime.Method_Cache;

   procedure Set_Compositor
     (Self             : Godot.WorldEnvironment.WorldEnvironment;
      Compositor_Value : Godot.Compositor.Compositor'Class) is
      Compositor_Value_Argument : aliased constant System.Address := Godot.Handle (Compositor_Value);
   begin
      Runtime.Call (Set_Compositor_Bind, "WorldEnvironment", "set_compositor", 1586754307, Godot.Handle (Self),
         [Compositor_Value_Argument'Address], System.Null_Address);
   end Set_Compositor;

   Get_Compositor_Bind : Runtime.Method_Cache;

   function Get_Compositor (Self : Godot.WorldEnvironment.WorldEnvironment) return Godot.Compositor.Compositor'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Compositor_Bind, "WorldEnvironment", "get_compositor", 3647707413, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Compositor.Compositor'Class (Runtime.Wrap (Result, Godot.Compositor.Compositor'Tag,
         Counted => True, Owned => True));
   end Get_Compositor;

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
         Class := Registry.New_Class (Name, "WorldEnvironment", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("WorldEnvironment", Godot.WorldEnvironment.WorldEnvironment'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.WorldEnvironment;
