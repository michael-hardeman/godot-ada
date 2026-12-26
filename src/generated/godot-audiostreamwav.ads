--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStream;
with Godot.Global_Scope;
with Godot.Signals;
limited with Godot.AudioStreamPlayback;

package Godot.AudioStreamWAV is

   type AudioStreamWAV is new Godot.AudioStream.AudioStream with null record;

   type Format is
     (FORMAT_8_BITS,
      FORMAT_16_BITS,
      FORMAT_IMA_ADPCM,
      FORMAT_QOA);
   for Format use
     (FORMAT_8_BITS => 0,
      FORMAT_16_BITS => 1,
      FORMAT_IMA_ADPCM => 2,
      FORMAT_QOA => 3);
   for Format'Size use 64;

   type LoopMode is
     (LOOP_DISABLED,
      LOOP_FORWARD,
      LOOP_PINGPONG,
      LOOP_BACKWARD);
   for LoopMode use
     (LOOP_DISABLED => 0,
      LOOP_FORWARD => 1,
      LOOP_PINGPONG => 2,
      LOOP_BACKWARD => 3);
   for LoopMode'Size use 64;

   --  A new AudioStreamWAV, like AudioStreamWAV.new () in GDScript.
   function Create return AudioStreamWAV'Class;

   function Load_From_Buffer
     (Stream_Data : Godot.PackedByteArray;
      Options     : Godot.Dictionary := Godot.Empty) return Godot.AudioStreamWAV.AudioStreamWAV'Class;

   function Load_From_File
     (Path    : Godot.GString;
      Options : Godot.Dictionary := Godot.Empty) return Godot.AudioStreamWAV.AudioStreamWAV'Class;

   procedure Set_Data (Self : Godot.AudioStreamWAV.AudioStreamWAV; Data : Godot.PackedByteArray);

   function Get_Data (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Godot.PackedByteArray;

   procedure Set_Format (Self : Godot.AudioStreamWAV.AudioStreamWAV; Format_Value : Godot.AudioStreamWAV.Format);

   function Get_Format (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Godot.AudioStreamWAV.Format;

   procedure Set_Loop_Mode (Self : Godot.AudioStreamWAV.AudioStreamWAV; Loop_Mode : Godot.AudioStreamWAV.LoopMode);

   function Get_Loop_Mode (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Godot.AudioStreamWAV.LoopMode;

   procedure Set_Loop_Begin (Self : Godot.AudioStreamWAV.AudioStreamWAV; Loop_Begin : Integer);

   function Get_Loop_Begin (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Integer;

   procedure Set_Loop_End (Self : Godot.AudioStreamWAV.AudioStreamWAV; Loop_End : Integer);

   function Get_Loop_End (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Integer;

   procedure Set_Mix_Rate (Self : Godot.AudioStreamWAV.AudioStreamWAV; Mix_Rate : Integer);

   function Get_Mix_Rate (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Integer;

   procedure Set_Stereo (Self : Godot.AudioStreamWAV.AudioStreamWAV; Stereo : Boolean);

   function Is_Stereo (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Boolean;

   procedure Set_Tags (Self : Godot.AudioStreamWAV.AudioStreamWAV; Tags : Godot.Dictionary);

   function Get_Tags (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Godot.Dictionary;

   function Save_To_Wav
     (Self : Godot.AudioStreamWAV.AudioStreamWAV;
      Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Save_To_Wav, raising Godot_Error unless the result is OK.
   procedure Save_To_Wav (Self : Godot.AudioStreamWAV.AudioStreamWAV; Path : Godot.GString);

   --  Make Extended, an Ada type derived from AudioStreamWAV, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioStreamWAV.AudioStreamWAV with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Instantiate_Playback :
        access function
          (Self : in out Extended)
          return Godot.AudioStreamPlayback.AudioStreamPlayback'Class := null;
      Get_Stream_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Length :
        access function
          (Self : in out Extended)
          return Long_Float := null;
      Is_Monophonic :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Bpm :
        access function
          (Self : in out Extended)
          return Long_Float := null;
      Get_Beat_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Tags :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      Get_Parameter_List :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Has_Loop :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Bar_Beats :
        access function
          (Self : in out Extended)
          return Integer := null;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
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
      --  the declared type. Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL);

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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.AudioStreamWAV;
