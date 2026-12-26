--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorInterface;
with Godot.Node;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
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
      return EditorScript'Class (Runtime.Construct_Object ("EditorScript", EditorScript'Tag));
   end Create;

   Add_Root_Node_Bind : Runtime.Method_Cache;

   procedure Add_Root_Node (Self : Godot.EditorScript.EditorScript; Node_Value : Godot.Node.Node'Class) is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
   begin
      Runtime.Call (Add_Root_Node_Bind, "EditorScript", "add_root_node", 1078189570,
         Runtime.Not_Null (Godot.Handle (Self)), [Node_Value_Argument'Address], System.Null_Address);
   end Add_Root_Node;

   Get_Scene_Bind : Runtime.Method_Cache;

   function Get_Scene (Self : Godot.EditorScript.EditorScript) return Godot.Node.Node'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Scene_Bind, "EditorScript", "get_scene", 3160264692, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Node.Node'Class (Runtime.Wrap (Result, Godot.Node.Node'Tag, Owned => False));
   end Get_Scene;

   Get_Editor_Interface_Bind : Runtime.Method_Cache;

   function Get_Editor_Interface
     (Self : Godot.EditorScript.EditorScript) return Godot.EditorInterface.EditorInterface'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Editor_Interface_Bind, "EditorScript", "get_editor_interface", 1976662476,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.EditorInterface.EditorInterface'Class (Runtime.Wrap (Result,
         Godot.EditorInterface.EditorInterface'Tag, Owned => False));
   end Get_Editor_Interface;

   package body Extension is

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
         Shared.Start_Class;
         if Run /= null then
            Shared.Add_Virtual ("_run", Run_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorScript", Godot.EditorScript.EditorScript'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.EditorScript;
