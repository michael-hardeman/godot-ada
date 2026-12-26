--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.GeometryInstance3D;
with Godot.Global_Scope;
with Godot.Signals;
limited with Godot.BaseMaterial3D;
limited with Godot.InputEvent;
limited with Godot.TriangleMesh;

package Godot.SpriteBase3D is

   type SpriteBase3D is new Godot.GeometryInstance3D.GeometryInstance3D with null record;

   type DrawFlags is
     (FLAG_TRANSPARENT,
      FLAG_SHADED,
      FLAG_DOUBLE_SIDED,
      FLAG_DISABLE_DEPTH_TEST,
      FLAG_FIXED_SIZE,
      FLAG_MAX);
   for DrawFlags use
     (FLAG_TRANSPARENT => 0,
      FLAG_SHADED => 1,
      FLAG_DOUBLE_SIDED => 2,
      FLAG_DISABLE_DEPTH_TEST => 3,
      FLAG_FIXED_SIZE => 4,
      FLAG_MAX => 5);
   for DrawFlags'Size use 64;

   type AlphaCutMode is
     (ALPHA_CUT_DISABLED,
      ALPHA_CUT_DISCARD,
      ALPHA_CUT_OPAQUE_PREPASS,
      ALPHA_CUT_HASH);
   for AlphaCutMode use
     (ALPHA_CUT_DISABLED => 0,
      ALPHA_CUT_DISCARD => 1,
      ALPHA_CUT_OPAQUE_PREPASS => 2,
      ALPHA_CUT_HASH => 3);
   for AlphaCutMode'Size use 64;

   procedure Set_Centered (Self : Godot.SpriteBase3D.SpriteBase3D; Centered : Boolean);

   function Is_Centered (Self : Godot.SpriteBase3D.SpriteBase3D) return Boolean;

   procedure Set_Offset (Self : Godot.SpriteBase3D.SpriteBase3D; Offset : Godot.Vector2);

   function Get_Offset (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.Vector2;

   procedure Set_Flip_H (Self : Godot.SpriteBase3D.SpriteBase3D; Flip_H : Boolean);

   function Is_Flipped_H (Self : Godot.SpriteBase3D.SpriteBase3D) return Boolean;

   procedure Set_Flip_V (Self : Godot.SpriteBase3D.SpriteBase3D; Flip_V : Boolean);

   function Is_Flipped_V (Self : Godot.SpriteBase3D.SpriteBase3D) return Boolean;

   procedure Set_Modulate (Self : Godot.SpriteBase3D.SpriteBase3D; Modulate : Godot.Color);

   function Get_Modulate (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.Color;

   procedure Set_Render_Priority (Self : Godot.SpriteBase3D.SpriteBase3D; Priority : Integer);

   function Get_Render_Priority (Self : Godot.SpriteBase3D.SpriteBase3D) return Integer;

   procedure Set_Pixel_Size (Self : Godot.SpriteBase3D.SpriteBase3D; Pixel_Size : Float);

   function Get_Pixel_Size (Self : Godot.SpriteBase3D.SpriteBase3D) return Float;

   procedure Set_Axis (Self : Godot.SpriteBase3D.SpriteBase3D; Axis : Godot.Vector3_Axis);

   function Get_Axis (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.Vector3_Axis;

   procedure Set_Draw_Flag
     (Self    : Godot.SpriteBase3D.SpriteBase3D;
      Flag    : Godot.SpriteBase3D.DrawFlags;
      Enabled : Boolean);

   function Get_Draw_Flag
     (Self : Godot.SpriteBase3D.SpriteBase3D;
      Flag : Godot.SpriteBase3D.DrawFlags) return Boolean;

   procedure Set_Alpha_Cut_Mode (Self : Godot.SpriteBase3D.SpriteBase3D; Mode : Godot.SpriteBase3D.AlphaCutMode);

   function Get_Alpha_Cut_Mode (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.SpriteBase3D.AlphaCutMode;

   procedure Set_Alpha_Scissor_Threshold (Self : Godot.SpriteBase3D.SpriteBase3D; Threshold : Float);

   function Get_Alpha_Scissor_Threshold (Self : Godot.SpriteBase3D.SpriteBase3D) return Float;

   procedure Set_Alpha_Hash_Scale (Self : Godot.SpriteBase3D.SpriteBase3D; Threshold : Float);

   function Get_Alpha_Hash_Scale (Self : Godot.SpriteBase3D.SpriteBase3D) return Float;

   procedure Set_Alpha_Antialiasing
     (Self     : Godot.SpriteBase3D.SpriteBase3D;
      Alpha_Aa : Godot.BaseMaterial3D.AlphaAntiAliasing);

   function Get_Alpha_Antialiasing
     (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.BaseMaterial3D.AlphaAntiAliasing;

   procedure Set_Alpha_Antialiasing_Edge (Self : Godot.SpriteBase3D.SpriteBase3D; Edge : Float);

   function Get_Alpha_Antialiasing_Edge (Self : Godot.SpriteBase3D.SpriteBase3D) return Float;

   procedure Set_Billboard_Mode (Self : Godot.SpriteBase3D.SpriteBase3D; Mode : Godot.BaseMaterial3D.BillboardMode);

   function Get_Billboard_Mode (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.BaseMaterial3D.BillboardMode;

   procedure Set_Texture_Filter (Self : Godot.SpriteBase3D.SpriteBase3D; Mode : Godot.BaseMaterial3D.TextureFilter);

   function Get_Texture_Filter (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.BaseMaterial3D.TextureFilter;

   function Get_Item_Rect (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.Rect2;

   function Generate_Triangle_Mesh
     (Self : Godot.SpriteBase3D.SpriteBase3D) return Godot.TriangleMesh.TriangleMesh'Class;

   --  Make Extended, an Ada type derived from SpriteBase3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SpriteBase3D.SpriteBase3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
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

      package Shared is new Godot.Classes (Extended, Name, "SpriteBase3D", Runs_In_Editor, Notification);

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

end Godot.SpriteBase3D;
