--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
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
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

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

      --  Typed forms of Add_Property and Add_Method, for Ada values instead of Variants. A Value, Argument_N
      --  or Result_Type needs To_Variant and From_Variant, which default to the ones visible where you
      --  instantiate (Godot has them for Boolean, Long_Long_Integer, Long_Float, String, Wrapper'Class and
      --  the built-ins); Kind, Kind_N and Result_Kind are their Variant_Type. Instantiate at library level:
      --
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Typed_Property
      --       (Long_Float, TYPE_FLOAT, Speed, Set_Speed);
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, TYPE_FLOAT, Boolean, TYPE_BOOL, Jump);
      --     ...  after Register: Speed_Property.Add ("speed"); Jump_Method.Add ("jump", "height");
      --
      --  More arguments, defaults and static methods take the Variant forms.
      generic
         type Value (<>) is private;
         Kind : Godot.Variant_Type;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
      package Typed_Property is
         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);
      end Typed_Property;

      generic
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended) return Result_Type;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_0 is
         procedure Add (Method_Name : Standard.String);
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Function_2;

      generic
         with procedure Call (Self : in out Extended);
      package Procedure_0 is
         procedure Add (Method_Name : Standard.String);
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      package Procedure_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      package Procedure_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Procedure_2;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Light3D;
