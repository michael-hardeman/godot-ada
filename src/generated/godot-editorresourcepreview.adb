--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorResourcePreviewGenerator;
with Godot.InputEvent;
with Godot.Resource;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;

package body Godot.EditorResourcePreview is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorResourcePreview.EditorResourcePreview do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Queue_Resource_Preview_Bind : Runtime.Method_Cache;

   procedure Queue_Resource_Preview
     (Self          : Godot.EditorResourcePreview.EditorResourcePreview;
      Path          : Godot.GString;
      Receiver      : Godot.Object.Object'Class;
      Receiver_Func : Godot.StringName;
      Userdata      : Godot.Variant) is
      Receiver_Argument : aliased constant System.Address := Godot.Handle (Receiver);
   begin
      Runtime.Call (Queue_Resource_Preview_Bind, "EditorResourcePreview", "queue_resource_preview", 233177534,
         Godot.Handle (Self), [Path.Value.Native'Address, Receiver_Argument'Address,
         Receiver_Func.Value.Native'Address, Userdata.Value.Native'Address], System.Null_Address);
   end Queue_Resource_Preview;

   Queue_Edited_Resource_Preview_Bind : Runtime.Method_Cache;

   procedure Queue_Edited_Resource_Preview
     (Self           : Godot.EditorResourcePreview.EditorResourcePreview;
      Resource_Value : Godot.Resource.Resource'Class;
      Receiver       : Godot.Object.Object'Class;
      Receiver_Func  : Godot.StringName;
      Userdata       : Godot.Variant) is
      Resource_Value_Argument : aliased constant System.Address := Godot.Handle (Resource_Value);
      Receiver_Argument : aliased constant System.Address := Godot.Handle (Receiver);
   begin
      Runtime.Call (Queue_Edited_Resource_Preview_Bind, "EditorResourcePreview", "queue_edited_resource_preview",
         1608376650, Godot.Handle (Self), [Resource_Value_Argument'Address, Receiver_Argument'Address,
         Receiver_Func.Value.Native'Address, Userdata.Value.Native'Address], System.Null_Address);
   end Queue_Edited_Resource_Preview;

   Add_Preview_Generator_Bind : Runtime.Method_Cache;

   procedure Add_Preview_Generator
     (Self      : Godot.EditorResourcePreview.EditorResourcePreview;
      Generator : Godot.EditorResourcePreviewGenerator.EditorResourcePreviewGenerator'Class) is
      Generator_Argument : aliased constant System.Address := Godot.Handle (Generator);
   begin
      Runtime.Call (Add_Preview_Generator_Bind, "EditorResourcePreview", "add_preview_generator", 332288124,
         Godot.Handle (Self), [Generator_Argument'Address], System.Null_Address);
   end Add_Preview_Generator;

   Remove_Preview_Generator_Bind : Runtime.Method_Cache;

   procedure Remove_Preview_Generator
     (Self      : Godot.EditorResourcePreview.EditorResourcePreview;
      Generator : Godot.EditorResourcePreviewGenerator.EditorResourcePreviewGenerator'Class) is
      Generator_Argument : aliased constant System.Address := Godot.Handle (Generator);
   begin
      Runtime.Call (Remove_Preview_Generator_Bind, "EditorResourcePreview", "remove_preview_generator", 332288124,
         Godot.Handle (Self), [Generator_Argument'Address], System.Null_Address);
   end Remove_Preview_Generator;

   Check_For_Invalidation_Bind : Runtime.Method_Cache;

   procedure Check_For_Invalidation (Self : Godot.EditorResourcePreview.EditorResourcePreview; Path : Godot.GString) is
   begin
      Runtime.Call (Check_For_Invalidation_Bind, "EditorResourcePreview", "check_for_invalidation", 83702148,
         Godot.Handle (Self), [Path.Value.Native'Address], System.Null_Address);
   end Check_For_Invalidation;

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
         Class := Registry.New_Class (Name, "EditorResourcePreview", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("EditorResourcePreview", Godot.EditorResourcePreview.EditorResourcePreview'Tag,
        Make'Access);
   end Register;

begin
   Register;
end Godot.EditorResourcePreview;
