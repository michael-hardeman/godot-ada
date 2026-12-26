--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AnimationNode;
with Godot.AnimationRootNode;
with Godot.Global_Scope;
with Godot.Signals;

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

   --  Godot types: the result is Array[StringName].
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
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationNodeBlendTree.AnimationNodeBlendTree with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.AnimationNodeBlendTree;
