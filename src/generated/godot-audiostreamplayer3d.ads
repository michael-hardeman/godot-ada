--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Node3D;
with Godot.Signals;
with Interfaces;
limited with Godot.AudioServer;
limited with Godot.AudioStream;
limited with Godot.AudioStreamPlayback;
limited with Godot.InputEvent;

package Godot.AudioStreamPlayer3D is

   type AudioStreamPlayer3D is new Godot.Node3D.Node3D with null record;

   type AttenuationModel is
     (ATTENUATION_INVERSE_DISTANCE,
      ATTENUATION_INVERSE_SQUARE_DISTANCE,
      ATTENUATION_LOGARITHMIC,
      ATTENUATION_DISABLED);
   for AttenuationModel use
     (ATTENUATION_INVERSE_DISTANCE => 0,
      ATTENUATION_INVERSE_SQUARE_DISTANCE => 1,
      ATTENUATION_LOGARITHMIC => 2,
      ATTENUATION_DISABLED => 3);
   for AttenuationModel'Size use 64;

   type DopplerTracking is
     (DOPPLER_TRACKING_DISABLED,
      DOPPLER_TRACKING_IDLE_STEP,
      DOPPLER_TRACKING_PHYSICS_STEP);
   for DopplerTracking use
     (DOPPLER_TRACKING_DISABLED => 0,
      DOPPLER_TRACKING_IDLE_STEP => 1,
      DOPPLER_TRACKING_PHYSICS_STEP => 2);
   for DopplerTracking'Size use 64;

   --  A new AudioStreamPlayer3D, like AudioStreamPlayer3D.new () in GDScript.
   function Create return AudioStreamPlayer3D'Class;

   procedure Set_Stream
     (Self   : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D;
      Stream : Godot.AudioStream.AudioStream'Class);

   function Get_Stream
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Godot.AudioStream.AudioStream'Class;

   procedure Set_Volume_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Volume_Db : Float);

   function Get_Volume_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   procedure Set_Volume_Linear (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Volume_Linear : Float);

   function Get_Volume_Linear (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   procedure Set_Unit_Size (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Unit_Size : Float);

   function Get_Unit_Size (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   procedure Set_Max_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Max_Db : Float);

   function Get_Max_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   procedure Set_Pitch_Scale (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Pitch_Scale : Float);

   function Get_Pitch_Scale (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   procedure Play (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; From_Position : Float := 0.0);

   procedure Seek (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; To_Position : Float);

   procedure Stop (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D);

   function Is_Playing (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Boolean;

   function Get_Playback_Position (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   procedure Set_Bus (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Bus : Godot.StringName);

   function Get_Bus (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Godot.StringName;

   procedure Set_Autoplay (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Enable : Boolean);

   function Is_Autoplay_Enabled (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Boolean;

   procedure Set_Playing (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Enable : Boolean);

   procedure Set_Max_Distance (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Meters : Float);

   function Get_Max_Distance (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   procedure Set_Area_Mask (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Mask : Interfaces.Unsigned_32);

   function Get_Area_Mask (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Interfaces.Unsigned_32;

   procedure Set_Emission_Angle (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Degrees : Float);

   function Get_Emission_Angle (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   procedure Set_Emission_Angle_Enabled (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Enabled : Boolean);

   function Is_Emission_Angle_Enabled (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Boolean;

   procedure Set_Emission_Angle_Filter_Attenuation_Db
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D;
      Db   : Float);

   function Get_Emission_Angle_Filter_Attenuation_Db
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   procedure Set_Attenuation_Filter_Cutoff_Hz (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Degrees : Float);

   function Get_Attenuation_Filter_Cutoff_Hz (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   procedure Set_Attenuation_Filter_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Db : Float);

   function Get_Attenuation_Filter_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   procedure Set_Attenuation_Model
     (Self  : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D;
      Model : Godot.AudioStreamPlayer3D.AttenuationModel);

   function Get_Attenuation_Model
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Godot.AudioStreamPlayer3D.AttenuationModel;

   procedure Set_Doppler_Tracking
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D;
      Mode : Godot.AudioStreamPlayer3D.DopplerTracking);

   function Get_Doppler_Tracking
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Godot.AudioStreamPlayer3D.DopplerTracking;

   procedure Set_Stream_Paused (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Pause : Boolean);

   function Get_Stream_Paused (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Boolean;

   procedure Set_Max_Polyphony (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Max_Polyphony : Integer);

   function Get_Max_Polyphony (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Integer;

   procedure Set_Panning_Strength (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Panning_Strength : Float);

   function Get_Panning_Strength (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   function Has_Stream_Playback (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Boolean;

   function Get_Stream_Playback
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D)
     return Godot.AudioStreamPlayback.AudioStreamPlayback'Class;

   procedure Set_Playback_Type
     (Self          : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D;
      Playback_Type : Godot.AudioServer.PlaybackType);

   function Get_Playback_Type
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Godot.AudioServer.PlaybackType;

   --  Make Extended, an Ada type derived from AudioStreamPlayer3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioStreamPlayer3D.AudioStreamPlayer3D with private;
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

end Godot.AudioStreamPlayer3D;
