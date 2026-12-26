--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node3D;
with Godot.Signals;
with Interfaces;
limited with Godot.CameraAttributes;
limited with Godot.Compositor;
limited with Godot.Environment;
limited with Godot.InputEvent;

package Godot.Camera3D is

   type Camera3D is new Godot.Node3D.Node3D with null record;

   type ProjectionType is
     (PROJECTION_PERSPECTIVE,
      PROJECTION_ORTHOGONAL,
      PROJECTION_FRUSTUM);
   for ProjectionType use
     (PROJECTION_PERSPECTIVE => 0,
      PROJECTION_ORTHOGONAL => 1,
      PROJECTION_FRUSTUM => 2);
   for ProjectionType'Size use 64;

   type KeepAspect is
     (KEEP_WIDTH,
      KEEP_HEIGHT);
   for KeepAspect use
     (KEEP_WIDTH => 0,
      KEEP_HEIGHT => 1);
   for KeepAspect'Size use 64;

   type DopplerTracking is
     (DOPPLER_TRACKING_DISABLED,
      DOPPLER_TRACKING_IDLE_STEP,
      DOPPLER_TRACKING_PHYSICS_STEP);
   for DopplerTracking use
     (DOPPLER_TRACKING_DISABLED => 0,
      DOPPLER_TRACKING_IDLE_STEP => 1,
      DOPPLER_TRACKING_PHYSICS_STEP => 2);
   for DopplerTracking'Size use 64;

   --  A new Camera3D, like Camera3D.new () in GDScript.
   function Create return Camera3D'Class;

   function Project_Ray_Normal (Self : Godot.Camera3D.Camera3D; Screen_Point : Godot.Vector2) return Godot.Vector3;

   function Project_Local_Ray_Normal
     (Self         : Godot.Camera3D.Camera3D;
      Screen_Point : Godot.Vector2) return Godot.Vector3;

   function Project_Ray_Origin (Self : Godot.Camera3D.Camera3D; Screen_Point : Godot.Vector2) return Godot.Vector3;

   function Unproject_Position (Self : Godot.Camera3D.Camera3D; World_Point : Godot.Vector3) return Godot.Vector2;

   function Is_Position_Behind (Self : Godot.Camera3D.Camera3D; World_Point : Godot.Vector3) return Boolean;

   function Project_Position
     (Self         : Godot.Camera3D.Camera3D;
      Screen_Point : Godot.Vector2;
      Z_Depth      : Float) return Godot.Vector3;

   procedure Set_Perspective
     (Self   : Godot.Camera3D.Camera3D;
      Fov    : Float;
      Z_Near : Float;
      Z_Far  : Float);

   procedure Set_Orthogonal
     (Self   : Godot.Camera3D.Camera3D;
      Size   : Float;
      Z_Near : Float;
      Z_Far  : Float);

   procedure Set_Frustum
     (Self   : Godot.Camera3D.Camera3D;
      Size   : Float;
      Offset : Godot.Vector2;
      Z_Near : Float;
      Z_Far  : Float);

   procedure Make_Current (Self : Godot.Camera3D.Camera3D);

   procedure Clear_Current (Self : Godot.Camera3D.Camera3D; Enable_Next : Boolean := True);

   procedure Set_Current (Self : Godot.Camera3D.Camera3D; Enabled : Boolean);

   function Is_Current (Self : Godot.Camera3D.Camera3D) return Boolean;

   function Get_Camera_Transform (Self : Godot.Camera3D.Camera3D) return Godot.Transform3D;

   function Get_Camera_Projection (Self : Godot.Camera3D.Camera3D) return Godot.Projection;

   function Get_Fov (Self : Godot.Camera3D.Camera3D) return Float;

   function Get_Frustum_Offset (Self : Godot.Camera3D.Camera3D) return Godot.Vector2;

   function Get_Size (Self : Godot.Camera3D.Camera3D) return Float;

   function Get_Far (Self : Godot.Camera3D.Camera3D) return Float;

   function Get_Near (Self : Godot.Camera3D.Camera3D) return Float;

   procedure Set_Fov (Self : Godot.Camera3D.Camera3D; Fov : Float);

   procedure Set_Frustum_Offset (Self : Godot.Camera3D.Camera3D; Offset : Godot.Vector2);

   procedure Set_Size (Self : Godot.Camera3D.Camera3D; Size : Float);

   procedure Set_Far (Self : Godot.Camera3D.Camera3D; Far : Float);

   procedure Set_Near (Self : Godot.Camera3D.Camera3D; Near : Float);

   function Get_Projection (Self : Godot.Camera3D.Camera3D) return Godot.Camera3D.ProjectionType;

   procedure Set_Projection (Self : Godot.Camera3D.Camera3D; Mode : Godot.Camera3D.ProjectionType);

   procedure Set_H_Offset (Self : Godot.Camera3D.Camera3D; Offset : Float);

   function Get_H_Offset (Self : Godot.Camera3D.Camera3D) return Float;

   procedure Set_V_Offset (Self : Godot.Camera3D.Camera3D; Offset : Float);

   function Get_V_Offset (Self : Godot.Camera3D.Camera3D) return Float;

   procedure Set_Cull_Mask (Self : Godot.Camera3D.Camera3D; Mask : Interfaces.Unsigned_32);

   function Get_Cull_Mask (Self : Godot.Camera3D.Camera3D) return Interfaces.Unsigned_32;

   procedure Set_Environment (Self : Godot.Camera3D.Camera3D; Env : Godot.Environment.Environment'Class);

   function Get_Environment (Self : Godot.Camera3D.Camera3D) return Godot.Environment.Environment'Class;

   procedure Set_Attributes (Self : Godot.Camera3D.Camera3D; Env : Godot.CameraAttributes.CameraAttributes'Class);

   function Get_Attributes (Self : Godot.Camera3D.Camera3D) return Godot.CameraAttributes.CameraAttributes'Class;

   procedure Set_Compositor (Self : Godot.Camera3D.Camera3D; Compositor_Value : Godot.Compositor.Compositor'Class);

   function Get_Compositor (Self : Godot.Camera3D.Camera3D) return Godot.Compositor.Compositor'Class;

   procedure Set_Keep_Aspect_Mode (Self : Godot.Camera3D.Camera3D; Mode : Godot.Camera3D.KeepAspect);

   function Get_Keep_Aspect_Mode (Self : Godot.Camera3D.Camera3D) return Godot.Camera3D.KeepAspect;

   procedure Set_Doppler_Tracking (Self : Godot.Camera3D.Camera3D; Mode : Godot.Camera3D.DopplerTracking);

   function Get_Doppler_Tracking (Self : Godot.Camera3D.Camera3D) return Godot.Camera3D.DopplerTracking;

   --  Godot types: the result is Array[Plane].
   function Get_Frustum (Self : Godot.Camera3D.Camera3D) return Godot.GArray;

   function Is_Position_In_Frustum (Self : Godot.Camera3D.Camera3D; World_Point : Godot.Vector3) return Boolean;

   function Get_Camera_Rid (Self : Godot.Camera3D.Camera3D) return Godot.RID;

   function Get_Pyramid_Shape_Rid (Self : Godot.Camera3D.Camera3D) return Godot.RID;

   procedure Set_Cull_Mask_Value
     (Self         : Godot.Camera3D.Camera3D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Cull_Mask_Value (Self : Godot.Camera3D.Camera3D; Layer_Number : Integer) return Boolean;

   --  Make Extended, an Ada type derived from Camera3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Camera3D.Camera3D with private;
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

      package Shared is new Godot.Classes (Extended, Name, "Camera3D", Runs_In_Editor, Notification);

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

end Godot.Camera3D;
