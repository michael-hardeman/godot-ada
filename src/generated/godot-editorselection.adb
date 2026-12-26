--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node;
with Godot.Runtime;
with Interfaces;
with System;

package body Godot.EditorSelection is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorSelection.EditorSelection do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorSelection'Class is
   begin
      return EditorSelection'Class (Runtime.Construct_Object ("EditorSelection", EditorSelection'Tag));
   end Create;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.EditorSelection.EditorSelection) is
   begin
      Runtime.Call (Clear_Bind, "EditorSelection", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Add_Node_Bind : Runtime.Method_Cache;

   procedure Add_Node (Self : Godot.EditorSelection.EditorSelection; Node_Value : Godot.Node.Node'Class) is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
   begin
      Runtime.Call (Add_Node_Bind, "EditorSelection", "add_node", 1078189570, Runtime.Not_Null (Godot.Handle (Self)),
         [Node_Value_Argument'Address], System.Null_Address);
   end Add_Node;

   Remove_Node_Bind : Runtime.Method_Cache;

   procedure Remove_Node (Self : Godot.EditorSelection.EditorSelection; Node_Value : Godot.Node.Node'Class) is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
   begin
      Runtime.Call (Remove_Node_Bind, "EditorSelection", "remove_node", 1078189570,
         Runtime.Not_Null (Godot.Handle (Self)), [Node_Value_Argument'Address], System.Null_Address);
   end Remove_Node;

   Get_Selected_Nodes_Bind : Runtime.Method_Cache;

   function Get_Selected_Nodes (Self : Godot.EditorSelection.EditorSelection) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Selected_Nodes_Bind, "EditorSelection", "get_selected_nodes", 2915620761,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Selected_Nodes;

   Get_Top_Selected_Nodes_Bind : Runtime.Method_Cache;

   function Get_Top_Selected_Nodes (Self : Godot.EditorSelection.EditorSelection) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Top_Selected_Nodes_Bind, "EditorSelection", "get_top_selected_nodes", 2915620761,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Top_Selected_Nodes;

   Get_Transformable_Selected_Nodes_Bind : Runtime.Method_Cache;

   function Get_Transformable_Selected_Nodes (Self : Godot.EditorSelection.EditorSelection) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Transformable_Selected_Nodes_Bind, "EditorSelection", "get_transformable_selected_nodes",
         2915620761, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Transformable_Selected_Nodes;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorSelection", Godot.EditorSelection.EditorSelection'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.EditorSelection;
