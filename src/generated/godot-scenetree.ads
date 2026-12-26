--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.MainLoop;
with Godot.Object;
with Godot.Signals;
with Interfaces;
limited with Godot.MultiplayerAPI;
limited with Godot.Node;
limited with Godot.PackedScene;
limited with Godot.SceneTreeTimer;
limited with Godot.Tween;
limited with Godot.Window;

package Godot.SceneTree is

   type SceneTree is new Godot.MainLoop.MainLoop with null record;

   type GroupCallFlags is
     (GROUP_CALL_DEFAULT,
      GROUP_CALL_REVERSE,
      GROUP_CALL_DEFERRED,
      GROUP_CALL_UNIQUE);
   for GroupCallFlags use
     (GROUP_CALL_DEFAULT => 0,
      GROUP_CALL_REVERSE => 1,
      GROUP_CALL_DEFERRED => 2,
      GROUP_CALL_UNIQUE => 4);
   for GroupCallFlags'Size use 64;

   --  A new SceneTree, like SceneTree.new () in GDScript.
   function Create return SceneTree'Class;

   function Get_Root (Self : Godot.SceneTree.SceneTree) return Godot.Window.Window'Class;

   function Has_Group (Self : Godot.SceneTree.SceneTree; Name : Godot.StringName) return Boolean;

   function Is_Accessibility_Enabled (Self : Godot.SceneTree.SceneTree) return Boolean;

   function Is_Accessibility_Supported (Self : Godot.SceneTree.SceneTree) return Boolean;

   function Is_Auto_Accept_Quit (Self : Godot.SceneTree.SceneTree) return Boolean;

   procedure Set_Auto_Accept_Quit (Self : Godot.SceneTree.SceneTree; Enabled : Boolean);

   function Is_Quit_On_Go_Back (Self : Godot.SceneTree.SceneTree) return Boolean;

   procedure Set_Quit_On_Go_Back (Self : Godot.SceneTree.SceneTree; Enabled : Boolean);

   procedure Set_Debug_Collisions_Hint (Self : Godot.SceneTree.SceneTree; Enable : Boolean);

   function Is_Debugging_Collisions_Hint (Self : Godot.SceneTree.SceneTree) return Boolean;

   procedure Set_Debug_Paths_Hint (Self : Godot.SceneTree.SceneTree; Enable : Boolean);

   function Is_Debugging_Paths_Hint (Self : Godot.SceneTree.SceneTree) return Boolean;

   procedure Set_Debug_Navigation_Hint (Self : Godot.SceneTree.SceneTree; Enable : Boolean);

   function Is_Debugging_Navigation_Hint (Self : Godot.SceneTree.SceneTree) return Boolean;

   procedure Set_Edited_Scene_Root (Self : Godot.SceneTree.SceneTree; Scene : Godot.Node.Node'Class);

   function Get_Edited_Scene_Root (Self : Godot.SceneTree.SceneTree) return Godot.Node.Node'Class;

   procedure Set_Pause (Self : Godot.SceneTree.SceneTree; Enable : Boolean);

   function Is_Paused (Self : Godot.SceneTree.SceneTree) return Boolean;

   function Create_Timer
     (Self               : Godot.SceneTree.SceneTree;
      Time_Sec           : Long_Float;
      Process_Always     : Boolean := True;
      Process_In_Physics : Boolean := False;
      Ignore_Time_Scale  : Boolean := False) return Godot.SceneTreeTimer.SceneTreeTimer'Class;

   function Create_Tween (Self : Godot.SceneTree.SceneTree) return Godot.Tween.Tween'Class;

   --  Godot types: the result is Array[Tween].
   function Get_Processed_Tweens (Self : Godot.SceneTree.SceneTree) return Godot.GArray;

   function Get_Node_Count (Self : Godot.SceneTree.SceneTree) return Integer;

   function Get_Frame (Self : Godot.SceneTree.SceneTree) return Long_Long_Integer;

   procedure Quit (Self : Godot.SceneTree.SceneTree; Exit_Code : Integer := 0);

   procedure Set_Physics_Interpolation_Enabled (Self : Godot.SceneTree.SceneTree; Enabled : Boolean);

   function Is_Physics_Interpolation_Enabled (Self : Godot.SceneTree.SceneTree) return Boolean;

   procedure Queue_Delete (Self : Godot.SceneTree.SceneTree; Obj : Godot.Object.Object'Class);

   procedure Call_Group_Flags
     (Self      : Godot.SceneTree.SceneTree;
      Flags     : Long_Long_Integer;
      Group     : Godot.StringName;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS);

   procedure Notify_Group_Flags
     (Self         : Godot.SceneTree.SceneTree;
      Call_Flags   : Interfaces.Unsigned_32;
      Group        : Godot.StringName;
      Notification : Integer);

   procedure Set_Group_Flags
     (Self       : Godot.SceneTree.SceneTree;
      Call_Flags : Interfaces.Unsigned_32;
      Group      : Godot.StringName;
      Property   : Godot.GString;
      Value      : Godot.Variant);

   procedure Call_Group
     (Self      : Godot.SceneTree.SceneTree;
      Group     : Godot.StringName;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS);

   procedure Notify_Group
     (Self         : Godot.SceneTree.SceneTree;
      Group        : Godot.StringName;
      Notification : Integer);

   procedure Set_Group
     (Self     : Godot.SceneTree.SceneTree;
      Group    : Godot.StringName;
      Property : Godot.GString;
      Value    : Godot.Variant);

   --  Godot types: the result is Array[Node].
   function Get_Nodes_In_Group (Self : Godot.SceneTree.SceneTree; Group : Godot.StringName) return Godot.GArray;

   function Get_First_Node_In_Group
     (Self  : Godot.SceneTree.SceneTree;
      Group : Godot.StringName) return Godot.Node.Node'Class;

   function Get_Node_Count_In_Group (Self : Godot.SceneTree.SceneTree; Group : Godot.StringName) return Integer;

   procedure Set_Current_Scene (Self : Godot.SceneTree.SceneTree; Child_Node : Godot.Node.Node'Class);

   function Get_Current_Scene (Self : Godot.SceneTree.SceneTree) return Godot.Node.Node'Class;

   function Change_Scene_To_File
     (Self : Godot.SceneTree.SceneTree;
      Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Change_Scene_To_File, raising Godot_Error unless the result is OK.
   procedure Change_Scene_To_File (Self : Godot.SceneTree.SceneTree; Path : Godot.GString);

   function Change_Scene_To_Packed
     (Self         : Godot.SceneTree.SceneTree;
      Packed_Scene : Godot.PackedScene.PackedScene'Class) return Godot.Global_Scope.Error;

   --  Change_Scene_To_Packed, raising Godot_Error unless the result is OK.
   procedure Change_Scene_To_Packed
     (Self         : Godot.SceneTree.SceneTree;
      Packed_Scene : Godot.PackedScene.PackedScene'Class);

   function Change_Scene_To_Node
     (Self       : Godot.SceneTree.SceneTree;
      Node_Value : Godot.Node.Node'Class) return Godot.Global_Scope.Error;

   --  Change_Scene_To_Node, raising Godot_Error unless the result is OK.
   procedure Change_Scene_To_Node (Self : Godot.SceneTree.SceneTree; Node_Value : Godot.Node.Node'Class);

   function Reload_Current_Scene (Self : Godot.SceneTree.SceneTree) return Godot.Global_Scope.Error;

   --  Reload_Current_Scene, raising Godot_Error unless the result is OK.
   procedure Reload_Current_Scene (Self : Godot.SceneTree.SceneTree);

   procedure Unload_Current_Scene (Self : Godot.SceneTree.SceneTree);

   procedure Set_Multiplayer
     (Self        : Godot.SceneTree.SceneTree;
      Multiplayer : Godot.MultiplayerAPI.MultiplayerAPI'Class;
      Root_Path   : Godot.NodePath := "");

   function Get_Multiplayer
     (Self     : Godot.SceneTree.SceneTree;
      For_Path : Godot.NodePath := "") return Godot.MultiplayerAPI.MultiplayerAPI'Class;

   procedure Set_Multiplayer_Poll_Enabled (Self : Godot.SceneTree.SceneTree; Enabled : Boolean);

   function Is_Multiplayer_Poll_Enabled (Self : Godot.SceneTree.SceneTree) return Boolean;

   --  Make Extended, an Ada type derived from SceneTree, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SceneTree.SceneTree with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Initialize :
        access procedure
          (Self : in out Extended) := null;
      Physics_Process :
        access function
          (Self        : in out Extended;
           Delta_Value : Long_Float)
          return Boolean := null;
      Process :
        access function
          (Self        : in out Extended;
           Delta_Value : Long_Float)
          return Boolean := null;
      Finalize :
        access procedure
          (Self : in out Extended) := null;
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
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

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

      --  Typed forms of Add_Property and Add_Method, for Ada values instead of Variants. A Value, Argument_N
      --  or Result_Type needs To_Variant and From_Variant, which default to the ones visible where you
      --  instantiate (Godot has them for Boolean, Long_Long_Integer, Long_Float, String, Wrapper'Class and
      --  the built-ins); Kind, Kind_N and Result_Kind are their Variant_Type. Instantiate at library level:
      --
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Typed_Property
      --       (Long_Float, TYPE_FLOAT, Speed, Set_Speed);
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, TYPE_FLOAT, Boolean, TYPE_BOOL, Jump);
      --     ...  after Register: Speed_Property.Add ("speed"); Jump_Method.Add ("jump", "height");
      --
      --  More arguments, defaults and static methods take the Variant forms.
      generic
         type Value (<>) is private;
         Kind : Godot.Variant_Type;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
      package Typed_Property is
         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);
      end Typed_Property;

      generic
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended) return Result_Type;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_0 is
         procedure Add (Method_Name : Standard.String);
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Function_2;

      generic
         with procedure Call (Self : in out Extended);
      package Procedure_0 is
         procedure Add (Method_Name : Standard.String);
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      package Procedure_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      package Procedure_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Procedure_2;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.SceneTree;
