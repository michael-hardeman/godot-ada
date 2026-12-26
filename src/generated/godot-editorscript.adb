--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorInterface;
with Godot.Node;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.EditorScript;

package body Godot.EditorScript is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorScript.EditorScript do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorScript'Class is
   begin
      return EditorScript'Class (Runtime.Construct_Object ("EditorScript", EditorScript'Tag, Counted => True));
   end Create;

   Add_Root_Node_Bind : Runtime.Method_Cache;

   procedure Add_Root_Node (Self : Godot.EditorScript.EditorScript; Node_Value : Godot.Node.Node'Class) is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
   begin
      Runtime.Call (Add_Root_Node_Bind, "EditorScript", "add_root_node", 1078189570, Godot.Handle (Self),
         [Node_Value_Argument'Address], System.Null_Address);
   end Add_Root_Node;

   Get_Scene_Bind : Runtime.Method_Cache;

   function Get_Scene (Self : Godot.EditorScript.EditorScript) return Godot.Node.Node'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Scene_Bind, "EditorScript", "get_scene", 3160264692, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Node.Node'Class (Runtime.Wrap (Result, Godot.Node.Node'Tag, Counted => False, Owned => True));
   end Get_Scene;

   Get_Editor_Interface_Bind : Runtime.Method_Cache;

   function Get_Editor_Interface
     (Self : Godot.EditorScript.EditorScript) return Godot.EditorInterface.EditorInterface'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Editor_Interface_Bind, "EditorScript", "get_editor_interface", 1976662476,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorInterface.EditorInterface'Class (Runtime.Wrap (Result,
         Godot.EditorInterface.EditorInterface'Tag, Counted => False, Owned => True));
   end Get_Editor_Interface;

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
      Run_Callback :
        access procedure
          (Self : in out Extended) := Run;
      procedure Run_Thunk
        is new Godot.Virtuals.EditorScript.Run
          (Extended, Run_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "EditorScript", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Run /= null then
            Registry.Add_Virtual (Class, "_run", Run_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorScript", Godot.EditorScript.EditorScript'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.EditorScript;
