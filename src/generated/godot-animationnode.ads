--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Resource;
with Godot.Signals;
with Interfaces;
limited with Godot.Animation;

package Godot.AnimationNode is

   type AnimationNode is new Godot.Resource.Resource with null record;

   type FilterAction is
     (FILTER_IGNORE,
      FILTER_PASS,
      FILTER_STOP,
      FILTER_BLEND);
   for FilterAction use
     (FILTER_IGNORE => 0,
      FILTER_PASS => 1,
      FILTER_STOP => 2,
      FILTER_BLEND => 3);
   for FilterAction'Size use 64;

   --  A new AnimationNode, like AnimationNode.new () in GDScript.
   function Create return AnimationNode'Class;

   function Add_Input (Self : Godot.AnimationNode.AnimationNode; Name : Godot.GString) return Boolean;

   procedure Remove_Input (Self : Godot.AnimationNode.AnimationNode; Index : Integer);

   function Set_Input_Name
     (Self  : Godot.AnimationNode.AnimationNode;
      Input : Integer;
      Name  : Godot.GString) return Boolean;

   function Get_Input_Name (Self : Godot.AnimationNode.AnimationNode; Input : Integer) return Godot.GString;

   function Get_Input_Count (Self : Godot.AnimationNode.AnimationNode) return Integer;

   function Find_Input (Self : Godot.AnimationNode.AnimationNode; Name : Godot.GString) return Integer;

   procedure Set_Filter_Path
     (Self   : Godot.AnimationNode.AnimationNode;
      Path   : Godot.NodePath;
      Enable : Boolean);

   function Is_Path_Filtered (Self : Godot.AnimationNode.AnimationNode; Path : Godot.NodePath) return Boolean;

   procedure Set_Filter_Enabled (Self : Godot.AnimationNode.AnimationNode; Enable : Boolean);

   function Is_Filter_Enabled (Self : Godot.AnimationNode.AnimationNode) return Boolean;

   function Get_Processing_Animation_Tree_Instance_Id
     (Self : Godot.AnimationNode.AnimationNode) return Interfaces.Unsigned_64;

   function Is_Process_Testing (Self : Godot.AnimationNode.AnimationNode) return Boolean;

   procedure Blend_Animation
     (Self                : Godot.AnimationNode.AnimationNode;
      Animation_Value     : Godot.StringName;
      Time                : Long_Float;
      Delta_Value         : Long_Float;
      Seeked              : Boolean;
      Is_External_Seeking : Boolean;
      Blend               : Float;
      Looped_Flag         : Godot.Animation.LoopedFlag);

   --  Blend_Animation with Looped_Flag at its default.
   procedure Blend_Animation
     (Self                : Godot.AnimationNode.AnimationNode;
      Animation_Value     : Godot.StringName;
      Time                : Long_Float;
      Delta_Value         : Long_Float;
      Seeked              : Boolean;
      Is_External_Seeking : Boolean;
      Blend               : Float);

   function Blend_Node
     (Self                : Godot.AnimationNode.AnimationNode;
      Name                : Godot.StringName;
      Node                : Godot.AnimationNode.AnimationNode'Class;
      Time                : Long_Float;
      Seek                : Boolean;
      Is_External_Seeking : Boolean;
      Blend               : Float;
      Filter              : Godot.AnimationNode.FilterAction := Godot.AnimationNode.FILTER_IGNORE;
      Sync                : Boolean := True;
      Test_Only           : Boolean := False) return Long_Float;

   function Blend_Input
     (Self                : Godot.AnimationNode.AnimationNode;
      Input_Index         : Integer;
      Time                : Long_Float;
      Seek                : Boolean;
      Is_External_Seeking : Boolean;
      Blend               : Float;
      Filter              : Godot.AnimationNode.FilterAction := Godot.AnimationNode.FILTER_IGNORE;
      Sync                : Boolean := True;
      Test_Only           : Boolean := False) return Long_Float;

   procedure Set_Parameter
     (Self  : Godot.AnimationNode.AnimationNode;
      Name  : Godot.StringName;
      Value : Godot.Variant);

   function Get_Parameter (Self : Godot.AnimationNode.AnimationNode; Name : Godot.StringName) return Godot.Variant;

   --  Make Extended, an Ada type derived from AnimationNode, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationNode.AnimationNode with private;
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

      package Shared is new Godot.Classes (Extended, Name, "AnimationNode", Runs_In_Editor, Notification);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.AnimationNode;
