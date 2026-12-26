--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.CollisionObject3D;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Signals;
limited with Godot.Camera3D;
limited with Godot.InputEvent;

package Godot.Area3D is

   type Area3D is new Godot.CollisionObject3D.CollisionObject3D with null record;

   type SpaceOverride is
     (SPACE_OVERRIDE_DISABLED,
      SPACE_OVERRIDE_COMBINE,
      SPACE_OVERRIDE_COMBINE_REPLACE,
      SPACE_OVERRIDE_REPLACE,
      SPACE_OVERRIDE_REPLACE_COMBINE);
   for SpaceOverride use
     (SPACE_OVERRIDE_DISABLED => 0,
      SPACE_OVERRIDE_COMBINE => 1,
      SPACE_OVERRIDE_COMBINE_REPLACE => 2,
      SPACE_OVERRIDE_REPLACE => 3,
      SPACE_OVERRIDE_REPLACE_COMBINE => 4);
   for SpaceOverride'Size use 64;

   --  A new Area3D, like Area3D.new () in GDScript.
   function Create return Area3D'Class;

   procedure Set_Gravity_Space_Override_Mode
     (Self                : Godot.Area3D.Area3D;
      Space_Override_Mode : Godot.Area3D.SpaceOverride);

   function Get_Gravity_Space_Override_Mode (Self : Godot.Area3D.Area3D) return Godot.Area3D.SpaceOverride;

   procedure Set_Gravity_Is_Point (Self : Godot.Area3D.Area3D; Enable : Boolean);

   function Is_Gravity_A_Point (Self : Godot.Area3D.Area3D) return Boolean;

   procedure Set_Gravity_Point_Unit_Distance (Self : Godot.Area3D.Area3D; Distance_Scale : Float);

   function Get_Gravity_Point_Unit_Distance (Self : Godot.Area3D.Area3D) return Float;

   procedure Set_Gravity_Point_Center (Self : Godot.Area3D.Area3D; Center : Godot.Vector3);

   function Get_Gravity_Point_Center (Self : Godot.Area3D.Area3D) return Godot.Vector3;

   procedure Set_Gravity_Direction (Self : Godot.Area3D.Area3D; Direction : Godot.Vector3);

   function Get_Gravity_Direction (Self : Godot.Area3D.Area3D) return Godot.Vector3;

   procedure Set_Gravity (Self : Godot.Area3D.Area3D; Gravity : Float);

   function Get_Gravity (Self : Godot.Area3D.Area3D) return Float;

   procedure Set_Linear_Damp_Space_Override_Mode
     (Self                : Godot.Area3D.Area3D;
      Space_Override_Mode : Godot.Area3D.SpaceOverride);

   function Get_Linear_Damp_Space_Override_Mode (Self : Godot.Area3D.Area3D) return Godot.Area3D.SpaceOverride;

   procedure Set_Angular_Damp_Space_Override_Mode
     (Self                : Godot.Area3D.Area3D;
      Space_Override_Mode : Godot.Area3D.SpaceOverride);

   function Get_Angular_Damp_Space_Override_Mode (Self : Godot.Area3D.Area3D) return Godot.Area3D.SpaceOverride;

   procedure Set_Angular_Damp (Self : Godot.Area3D.Area3D; Angular_Damp : Float);

   function Get_Angular_Damp (Self : Godot.Area3D.Area3D) return Float;

   procedure Set_Linear_Damp (Self : Godot.Area3D.Area3D; Linear_Damp : Float);

   function Get_Linear_Damp (Self : Godot.Area3D.Area3D) return Float;

   procedure Set_Priority (Self : Godot.Area3D.Area3D; Priority : Integer);

   function Get_Priority (Self : Godot.Area3D.Area3D) return Integer;

   procedure Set_Wind_Force_Magnitude (Self : Godot.Area3D.Area3D; Wind_Force_Magnitude : Float);

   function Get_Wind_Force_Magnitude (Self : Godot.Area3D.Area3D) return Float;

   procedure Set_Wind_Attenuation_Factor (Self : Godot.Area3D.Area3D; Wind_Attenuation_Factor : Float);

   function Get_Wind_Attenuation_Factor (Self : Godot.Area3D.Area3D) return Float;

   procedure Set_Wind_Source_Path (Self : Godot.Area3D.Area3D; Wind_Source_Path : Godot.NodePath);

   function Get_Wind_Source_Path (Self : Godot.Area3D.Area3D) return Godot.NodePath;

   procedure Set_Monitorable (Self : Godot.Area3D.Area3D; Enable : Boolean);

   function Is_Monitorable (Self : Godot.Area3D.Area3D) return Boolean;

   procedure Set_Monitoring (Self : Godot.Area3D.Area3D; Enable : Boolean);

   function Is_Monitoring (Self : Godot.Area3D.Area3D) return Boolean;

   --  Godot types: the result is Array[Node3D].
   function Get_Overlapping_Bodies (Self : Godot.Area3D.Area3D) return Godot.GArray;

   --  Godot types: the result is Array[Area3D].
   function Get_Overlapping_Areas (Self : Godot.Area3D.Area3D) return Godot.GArray;

   function Has_Overlapping_Bodies (Self : Godot.Area3D.Area3D) return Boolean;

   function Has_Overlapping_Areas (Self : Godot.Area3D.Area3D) return Boolean;

   function Overlaps_Body (Self : Godot.Area3D.Area3D; Body_Value : Godot.Node.Node'Class) return Boolean;

   function Overlaps_Area (Self : Godot.Area3D.Area3D; Area : Godot.Node.Node'Class) return Boolean;

   procedure Set_Audio_Bus_Override (Self : Godot.Area3D.Area3D; Enable : Boolean);

   function Is_Overriding_Audio_Bus (Self : Godot.Area3D.Area3D) return Boolean;

   procedure Set_Audio_Bus_Name (Self : Godot.Area3D.Area3D; Name : Godot.StringName);

   function Get_Audio_Bus_Name (Self : Godot.Area3D.Area3D) return Godot.StringName;

   procedure Set_Use_Reverb_Bus (Self : Godot.Area3D.Area3D; Enable : Boolean);

   function Is_Using_Reverb_Bus (Self : Godot.Area3D.Area3D) return Boolean;

   procedure Set_Reverb_Bus_Name (Self : Godot.Area3D.Area3D; Name : Godot.StringName);

   function Get_Reverb_Bus_Name (Self : Godot.Area3D.Area3D) return Godot.StringName;

   procedure Set_Reverb_Amount (Self : Godot.Area3D.Area3D; Amount : Float);

   function Get_Reverb_Amount (Self : Godot.Area3D.Area3D) return Float;

   procedure Set_Reverb_Uniformity (Self : Godot.Area3D.Area3D; Amount : Float);

   function Get_Reverb_Uniformity (Self : Godot.Area3D.Area3D) return Float;

   --  Make Extended, an Ada type derived from Area3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Area3D.Area3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Input_Event :
        access procedure
          (Self           : in out Extended;
           Camera         : Godot.Camera3D.Camera3D'Class;
           Event          : Godot.InputEvent.InputEvent'Class;
           Event_Position : Godot.Vector3;
           Normal         : Godot.Vector3;
           Shape_Idx      : Integer) := null;
      Mouse_Enter :
        access procedure
          (Self : in out Extended) := null;
      Mouse_Exit :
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

      package Shared is new Godot.Classes (Extended, Name, "Area3D", Runs_In_Editor, Notification);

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

end Godot.Area3D;
