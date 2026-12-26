--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node3D;
with Godot.Signals;
with Interfaces;
limited with Godot.GeometryInstance3D;
limited with Godot.ImporterMesh;
limited with Godot.InputEvent;
limited with Godot.Skin;

package Godot.ImporterMeshInstance3D is

   type ImporterMeshInstance3D is new Godot.Node3D.Node3D with null record;

   --  A new ImporterMeshInstance3D, like ImporterMeshInstance3D.new () in GDScript.
   function Create return ImporterMeshInstance3D'Class;

   procedure Set_Mesh
     (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D;
      Mesh : Godot.ImporterMesh.ImporterMesh'Class);

   function Get_Mesh
     (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D) return Godot.ImporterMesh.ImporterMesh'Class;

   procedure Set_Skin
     (Self       : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D;
      Skin_Value : Godot.Skin.Skin'Class);

   function Get_Skin (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D) return Godot.Skin.Skin'Class;

   procedure Set_Skeleton_Path
     (Self          : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D;
      Skeleton_Path : Godot.NodePath);

   function Get_Skeleton_Path (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D) return Godot.NodePath;

   procedure Set_Layer_Mask
     (Self       : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D;
      Layer_Mask : Interfaces.Unsigned_32);

   function Get_Layer_Mask (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D) return Interfaces.Unsigned_32;

   procedure Set_Cast_Shadows_Setting
     (Self                   : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D;
      Shadow_Casting_Setting : Godot.GeometryInstance3D.ShadowCastingSetting);

   function Get_Cast_Shadows_Setting
     (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D)
     return Godot.GeometryInstance3D.ShadowCastingSetting;

   procedure Set_Visibility_Range_End_Margin
     (Self     : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D;
      Distance : Float);

   function Get_Visibility_Range_End_Margin (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D) return Float;

   procedure Set_Visibility_Range_End (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D; Distance : Float);

   function Get_Visibility_Range_End (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D) return Float;

   procedure Set_Visibility_Range_Begin_Margin
     (Self     : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D;
      Distance : Float);

   function Get_Visibility_Range_Begin_Margin
     (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D) return Float;

   procedure Set_Visibility_Range_Begin
     (Self     : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D;
      Distance : Float);

   function Get_Visibility_Range_Begin (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D) return Float;

   procedure Set_Visibility_Range_Fade_Mode
     (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D;
      Mode : Godot.GeometryInstance3D.VisibilityRangeFadeMode);

   function Get_Visibility_Range_Fade_Mode
     (Self : Godot.ImporterMeshInstance3D.ImporterMeshInstance3D)
     return Godot.GeometryInstance3D.VisibilityRangeFadeMode;

   --  Make Extended, an Ada type derived from ImporterMeshInstance3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ImporterMeshInstance3D.ImporterMeshInstance3D with private;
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

      package Shared is new Godot.Classes (Extended, Name, "ImporterMeshInstance3D", Runs_In_Editor, Notification);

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

end Godot.ImporterMeshInstance3D;
