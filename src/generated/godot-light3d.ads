--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Signals;
with Godot.VisualInstance3D;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.Texture2D;

package Godot.Light3D is

   type Light3D is new Godot.VisualInstance3D.VisualInstance3D with null record;

   type Param is
     (PARAM_ENERGY,
      PARAM_INDIRECT_ENERGY,
      PARAM_VOLUMETRIC_FOG_ENERGY,
      PARAM_SPECULAR,
      PARAM_RANGE,
      PARAM_SIZE,
      PARAM_ATTENUATION,
      PARAM_SPOT_ANGLE,
      PARAM_SPOT_ATTENUATION,
      PARAM_SHADOW_MAX_DISTANCE,
      PARAM_SHADOW_SPLIT_1_OFFSET,
      PARAM_SHADOW_SPLIT_2_OFFSET,
      PARAM_SHADOW_SPLIT_3_OFFSET,
      PARAM_SHADOW_FADE_START,
      PARAM_SHADOW_NORMAL_BIAS,
      PARAM_SHADOW_BIAS,
      PARAM_SHADOW_PANCAKE_SIZE,
      PARAM_SHADOW_OPACITY,
      PARAM_SHADOW_BLUR,
      PARAM_TRANSMITTANCE_BIAS,
      PARAM_INTENSITY,
      PARAM_CONTACT_SHADOW_BLUR,
      PARAM_MAX);
   for Param use
     (PARAM_ENERGY => 0,
      PARAM_INDIRECT_ENERGY => 1,
      PARAM_VOLUMETRIC_FOG_ENERGY => 2,
      PARAM_SPECULAR => 3,
      PARAM_RANGE => 4,
      PARAM_SIZE => 5,
      PARAM_ATTENUATION => 6,
      PARAM_SPOT_ANGLE => 7,
      PARAM_SPOT_ATTENUATION => 8,
      PARAM_SHADOW_MAX_DISTANCE => 9,
      PARAM_SHADOW_SPLIT_1_OFFSET => 10,
      PARAM_SHADOW_SPLIT_2_OFFSET => 11,
      PARAM_SHADOW_SPLIT_3_OFFSET => 12,
      PARAM_SHADOW_FADE_START => 13,
      PARAM_SHADOW_NORMAL_BIAS => 14,
      PARAM_SHADOW_BIAS => 15,
      PARAM_SHADOW_PANCAKE_SIZE => 16,
      PARAM_SHADOW_OPACITY => 17,
      PARAM_SHADOW_BLUR => 18,
      PARAM_TRANSMITTANCE_BIAS => 19,
      PARAM_INTENSITY => 20,
      PARAM_CONTACT_SHADOW_BLUR => 21,
      PARAM_MAX => 22);
   for Param'Size use 64;

   type BakeMode is
     (BAKE_DISABLED,
      BAKE_STATIC,
      BAKE_DYNAMIC);
   for BakeMode use
     (BAKE_DISABLED => 0,
      BAKE_STATIC => 1,
      BAKE_DYNAMIC => 2);
   for BakeMode'Size use 64;

   procedure Set_Editor_Only (Self : Godot.Light3D.Light3D; Editor_Only : Boolean);

   function Is_Editor_Only (Self : Godot.Light3D.Light3D) return Boolean;

   procedure Set_Param
     (Self        : Godot.Light3D.Light3D;
      Param_Value : Godot.Light3D.Param;
      Value       : Float);

   function Get_Param (Self : Godot.Light3D.Light3D; Param_Value : Godot.Light3D.Param) return Float;

   procedure Set_Shadow (Self : Godot.Light3D.Light3D; Enabled : Boolean);

   function Has_Shadow (Self : Godot.Light3D.Light3D) return Boolean;

   procedure Set_Negative (Self : Godot.Light3D.Light3D; Enabled : Boolean);

   function Is_Negative (Self : Godot.Light3D.Light3D) return Boolean;

   procedure Set_Cull_Mask (Self : Godot.Light3D.Light3D; Cull_Mask : Interfaces.Unsigned_32);

   function Get_Cull_Mask (Self : Godot.Light3D.Light3D) return Interfaces.Unsigned_32;

   procedure Set_Enable_Distance_Fade (Self : Godot.Light3D.Light3D; Enable : Boolean);

   function Is_Distance_Fade_Enabled (Self : Godot.Light3D.Light3D) return Boolean;

   procedure Set_Distance_Fade_Begin (Self : Godot.Light3D.Light3D; Distance : Float);

   function Get_Distance_Fade_Begin (Self : Godot.Light3D.Light3D) return Float;

   procedure Set_Distance_Fade_Shadow (Self : Godot.Light3D.Light3D; Distance : Float);

   function Get_Distance_Fade_Shadow (Self : Godot.Light3D.Light3D) return Float;

   procedure Set_Distance_Fade_Length (Self : Godot.Light3D.Light3D; Distance : Float);

   function Get_Distance_Fade_Length (Self : Godot.Light3D.Light3D) return Float;

   procedure Set_Color (Self : Godot.Light3D.Light3D; Color_Value : Godot.Color);

   function Get_Color (Self : Godot.Light3D.Light3D) return Godot.Color;

   procedure Set_Shadow_Reverse_Cull_Face (Self : Godot.Light3D.Light3D; Enable : Boolean);

   function Get_Shadow_Reverse_Cull_Face (Self : Godot.Light3D.Light3D) return Boolean;

   procedure Set_Shadow_Caster_Mask (Self : Godot.Light3D.Light3D; Caster_Mask : Interfaces.Unsigned_32);

   function Get_Shadow_Caster_Mask (Self : Godot.Light3D.Light3D) return Interfaces.Unsigned_32;

   procedure Set_Allow_Contact_Shadows (Self : Godot.Light3D.Light3D; Enabled : Boolean);

   function Get_Allow_Contact_Shadows (Self : Godot.Light3D.Light3D) return Boolean;

   procedure Set_Bake_Mode (Self : Godot.Light3D.Light3D; Bake_Mode : Godot.Light3D.BakeMode);

   function Get_Bake_Mode (Self : Godot.Light3D.Light3D) return Godot.Light3D.BakeMode;

   procedure Set_Projector (Self : Godot.Light3D.Light3D; Projector : Godot.Texture2D.Texture2D'Class);

   function Get_Projector (Self : Godot.Light3D.Light3D) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Temperature (Self : Godot.Light3D.Light3D; Temperature : Float);

   function Get_Temperature (Self : Godot.Light3D.Light3D) return Float;

   function Get_Correlated_Color (Self : Godot.Light3D.Light3D) return Godot.Color;

   --  Make Extended, an Ada type derived from Light3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Light3D.Light3D with private;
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

      package Shared is new Godot.Classes (Extended, Name, "Light3D", Runs_In_Editor, Notification);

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

end Godot.Light3D;
