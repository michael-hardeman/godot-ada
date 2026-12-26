--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node3D;
with Godot.Signals;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.Skin;
limited with Godot.SkinReference;

package Godot.Skeleton3D is

   type Skeleton3D is new Godot.Node3D.Node3D with null record;

   NOTIFICATION_UPDATE_SKELETON : constant := 50;

   type ModifierCallbackModeProcess is
     (MODIFIER_CALLBACK_MODE_PROCESS_PHYSICS,
      MODIFIER_CALLBACK_MODE_PROCESS_IDLE,
      MODIFIER_CALLBACK_MODE_PROCESS_MANUAL);
   for ModifierCallbackModeProcess use
     (MODIFIER_CALLBACK_MODE_PROCESS_PHYSICS => 0,
      MODIFIER_CALLBACK_MODE_PROCESS_IDLE => 1,
      MODIFIER_CALLBACK_MODE_PROCESS_MANUAL => 2);
   for ModifierCallbackModeProcess'Size use 64;

   --  A new Skeleton3D, like Skeleton3D.new () in GDScript.
   function Create return Skeleton3D'Class;

   function Add_Bone (Self : Godot.Skeleton3D.Skeleton3D; Name : Godot.GString) return Integer;

   function Find_Bone (Self : Godot.Skeleton3D.Skeleton3D; Name : Godot.GString) return Integer;

   function Get_Bone_Name (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.GString;

   procedure Set_Bone_Name
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Name     : Godot.GString);

   function Get_Bone_Meta
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Key      : Godot.StringName) return Godot.Variant;

   --  Godot types: the result is Array[StringName].
   function Get_Bone_Meta_List (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.GArray;

   function Has_Bone_Meta
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Key      : Godot.StringName) return Boolean;

   procedure Set_Bone_Meta
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Key      : Godot.StringName;
      Value    : Godot.Variant);

   function Get_Concatenated_Bone_Names (Self : Godot.Skeleton3D.Skeleton3D) return Godot.StringName;

   function Get_Bone_Parent (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Integer;

   procedure Set_Bone_Parent
     (Self       : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx   : Integer;
      Parent_Idx : Integer);

   function Get_Bone_Count (Self : Godot.Skeleton3D.Skeleton3D) return Integer;

   function Get_Version (Self : Godot.Skeleton3D.Skeleton3D) return Interfaces.Unsigned_64;

   procedure Unparent_Bone_And_Rest (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer);

   function Get_Bone_Children (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.PackedInt32Array;

   function Get_Parentless_Bones (Self : Godot.Skeleton3D.Skeleton3D) return Godot.PackedInt32Array;

   function Get_Bone_Rest (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Transform3D;

   procedure Set_Bone_Rest
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Rest     : Godot.Transform3D);

   function Get_Bone_Global_Rest (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Transform3D;

   function Create_Skin_From_Rest_Transforms (Self : Godot.Skeleton3D.Skeleton3D) return Godot.Skin.Skin'Class;

   function Register_Skin
     (Self       : Godot.Skeleton3D.Skeleton3D;
      Skin_Value : Godot.Skin.Skin'Class) return Godot.SkinReference.SkinReference'Class;

   procedure Localize_Rests (Self : Godot.Skeleton3D.Skeleton3D);

   procedure Clear_Bones (Self : Godot.Skeleton3D.Skeleton3D);

   function Get_Bone_Pose (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Transform3D;

   procedure Set_Bone_Pose
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Pose     : Godot.Transform3D);

   procedure Set_Bone_Pose_Position
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Position : Godot.Vector3);

   procedure Set_Bone_Pose_Rotation
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Rotation : Godot.Quaternion);

   procedure Set_Bone_Pose_Scale
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Scale    : Godot.Vector3);

   function Get_Bone_Pose_Position (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Vector3;

   function Get_Bone_Pose_Rotation (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Quaternion;

   function Get_Bone_Pose_Scale (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Vector3;

   procedure Set_Bone_Skin_Scale
     (Self       : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx   : Integer;
      Skin_Scale : Godot.Vector3);

   function Get_Bone_Skin_Scale (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Vector3;

   procedure Reset_Bone_Pose
     (Self                  : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx              : Integer;
      Reset_Bone_Skin_Scale : Boolean := False);

   procedure Reset_Bone_Poses (Self : Godot.Skeleton3D.Skeleton3D; Reset_Bone_Skin_Scale : Boolean := False);

   function Is_Bone_Enabled (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Boolean;

   procedure Set_Bone_Enabled
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Enabled  : Boolean := True);

   function Get_Bone_Global_Pose (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer) return Godot.Transform3D;

   procedure Set_Bone_Global_Pose
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer;
      Pose     : Godot.Transform3D);

   procedure Force_Update_All_Bone_Transforms (Self : Godot.Skeleton3D.Skeleton3D);

   procedure Force_Update_Bone_Child_Transform (Self : Godot.Skeleton3D.Skeleton3D; Bone_Idx : Integer);

   procedure Set_Motion_Scale (Self : Godot.Skeleton3D.Skeleton3D; Motion_Scale : Float);

   function Get_Motion_Scale (Self : Godot.Skeleton3D.Skeleton3D) return Float;

   procedure Set_Show_Rest_Only (Self : Godot.Skeleton3D.Skeleton3D; Enabled : Boolean);

   function Is_Show_Rest_Only (Self : Godot.Skeleton3D.Skeleton3D) return Boolean;

   procedure Set_Modifier_Callback_Mode_Process
     (Self : Godot.Skeleton3D.Skeleton3D;
      Mode : Godot.Skeleton3D.ModifierCallbackModeProcess);

   function Get_Modifier_Callback_Mode_Process
     (Self : Godot.Skeleton3D.Skeleton3D) return Godot.Skeleton3D.ModifierCallbackModeProcess;

   procedure Advance (Self : Godot.Skeleton3D.Skeleton3D; Delta_Value : Long_Float);

   procedure Clear_Bones_Global_Pose_Override (Self : Godot.Skeleton3D.Skeleton3D);

   procedure Set_Bone_Global_Pose_Override
     (Self       : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx   : Integer;
      Pose       : Godot.Transform3D;
      Amount     : Float;
      Persistent : Boolean := False);

   function Get_Bone_Global_Pose_Override
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer) return Godot.Transform3D;

   function Get_Bone_Global_Pose_No_Override
     (Self     : Godot.Skeleton3D.Skeleton3D;
      Bone_Idx : Integer) return Godot.Transform3D;

   procedure Set_Animate_Physical_Bones (Self : Godot.Skeleton3D.Skeleton3D; Enabled : Boolean);

   function Get_Animate_Physical_Bones (Self : Godot.Skeleton3D.Skeleton3D) return Boolean;

   procedure Physical_Bones_Stop_Simulation (Self : Godot.Skeleton3D.Skeleton3D);

   --  Godot types: Bones is Array[StringName].
   procedure Physical_Bones_Start_Simulation
     (Self  : Godot.Skeleton3D.Skeleton3D;
      Bones : Godot.GArray := Godot.Empty);

   procedure Physical_Bones_Add_Collision_Exception (Self : Godot.Skeleton3D.Skeleton3D; Exception_Value : Godot.RID);

   procedure Physical_Bones_Remove_Collision_Exception
     (Self            : Godot.Skeleton3D.Skeleton3D;
      Exception_Value : Godot.RID);

   --  Make Extended, an Ada type derived from Skeleton3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Skeleton3D.Skeleton3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

      package Shared is new Godot.Classes (Extended, Name, "Skeleton3D", Runs_In_Editor, Notification);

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

end Godot.Skeleton3D;
