--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AnimationNode;
with Godot.AnimationRootNode;

package Godot.AnimationNodeBlendTree is

   type AnimationNodeBlendTree is new Godot.AnimationRootNode.AnimationRootNode with null record;

   CONNECTION_OK : constant := 0;
   CONNECTION_ERROR_NO_INPUT : constant := 1;
   CONNECTION_ERROR_NO_INPUT_INDEX : constant := 2;
   CONNECTION_ERROR_NO_OUTPUT : constant := 3;
   CONNECTION_ERROR_SAME_NODE : constant := 4;
   CONNECTION_ERROR_CONNECTION_EXISTS : constant := 5;

   --  A new AnimationNodeBlendTree, like AnimationNodeBlendTree.new () in GDScript.
   function Create return AnimationNodeBlendTree'Class;

   procedure Add_Node
     (Self     : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree;
      Name     : Godot.StringName;
      Node     : Godot.AnimationNode.AnimationNode'Class;
      Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   function Get_Node
     (Self : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree;
      Name : Godot.StringName) return Godot.AnimationNode.AnimationNode'Class;

   procedure Remove_Node (Self : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree; Name : Godot.StringName);

   procedure Rename_Node
     (Self     : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree;
      Name     : Godot.StringName;
      New_Name : Godot.StringName);

   function Has_Node
     (Self : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree;
      Name : Godot.StringName) return Boolean;

   procedure Connect_Node
     (Self        : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree;
      Input_Node  : Godot.StringName;
      Input_Index : Integer;
      Output_Node : Godot.StringName);

   procedure Disconnect_Node
     (Self        : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree;
      Input_Node  : Godot.StringName;
      Input_Index : Integer);

   function Get_Node_List (Self : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree) return Godot.GArray;

   procedure Set_Node_Position
     (Self     : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree;
      Name     : Godot.StringName;
      Position : Godot.Vector2);

   function Get_Node_Position
     (Self : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree;
      Name : Godot.StringName) return Godot.Vector2;

   procedure Set_Graph_Offset (Self : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree; Offset : Godot.Vector2);

   function Get_Graph_Offset (Self : Godot.AnimationNodeBlendTree.AnimationNodeBlendTree) return Godot.Vector2;

   --  Make Extended, an Ada type derived from AnimationNodeBlendTree, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationNodeBlendTree.AnimationNodeBlendTree with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Child_Nodes :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      Get_Parameter_List :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Get_Child_By_Name :
        access function
          (Self : in out Extended;
           Name : Godot.StringName)
          return Godot.AnimationNode.AnimationNode'Class := null;
      Get_Parameter_Default_Value :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Godot.Variant := null;
      Is_Parameter_Read_Only :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Boolean := null;
      Process :
        access function
          (Self                : in out Extended;
           Time                : Long_Float;
           Seek                : Boolean;
           Is_External_Seeking : Boolean;
           Test_Only           : Boolean)
          return Long_Float := null;
      Get_Caption :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Has_Filter :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.AnimationNodeBlendTree;
