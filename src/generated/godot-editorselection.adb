--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
      return EditorSelection'Class (Runtime.Construct_Object ("EditorSelection", EditorSelection'Tag,
        Counted => False));
   end Create;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.EditorSelection.EditorSelection) is
   begin
      Runtime.Call (Clear_Bind, "EditorSelection", "clear", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Clear;

   Add_Node_Bind : Runtime.Method_Cache;

   procedure Add_Node (Self : Godot.EditorSelection.EditorSelection; Node_Value : Godot.Node.Node'Class) is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
   begin
      Runtime.Call (Add_Node_Bind, "EditorSelection", "add_node", 1078189570, Godot.Handle (Self),
         [Node_Value_Argument'Address], System.Null_Address);
   end Add_Node;

   Remove_Node_Bind : Runtime.Method_Cache;

   procedure Remove_Node (Self : Godot.EditorSelection.EditorSelection; Node_Value : Godot.Node.Node'Class) is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
   begin
      Runtime.Call (Remove_Node_Bind, "EditorSelection", "remove_node", 1078189570, Godot.Handle (Self),
         [Node_Value_Argument'Address], System.Null_Address);
   end Remove_Node;

   Get_Selected_Nodes_Bind : Runtime.Method_Cache;

   function Get_Selected_Nodes (Self : Godot.EditorSelection.EditorSelection) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Selected_Nodes_Bind, "EditorSelection", "get_selected_nodes", 2915620761, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Selected_Nodes;

   Get_Top_Selected_Nodes_Bind : Runtime.Method_Cache;

   function Get_Top_Selected_Nodes (Self : Godot.EditorSelection.EditorSelection) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Top_Selected_Nodes_Bind, "EditorSelection", "get_top_selected_nodes", 2915620761,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Top_Selected_Nodes;

   Get_Transformable_Selected_Nodes_Bind : Runtime.Method_Cache;

   function Get_Transformable_Selected_Nodes (Self : Godot.EditorSelection.EditorSelection) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Transformable_Selected_Nodes_Bind, "EditorSelection", "get_transformable_selected_nodes",
         2915620761, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Transformable_Selected_Nodes;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "EditorSelection", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorSelection", Godot.EditorSelection.EditorSelection'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.EditorSelection;
