--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Signals;
with Godot.SkeletonModifier3D;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;
limited with Godot.Tween;

package Godot.LookAtModifier3D is

   type LookAtModifier3D is new Godot.SkeletonModifier3D.SkeletonModifier3D with null record;

   type OriginFrom is
     (ORIGIN_FROM_SELF,
      ORIGIN_FROM_SPECIFIC_BONE,
      ORIGIN_FROM_EXTERNAL_NODE);
   for OriginFrom use
     (ORIGIN_FROM_SELF => 0,
      ORIGIN_FROM_SPECIFIC_BONE => 1,
      ORIGIN_FROM_EXTERNAL_NODE => 2);
   for OriginFrom'Size use 64;

   --  A new LookAtModifier3D, like LookAtModifier3D.new () in GDScript.
   function Create return LookAtModifier3D'Class;

   procedure Set_Target_Node (Self : Godot.LookAtModifier3D.LookAtModifier3D; Target_Node : Godot.NodePath);

   function Get_Target_Node (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.NodePath;

   procedure Set_Bone_Name (Self : Godot.LookAtModifier3D.LookAtModifier3D; Bone_Name : Godot.GString);

   function Get_Bone_Name (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.GString;

   procedure Set_Bone (Self : Godot.LookAtModifier3D.LookAtModifier3D; Bone : Integer);

   function Get_Bone (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Integer;

   procedure Set_Forward_Axis
     (Self         : Godot.LookAtModifier3D.LookAtModifier3D;
      Forward_Axis : Godot.SkeletonModifier3D.BoneAxis);

   function Get_Forward_Axis
     (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.SkeletonModifier3D.BoneAxis;

   procedure Set_Primary_Rotation_Axis (Self : Godot.LookAtModifier3D.LookAtModifier3D; Axis : Godot.Vector3_Axis);

   function Get_Primary_Rotation_Axis (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.Vector3_Axis;

   procedure Set_Use_Secondary_Rotation (Self : Godot.LookAtModifier3D.LookAtModifier3D; Enabled : Boolean);

   function Is_Using_Secondary_Rotation (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Boolean;

   procedure Set_Relative (Self : Godot.LookAtModifier3D.LookAtModifier3D; Enabled : Boolean);

   function Is_Relative (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Boolean;

   procedure Set_Origin_Safe_Margin (Self : Godot.LookAtModifier3D.LookAtModifier3D; Margin : Float);

   function Get_Origin_Safe_Margin (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Origin_From
     (Self        : Godot.LookAtModifier3D.LookAtModifier3D;
      Origin_From : Godot.LookAtModifier3D.OriginFrom);

   function Get_Origin_From (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.LookAtModifier3D.OriginFrom;

   procedure Set_Origin_Bone_Name (Self : Godot.LookAtModifier3D.LookAtModifier3D; Bone_Name : Godot.GString);

   function Get_Origin_Bone_Name (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.GString;

   procedure Set_Origin_Bone (Self : Godot.LookAtModifier3D.LookAtModifier3D; Bone : Integer);

   function Get_Origin_Bone (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Integer;

   procedure Set_Origin_External_Node
     (Self          : Godot.LookAtModifier3D.LookAtModifier3D;
      External_Node : Godot.NodePath);

   function Get_Origin_External_Node (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.NodePath;

   procedure Set_Origin_Offset (Self : Godot.LookAtModifier3D.LookAtModifier3D; Offset : Godot.Vector3);

   function Get_Origin_Offset (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.Vector3;

   procedure Set_Duration (Self : Godot.LookAtModifier3D.LookAtModifier3D; Duration : Float);

   function Get_Duration (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Transition_Type
     (Self            : Godot.LookAtModifier3D.LookAtModifier3D;
      Transition_Type : Godot.Tween.TransitionType);

   function Get_Transition_Type (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.Tween.TransitionType;

   procedure Set_Ease_Type (Self : Godot.LookAtModifier3D.LookAtModifier3D; Ease_Type : Godot.Tween.EaseType);

   function Get_Ease_Type (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.Tween.EaseType;

   procedure Set_Use_Angle_Limitation (Self : Godot.LookAtModifier3D.LookAtModifier3D; Enabled : Boolean);

   function Is_Using_Angle_Limitation (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Boolean;

   procedure Set_Symmetry_Limitation (Self : Godot.LookAtModifier3D.LookAtModifier3D; Enabled : Boolean);

   function Is_Limitation_Symmetry (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Boolean;

   procedure Set_Use_Rest_For_Limitation (Self : Godot.LookAtModifier3D.LookAtModifier3D; Enabled : Boolean);

   function Is_Using_Rest_For_Limitation (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Boolean;

   procedure Set_Primary_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D; Angle : Float);

   function Get_Primary_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Primary_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D; Power : Float);

   function Get_Primary_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Primary_Positive_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D; Angle : Float);

   function Get_Primary_Positive_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Primary_Positive_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D; Power : Float);

   function Get_Primary_Positive_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Primary_Negative_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D; Angle : Float);

   function Get_Primary_Negative_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Primary_Negative_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D; Power : Float);

   function Get_Primary_Negative_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Secondary_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D; Angle : Float);

   function Get_Secondary_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Secondary_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D; Power : Float);

   function Get_Secondary_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Secondary_Positive_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D; Angle : Float);

   function Get_Secondary_Positive_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Secondary_Positive_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D; Power : Float);

   function Get_Secondary_Positive_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Secondary_Negative_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D; Angle : Float);

   function Get_Secondary_Negative_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Secondary_Negative_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D; Power : Float);

   function Get_Secondary_Negative_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   function Get_Interpolation_Remaining (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   function Is_Interpolating (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Boolean;

   function Is_Target_Within_Limitation (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Boolean;

   --  Make Extended, an Ada type derived from LookAtModifier3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.LookAtModifier3D.LookAtModifier3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Process_Modification_With_Delta :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Process_Modification :
        access procedure
          (Self : in out Extended) := null;
      Skeleton_Changed :
        access procedure
          (Self         : in out Extended;
           Old_Skeleton : Godot.Skeleton3D.Skeleton3D'Class;
           New_Skeleton : Godot.Skeleton3D.Skeleton3D'Class) := null;
      Validate_Bone_Names :
        access procedure
          (Self : in out Extended) := null;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "LookAtModifier3D", Runs_In_Editor, Notification);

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

end Godot.LookAtModifier3D;
