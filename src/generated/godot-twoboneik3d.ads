--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.IKModifier3D;
with Godot.Signals;
with Godot.SkeletonModifier3D;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;

package Godot.TwoBoneIK3D is

   type TwoBoneIK3D is new Godot.IKModifier3D.IKModifier3D with null record;

   --  A new TwoBoneIK3D, like TwoBoneIK3D.new () in GDScript.
   function Create return TwoBoneIK3D'Class;

   procedure Set_Target_Node
     (Self        : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index       : Integer;
      Target_Node : Godot.NodePath);

   function Get_Target_Node (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Godot.NodePath;

   procedure Set_Pole_Node
     (Self      : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index     : Integer;
      Pole_Node : Godot.NodePath);

   function Get_Pole_Node (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Godot.NodePath;

   procedure Set_Root_Bone_Name
     (Self      : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index     : Integer;
      Bone_Name : Godot.GString);

   function Get_Root_Bone_Name (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Godot.GString;

   procedure Set_Root_Bone
     (Self  : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index : Integer;
      Bone  : Integer);

   function Get_Root_Bone (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Integer;

   procedure Set_Middle_Bone_Name
     (Self      : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index     : Integer;
      Bone_Name : Godot.GString);

   function Get_Middle_Bone_Name (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Godot.GString;

   procedure Set_Middle_Bone
     (Self  : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index : Integer;
      Bone  : Integer);

   function Get_Middle_Bone (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Integer;

   procedure Set_Pole_Direction
     (Self      : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index     : Integer;
      Direction : Godot.SkeletonModifier3D.SecondaryDirection);

   function Get_Pole_Direction
     (Self  : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index : Integer) return Godot.SkeletonModifier3D.SecondaryDirection;

   procedure Set_Pole_Direction_Vector
     (Self   : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index  : Integer;
      Vector : Godot.Vector3);

   function Get_Pole_Direction_Vector (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Godot.Vector3;

   procedure Set_End_Bone_Name
     (Self      : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index     : Integer;
      Bone_Name : Godot.GString);

   function Get_End_Bone_Name (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Godot.GString;

   procedure Set_End_Bone
     (Self  : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index : Integer;
      Bone  : Integer);

   function Get_End_Bone (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Integer;

   procedure Set_Use_Virtual_End
     (Self    : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Using_Virtual_End (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Boolean;

   procedure Set_Extend_End_Bone
     (Self    : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_End_Bone_Extended (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Boolean;

   procedure Set_End_Bone_Direction
     (Self           : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index          : Integer;
      Bone_Direction : Godot.SkeletonModifier3D.BoneDirection);

   function Get_End_Bone_Direction
     (Self  : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index : Integer) return Godot.SkeletonModifier3D.BoneDirection;

   procedure Set_End_Bone_Length
     (Self   : Godot.TwoBoneIK3D.TwoBoneIK3D;
      Index  : Integer;
      Length : Float);

   function Get_End_Bone_Length (Self : Godot.TwoBoneIK3D.TwoBoneIK3D; Index : Integer) return Float;

   --  Make Extended, an Ada type derived from TwoBoneIK3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TwoBoneIK3D.TwoBoneIK3D with private;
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

      package Shared is new Godot.Classes (Extended, Name, "TwoBoneIK3D", Runs_In_Editor, Notification);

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

end Godot.TwoBoneIK3D;
