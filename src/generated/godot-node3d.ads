--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.Node3DGizmo;
limited with Godot.World3D;

package Godot.Node3D is

   type Node3D is new Godot.Node.Node with null record;

   NOTIFICATION_TRANSFORM_CHANGED : constant := 2000;
   NOTIFICATION_ENTER_WORLD : constant := 41;
   NOTIFICATION_EXIT_WORLD : constant := 42;
   NOTIFICATION_VISIBILITY_CHANGED : constant := 43;
   NOTIFICATION_LOCAL_TRANSFORM_CHANGED : constant := 44;

   type RotationEditMode is
     (ROTATION_EDIT_MODE_EULER,
      ROTATION_EDIT_MODE_QUATERNION,
      ROTATION_EDIT_MODE_BASIS);
   for RotationEditMode use
     (ROTATION_EDIT_MODE_EULER => 0,
      ROTATION_EDIT_MODE_QUATERNION => 1,
      ROTATION_EDIT_MODE_BASIS => 2);
   for RotationEditMode'Size use 64;

   --  A new Node3D, like Node3D.new () in GDScript.
   function Create return Node3D'Class;

   procedure Set_Transform (Self : Godot.Node3D.Node3D; Local : Godot.Transform3D);

   function Get_Transform (Self : Godot.Node3D.Node3D) return Godot.Transform3D;

   procedure Set_Position (Self : Godot.Node3D.Node3D; Position : Godot.Vector3);

   function Get_Position (Self : Godot.Node3D.Node3D) return Godot.Vector3;

   procedure Set_Rotation (Self : Godot.Node3D.Node3D; Euler_Radians : Godot.Vector3);

   function Get_Rotation (Self : Godot.Node3D.Node3D) return Godot.Vector3;

   procedure Set_Rotation_Degrees (Self : Godot.Node3D.Node3D; Euler_Degrees : Godot.Vector3);

   function Get_Rotation_Degrees (Self : Godot.Node3D.Node3D) return Godot.Vector3;

   procedure Set_Rotation_Order (Self : Godot.Node3D.Node3D; Order : Godot.Global_Scope.EulerOrder);

   function Get_Rotation_Order (Self : Godot.Node3D.Node3D) return Godot.Global_Scope.EulerOrder;

   procedure Set_Rotation_Edit_Mode (Self : Godot.Node3D.Node3D; Edit_Mode : Godot.Node3D.RotationEditMode);

   function Get_Rotation_Edit_Mode (Self : Godot.Node3D.Node3D) return Godot.Node3D.RotationEditMode;

   procedure Set_Scale (Self : Godot.Node3D.Node3D; Scale : Godot.Vector3);

   function Get_Scale (Self : Godot.Node3D.Node3D) return Godot.Vector3;

   procedure Set_Quaternion (Self : Godot.Node3D.Node3D; Quaternion_Value : Godot.Quaternion);

   function Get_Quaternion (Self : Godot.Node3D.Node3D) return Godot.Quaternion;

   procedure Set_Basis (Self : Godot.Node3D.Node3D; Basis_Value : Godot.Basis);

   function Get_Basis (Self : Godot.Node3D.Node3D) return Godot.Basis;

   procedure Set_Global_Transform (Self : Godot.Node3D.Node3D; Global : Godot.Transform3D);

   function Get_Global_Transform (Self : Godot.Node3D.Node3D) return Godot.Transform3D;

   function Get_Global_Transform_Interpolated (Self : Godot.Node3D.Node3D) return Godot.Transform3D;

   procedure Set_Global_Position (Self : Godot.Node3D.Node3D; Position : Godot.Vector3);

   function Get_Global_Position (Self : Godot.Node3D.Node3D) return Godot.Vector3;

   procedure Set_Global_Basis (Self : Godot.Node3D.Node3D; Basis_Value : Godot.Basis);

   function Get_Global_Basis (Self : Godot.Node3D.Node3D) return Godot.Basis;

   procedure Set_Global_Rotation (Self : Godot.Node3D.Node3D; Euler_Radians : Godot.Vector3);

   function Get_Global_Rotation (Self : Godot.Node3D.Node3D) return Godot.Vector3;

   procedure Set_Global_Rotation_Degrees (Self : Godot.Node3D.Node3D; Euler_Degrees : Godot.Vector3);

   function Get_Global_Rotation_Degrees (Self : Godot.Node3D.Node3D) return Godot.Vector3;

   function Get_Parent_Node_3d (Self : Godot.Node3D.Node3D) return Godot.Node3D.Node3D'Class;

   procedure Set_Ignore_Transform_Notification (Self : Godot.Node3D.Node3D; Enabled : Boolean);

   procedure Set_As_Top_Level (Self : Godot.Node3D.Node3D; Enable : Boolean);

   function Is_Set_As_Top_Level (Self : Godot.Node3D.Node3D) return Boolean;

   procedure Set_Disable_Scale (Self : Godot.Node3D.Node3D; Disable : Boolean);

   function Is_Scale_Disabled (Self : Godot.Node3D.Node3D) return Boolean;

   function Get_World_3d (Self : Godot.Node3D.Node3D) return Godot.World3D.World3D'Class;

   procedure Force_Update_Transform (Self : Godot.Node3D.Node3D);

   procedure Set_Visibility_Parent (Self : Godot.Node3D.Node3D; Path : Godot.NodePath);

   function Get_Visibility_Parent (Self : Godot.Node3D.Node3D) return Godot.NodePath;

   procedure Update_Gizmos (Self : Godot.Node3D.Node3D);

   procedure Add_Gizmo (Self : Godot.Node3D.Node3D; Gizmo : Godot.Node3DGizmo.Node3DGizmo'Class);

   --  Godot types: the result is Array[Node3DGizmo].
   function Get_Gizmos (Self : Godot.Node3D.Node3D) return Godot.GArray;

   procedure Clear_Gizmos (Self : Godot.Node3D.Node3D);

   procedure Set_Subgizmo_Selection
     (Self      : Godot.Node3D.Node3D;
      Gizmo     : Godot.Node3DGizmo.Node3DGizmo'Class;
      Id        : Integer;
      Transform : Godot.Transform3D);

   procedure Clear_Subgizmo_Selection (Self : Godot.Node3D.Node3D);

   procedure Set_Visible (Self : Godot.Node3D.Node3D; Visible : Boolean);

   function Is_Visible (Self : Godot.Node3D.Node3D) return Boolean;

   function Is_Visible_In_Tree (Self : Godot.Node3D.Node3D) return Boolean;

   procedure Show (Self : Godot.Node3D.Node3D);

   procedure Hide (Self : Godot.Node3D.Node3D);

   procedure Set_Notify_Local_Transform (Self : Godot.Node3D.Node3D; Enable : Boolean);

   function Is_Local_Transform_Notification_Enabled (Self : Godot.Node3D.Node3D) return Boolean;

   procedure Set_Notify_Transform (Self : Godot.Node3D.Node3D; Enable : Boolean);

   function Is_Transform_Notification_Enabled (Self : Godot.Node3D.Node3D) return Boolean;

   procedure Rotate
     (Self  : Godot.Node3D.Node3D;
      Axis  : Godot.Vector3;
      Angle : Float);

   procedure Global_Rotate
     (Self  : Godot.Node3D.Node3D;
      Axis  : Godot.Vector3;
      Angle : Float);

   procedure Global_Scale (Self : Godot.Node3D.Node3D; Scale : Godot.Vector3);

   procedure Global_Translate (Self : Godot.Node3D.Node3D; Offset : Godot.Vector3);

   procedure Rotate_Object_Local
     (Self  : Godot.Node3D.Node3D;
      Axis  : Godot.Vector3;
      Angle : Float);

   procedure Scale_Object_Local (Self : Godot.Node3D.Node3D; Scale : Godot.Vector3);

   procedure Translate_Object_Local (Self : Godot.Node3D.Node3D; Offset : Godot.Vector3);

   procedure Rotate_X (Self : Godot.Node3D.Node3D; Angle : Float);

   procedure Rotate_Y (Self : Godot.Node3D.Node3D; Angle : Float);

   procedure Rotate_Z (Self : Godot.Node3D.Node3D; Angle : Float);

   procedure Translate (Self : Godot.Node3D.Node3D; Offset : Godot.Vector3);

   procedure Orthonormalize (Self : Godot.Node3D.Node3D);

   procedure Set_Identity (Self : Godot.Node3D.Node3D);

   procedure Look_At
     (Self            : Godot.Node3D.Node3D;
      Target          : Godot.Vector3;
      Up              : Godot.Vector3 := Godot.Vector3'(0.0, 1.0, 0.0);
      Use_Model_Front : Boolean := False);

   procedure Look_At_From_Position
     (Self            : Godot.Node3D.Node3D;
      Position        : Godot.Vector3;
      Target          : Godot.Vector3;
      Up              : Godot.Vector3 := Godot.Vector3'(0.0, 1.0, 0.0);
      Use_Model_Front : Boolean := False);

   function To_Local (Self : Godot.Node3D.Node3D; Global_Point : Godot.Vector3) return Godot.Vector3;

   function To_Global (Self : Godot.Node3D.Node3D; Local_Point : Godot.Vector3) return Godot.Vector3;

   --  Make Extended, an Ada type derived from Node3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Node3D.Node3D with private;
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

      package Shared is new Godot.Classes (Extended, Name, "Node3D", Runs_In_Editor, Notification);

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

end Godot.Node3D;
