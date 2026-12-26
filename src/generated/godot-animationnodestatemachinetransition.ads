--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Resource;
with Godot.Signals;
limited with Godot.Curve;

package Godot.AnimationNodeStateMachineTransition is

   type AnimationNodeStateMachineTransition is new Godot.Resource.Resource with null record;

   type SwitchMode is
     (SWITCH_MODE_IMMEDIATE,
      SWITCH_MODE_SYNC,
      SWITCH_MODE_AT_END);
   for SwitchMode use
     (SWITCH_MODE_IMMEDIATE => 0,
      SWITCH_MODE_SYNC => 1,
      SWITCH_MODE_AT_END => 2);
   for SwitchMode'Size use 64;

   type AdvanceMode is
     (ADVANCE_MODE_DISABLED,
      ADVANCE_MODE_ENABLED,
      ADVANCE_MODE_AUTO);
   for AdvanceMode use
     (ADVANCE_MODE_DISABLED => 0,
      ADVANCE_MODE_ENABLED => 1,
      ADVANCE_MODE_AUTO => 2);
   for AdvanceMode'Size use 64;

   --  A new AnimationNodeStateMachineTransition, like AnimationNodeStateMachineTransition.new () in GDScript.
   function Create return AnimationNodeStateMachineTransition'Class;

   procedure Set_Switch_Mode
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Mode : Godot.AnimationNodeStateMachineTransition.SwitchMode);

   function Get_Switch_Mode
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition)
     return Godot.AnimationNodeStateMachineTransition.SwitchMode;

   procedure Set_Advance_Mode
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Mode : Godot.AnimationNodeStateMachineTransition.AdvanceMode);

   function Get_Advance_Mode
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition)
     return Godot.AnimationNodeStateMachineTransition.AdvanceMode;

   procedure Set_Advance_Condition
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Name : Godot.StringName);

   function Get_Advance_Condition
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Godot.StringName;

   procedure Set_Xfade_Time
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Secs : Float);

   function Get_Xfade_Time
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Float;

   procedure Set_Xfade_Curve
     (Self        : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Curve_Value : Godot.Curve.Curve'Class);

   function Get_Xfade_Curve
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition)
     return Godot.Curve.Curve'Class;

   procedure Set_Break_Loop_At_End
     (Self   : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Enable : Boolean);

   function Is_Loop_Broken_At_End
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Boolean;

   procedure Set_Reset
     (Self  : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Reset : Boolean);

   function Is_Reset
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Boolean;

   procedure Set_Priority
     (Self     : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Priority : Integer);

   function Get_Priority
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Integer;

   procedure Set_Advance_Expression
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Text : Godot.GString);

   function Get_Advance_Expression
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Godot.GString;

   --  Make Extended, an Ada type derived from AnimationNodeStateMachineTransition, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level
   --  (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

end Godot.AnimationNodeStateMachineTransition;
