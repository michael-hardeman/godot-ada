--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
limited with Godot.Texture2D;

package Godot.SpriteFrames is

   --  Sprite frame library for AnimatedSprite2D and AnimatedSprite3D.
   --
   --  Sprite frame library for an AnimatedSprite2D or AnimatedSprite3D node. Contains frames and animation data
   --  for playback.
   type SpriteFrames is new Godot.Resource.Resource with null record;

   type LoopMode is
      --  The animation plays once and stops when it reaches the end, or the start if played in reverse.
     (LOOP_NONE,
      --  The animation restarts from the beginning when it reaches the end, or from the end if played in
      --  reverse, repeating continuously.
      LOOP_LINEAR,
      --  The animation alternates direction each time it reaches the end or start, playing forward and then
      --  in reverse repeatedly.
      --  Note: Both AnimatedSprite2D and AnimatedSprite3D play the first/last frame for its duration only
      --  once at each end of the animation loop (instead of twice, once per forward/backward animation
      --  direction).
      LOOP_PINGPONG);
   for LoopMode use
     (LOOP_NONE => 0,
      LOOP_LINEAR => 1,
      LOOP_PINGPONG => 2);
   for LoopMode'Size use 64;

   --  A new SpriteFrames, like SpriteFrames.new () in GDScript.
   function Create return SpriteFrames'Class;

   --  Adds a new Anim animation to the library.
   procedure Add_Animation (Self : Godot.SpriteFrames.SpriteFrames; Anim : Godot.StringName);

   --  Returns true if the Anim animation exists.
   function Has_Animation (Self : Godot.SpriteFrames.SpriteFrames; Anim : Godot.StringName) return Boolean;

   --  Duplicates the animation Anim_From to a new animation named Anim_To. Fails if Anim_To already exists, or
   --  if Anim_From does not exist.
   procedure Duplicate_Animation
     (Self      : Godot.SpriteFrames.SpriteFrames;
      Anim_From : Godot.StringName;
      Anim_To   : Godot.StringName);

   --  Removes the Anim animation.
   procedure Remove_Animation (Self : Godot.SpriteFrames.SpriteFrames; Anim : Godot.StringName);

   --  Changes the Anim animation's name to Newname.
   procedure Rename_Animation
     (Self    : Godot.SpriteFrames.SpriteFrames;
      Anim    : Godot.StringName;
      Newname : Godot.StringName);

   --  Returns an array containing the names associated to each animation. Values are placed in alphabetical
   --  order.
   function Get_Animation_Names (Self : Godot.SpriteFrames.SpriteFrames) return Godot.PackedStringArray;

   --  Sets the speed for the Anim animation in frames per second.
   procedure Set_Animation_Speed
     (Self : Godot.SpriteFrames.SpriteFrames;
      Anim : Godot.StringName;
      Fps  : Long_Float);

   --  Returns the speed in frames per second for the Anim animation.
   function Get_Animation_Speed (Self : Godot.SpriteFrames.SpriteFrames; Anim : Godot.StringName) return Long_Float;

   --  If Loop_Value is false equivalent to set_animation_loop_mode(LOOP_NONE).
   --  If Loop_Value is true equivalent to set_animation_loop_mode(LOOP_LINEAR).
   procedure Set_Animation_Loop
     (Self       : Godot.SpriteFrames.SpriteFrames;
      Anim       : Godot.StringName;
      Loop_Value : Boolean);

   --  Returns true if get_animation_loop_mode(anim) == LOOP_LINEAR. Otherwise, returns false.
   function Get_Animation_Loop (Self : Godot.SpriteFrames.SpriteFrames; Anim : Godot.StringName) return Boolean;

   --  Sets the Loop_Mode for the Anim animation.
   procedure Set_Animation_Loop_Mode
     (Self      : Godot.SpriteFrames.SpriteFrames;
      Anim      : Godot.StringName;
      Loop_Mode : Godot.SpriteFrames.LoopMode);

   --  Returns the loop mode for the Anim animation.
   function Get_Animation_Loop_Mode
     (Self : Godot.SpriteFrames.SpriteFrames;
      Anim : Godot.StringName) return Godot.SpriteFrames.LoopMode;

   --  Adds a frame to the Anim animation. If At_Position is -1, the frame will be added to the end of the
   --  animation. Duration specifies the relative duration, see Get_Frame_Duration for details.
   procedure Add_Frame
     (Self        : Godot.SpriteFrames.SpriteFrames;
      Anim        : Godot.StringName;
      Texture     : Godot.Texture2D.Texture2D'Class;
      Duration    : Float := 1.0;
      At_Position : Integer := -1);

   --  Sets the Texture and the Duration of the frame Idx in the Anim animation. Duration specifies the relative
   --  duration, see Get_Frame_Duration for details.
   procedure Set_Frame
     (Self     : Godot.SpriteFrames.SpriteFrames;
      Anim     : Godot.StringName;
      Idx      : Integer;
      Texture  : Godot.Texture2D.Texture2D'Class;
      Duration : Float := 1.0);

   --  Removes the Anim animation's frame Idx.
   procedure Remove_Frame
     (Self : Godot.SpriteFrames.SpriteFrames;
      Anim : Godot.StringName;
      Idx  : Integer);

   --  Returns the number of frames for the Anim animation.
   function Get_Frame_Count (Self : Godot.SpriteFrames.SpriteFrames; Anim : Godot.StringName) return Integer;

   --  Returns the texture of the frame Idx in the Anim animation.
   function Get_Frame_Texture
     (Self : Godot.SpriteFrames.SpriteFrames;
      Anim : Godot.StringName;
      Idx  : Integer) return Godot.Texture2D.Texture2D'Class;

   --  Returns a relative duration of the frame Idx in the Anim animation (defaults to 1.0). For example, a frame
   --  with a duration of 2.0 is displayed twice as long as a frame with a duration of 1.0. You can calculate the
   --  absolute duration (in seconds) of a frame using the following formula:
   --
   --    absolute_duration = relative_duration / (animation_fps * abs(playing_speed))
   --
   --  In this example, playing_speed refers to either AnimatedSprite2D.Get_Playing_Speed or
   --  AnimatedSprite3D.Get_Playing_Speed.
   function Get_Frame_Duration
     (Self : Godot.SpriteFrames.SpriteFrames;
      Anim : Godot.StringName;
      Idx  : Integer) return Float;

   --  Removes all frames from the Anim animation.
   procedure Clear (Self : Godot.SpriteFrames.SpriteFrames; Anim : Godot.StringName);

   --  Removes all animations. An empty default animation will be created.
   procedure Clear_All (Self : Godot.SpriteFrames.SpriteFrames);

   --  Make Extended, an Ada type derived from SpriteFrames, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SpriteFrames.SpriteFrames with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
      --  Override this method to customize the newly duplicated resource created from
      --  PackedScene.Instantiate, if the original's resource_local_to_scene is set to true. (Godot's
      --  _setup_local_to_scene; in full: Godot.Resource.Extension)
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to return a custom RID when Get_Rid is called. (Godot's _get_rid; in full:
      --  Godot.Resource.Extension)
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  For resources that store state in non-exported properties, such as via Object.Validate_Property or
      --  Object.Get_Property_List, this method must be implemented to clear them. (Godot's _reset_state; in
      --  full: Godot.Resource.Extension)
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to execute additional logic after Set_Path_Cache is called on this object.
      --  (Godot's _set_path_cache; in full: Godot.Resource.Extension)
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "SpriteFrames", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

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
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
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
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.SpriteFrames;
