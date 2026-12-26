--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Signals;
with Godot.VisualInstance3D;
limited with Godot.InputEvent;
limited with Godot.Material;

package Godot.GeometryInstance3D is

   type GeometryInstance3D is new Godot.VisualInstance3D.VisualInstance3D with null record;

   type ShadowCastingSetting is
     (SHADOW_CASTING_SETTING_OFF,
      SHADOW_CASTING_SETTING_ON,
      SHADOW_CASTING_SETTING_DOUBLE_SIDED,
      SHADOW_CASTING_SETTING_SHADOWS_ONLY);
   for ShadowCastingSetting use
     (SHADOW_CASTING_SETTING_OFF => 0,
      SHADOW_CASTING_SETTING_ON => 1,
      SHADOW_CASTING_SETTING_DOUBLE_SIDED => 2,
      SHADOW_CASTING_SETTING_SHADOWS_ONLY => 3);
   for ShadowCastingSetting'Size use 64;

   type GIMode is
     (GI_MODE_DISABLED,
      GI_MODE_STATIC,
      GI_MODE_DYNAMIC);
   for GIMode use
     (GI_MODE_DISABLED => 0,
      GI_MODE_STATIC => 1,
      GI_MODE_DYNAMIC => 2);
   for GIMode'Size use 64;

   type LightmapScale is
     (LIGHTMAP_SCALE_1X,
      LIGHTMAP_SCALE_2X,
      LIGHTMAP_SCALE_4X,
      LIGHTMAP_SCALE_8X,
      LIGHTMAP_SCALE_MAX);
   for LightmapScale use
     (LIGHTMAP_SCALE_1X => 0,
      LIGHTMAP_SCALE_2X => 1,
      LIGHTMAP_SCALE_4X => 2,
      LIGHTMAP_SCALE_8X => 3,
      LIGHTMAP_SCALE_MAX => 4);
   for LightmapScale'Size use 64;

   type VisibilityRangeFadeMode is
     (VISIBILITY_RANGE_FADE_DISABLED,
      VISIBILITY_RANGE_FADE_SELF,
      VISIBILITY_RANGE_FADE_DEPENDENCIES);
   for VisibilityRangeFadeMode use
     (VISIBILITY_RANGE_FADE_DISABLED => 0,
      VISIBILITY_RANGE_FADE_SELF => 1,
      VISIBILITY_RANGE_FADE_DEPENDENCIES => 2);
   for VisibilityRangeFadeMode'Size use 64;

   --  A new GeometryInstance3D, like GeometryInstance3D.new () in GDScript.
   function Create return GeometryInstance3D'Class;

   procedure Set_Material_Override
     (Self           : Godot.GeometryInstance3D.GeometryInstance3D;
      Material_Value : Godot.Material.Material'Class);

   function Get_Material_Override
     (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.Material.Material'Class;

   procedure Set_Material_Overlay
     (Self           : Godot.GeometryInstance3D.GeometryInstance3D;
      Material_Value : Godot.Material.Material'Class);

   function Get_Material_Overlay
     (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.Material.Material'Class;

   procedure Set_Cast_Shadows_Setting
     (Self                   : Godot.GeometryInstance3D.GeometryInstance3D;
      Shadow_Casting_Setting : Godot.GeometryInstance3D.ShadowCastingSetting);

   function Get_Cast_Shadows_Setting
     (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.GeometryInstance3D.ShadowCastingSetting;

   procedure Set_Lod_Bias (Self : Godot.GeometryInstance3D.GeometryInstance3D; Bias : Float);

   function Get_Lod_Bias (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   procedure Set_Transparency (Self : Godot.GeometryInstance3D.GeometryInstance3D; Transparency : Float);

   function Get_Transparency (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   procedure Set_Visibility_Range_End_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D; Distance : Float);

   function Get_Visibility_Range_End_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   procedure Set_Visibility_Range_End (Self : Godot.GeometryInstance3D.GeometryInstance3D; Distance : Float);

   function Get_Visibility_Range_End (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   procedure Set_Visibility_Range_Begin_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D; Distance : Float);

   function Get_Visibility_Range_Begin_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   procedure Set_Visibility_Range_Begin (Self : Godot.GeometryInstance3D.GeometryInstance3D; Distance : Float);

   function Get_Visibility_Range_Begin (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   procedure Set_Visibility_Range_Fade_Mode
     (Self : Godot.GeometryInstance3D.GeometryInstance3D;
      Mode : Godot.GeometryInstance3D.VisibilityRangeFadeMode);

   function Get_Visibility_Range_Fade_Mode
     (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.GeometryInstance3D.VisibilityRangeFadeMode;

   procedure Set_Instance_Shader_Parameter
     (Self  : Godot.GeometryInstance3D.GeometryInstance3D;
      Name  : Godot.StringName;
      Value : Godot.Variant);

   function Get_Instance_Shader_Parameter
     (Self : Godot.GeometryInstance3D.GeometryInstance3D;
      Name : Godot.StringName) return Godot.Variant;

   procedure Set_Extra_Cull_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D; Margin : Float);

   function Get_Extra_Cull_Margin (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   procedure Set_Lightmap_Texel_Scale (Self : Godot.GeometryInstance3D.GeometryInstance3D; Scale : Float);

   function Get_Lightmap_Texel_Scale (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Float;

   procedure Set_Lightmap_Scale
     (Self  : Godot.GeometryInstance3D.GeometryInstance3D;
      Scale : Godot.GeometryInstance3D.LightmapScale);

   function Get_Lightmap_Scale
     (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.GeometryInstance3D.LightmapScale;

   procedure Set_Gi_Mode (Self : Godot.GeometryInstance3D.GeometryInstance3D; Mode : Godot.GeometryInstance3D.GIMode);

   function Get_Gi_Mode (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.GeometryInstance3D.GIMode;

   procedure Set_Ignore_Occlusion_Culling
     (Self           : Godot.GeometryInstance3D.GeometryInstance3D;
      Ignore_Culling : Boolean);

   function Is_Ignoring_Occlusion_Culling (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Boolean;

   procedure Set_Custom_Aabb (Self : Godot.GeometryInstance3D.GeometryInstance3D; Aabb_Value : Godot.AABB);

   function Get_Custom_Aabb (Self : Godot.GeometryInstance3D.GeometryInstance3D) return Godot.AABB;

   --  Make Extended, an Ada type derived from GeometryInstance3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GeometryInstance3D.GeometryInstance3D with private;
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

end Godot.GeometryInstance3D;
