--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node2D;
with Godot.Properties;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.SpriteFrames;

package Godot.AnimatedSprite2D is

   --  Sprite node that contains multiple textures as frames to play for animation.
   --
   --  AnimatedSprite2D is similar to the Sprite2D node, except it carries multiple textures as animation frames.
   --  Animations are created using a SpriteFrames resource, which allows you to import image files (or a folder
   --  containing said files) to provide the animation frames for the sprite. The SpriteFrames resource can be
   --  configured in the editor via the SpriteFrames bottom panel.
   type AnimatedSprite2D is new Godot.Node2D.Node2D with null record;

   --  A new AnimatedSprite2D, like AnimatedSprite2D.new () in GDScript.
   function Create return AnimatedSprite2D'Class;

   --  The SpriteFrames resource containing the animation(s). Allows you the option to load, edit, clear, make
   --  unique and save the states of the SpriteFrames resource.
   procedure Set_Sprite_Frames
     (Self          : Godot.AnimatedSprite2D.AnimatedSprite2D;
      Sprite_Frames : Godot.SpriteFrames.SpriteFrames'Class);

   --  The SpriteFrames resource containing the animation(s). Allows you the option to load, edit, clear, make
   --  unique and save the states of the SpriteFrames resource.
   function Get_Sprite_Frames
     (Self : Godot.AnimatedSprite2D.AnimatedSprite2D) return Godot.SpriteFrames.SpriteFrames'Class;

   --  The current animation from the sprite_frames resource. If this value is changed, the frame counter and the
   --  frame_progress are reset.
   procedure Set_Animation (Self : Godot.AnimatedSprite2D.AnimatedSprite2D; Name : Godot.StringName);

   --  The current animation from the sprite_frames resource. If this value is changed, the frame counter and the
   --  frame_progress are reset.
   function Get_Animation (Self : Godot.AnimatedSprite2D.AnimatedSprite2D) return Godot.StringName;

   --  The key of the animation to play when the scene loads.
   procedure Set_Autoplay (Self : Godot.AnimatedSprite2D.AnimatedSprite2D; Name : Godot.GString);

   --  The key of the animation to play when the scene loads.
   function Get_Autoplay (Self : Godot.AnimatedSprite2D.AnimatedSprite2D) return Godot.GString;

   --  Returns true if an animation is currently playing (even if speed_scale and/or custom_speed are 0).
   function Is_Playing (Self : Godot.AnimatedSprite2D.AnimatedSprite2D) return Boolean;

   --  Plays the animation with key Name. If Custom_Speed is negative and From_End is true, the animation will
   --  play backwards (which is equivalent to calling Play_Backwards).
   --  If this method is called with that same animation Name, or with no Name parameter, the assigned animation
   --  will resume playing if it was paused.
   procedure Play
     (Self         : Godot.AnimatedSprite2D.AnimatedSprite2D;
      Name         : Godot.StringName := "";
      Custom_Speed : Float := 1.0;
      From_End     : Boolean := False);

   --  Plays the animation with key Name in reverse.
   --  This method is a shorthand for Play with custom_speed = -1.0 and from_end = true, so see its description
   --  for more information.
   procedure Play_Backwards (Self : Godot.AnimatedSprite2D.AnimatedSprite2D; Name : Godot.StringName := "");

   --  Pauses the currently playing animation. The frame and frame_progress will be kept and calling Play or
   --  Play_Backwards without arguments will resume the animation from the current playback position.
   --  See also Stop.
   procedure Pause (Self : Godot.AnimatedSprite2D.AnimatedSprite2D);

   --  Stops the currently playing animation. The animation position is reset to 0 and the custom_speed is reset
   --  to 1.0. See also Pause.
   procedure Stop (Self : Godot.AnimatedSprite2D.AnimatedSprite2D);

   --  If true, texture will be centered.
   --  Note: For games with a pixel art aesthetic, textures may appear deformed when centered. This is caused by
   --  their position being between pixels. To prevent this, set this property to false, or consider enabling
   --  ProjectSettings.rendering/2d/snap/snap_2d_vertices_to_pixel and
   --  ProjectSettings.rendering/2d/snap/snap_2d_transforms_to_pixel.
   procedure Set_Centered (Self : Godot.AnimatedSprite2D.AnimatedSprite2D; Centered : Boolean);

   --  If true, texture will be centered.
   --  Note: For games with a pixel art aesthetic, textures may appear deformed when centered. This is caused by
   --  their position being between pixels. To prevent this, set this property to false, or consider enabling
   --  ProjectSettings.rendering/2d/snap/snap_2d_vertices_to_pixel and
   --  ProjectSettings.rendering/2d/snap/snap_2d_transforms_to_pixel.
   function Is_Centered (Self : Godot.AnimatedSprite2D.AnimatedSprite2D) return Boolean;

   --  The texture's drawing offset.
   procedure Set_Offset (Self : Godot.AnimatedSprite2D.AnimatedSprite2D; Offset : Godot.Vector2);

   --  The texture's drawing offset.
   function Get_Offset (Self : Godot.AnimatedSprite2D.AnimatedSprite2D) return Godot.Vector2;

   --  If true, texture is flipped horizontally.
   procedure Set_Flip_H (Self : Godot.AnimatedSprite2D.AnimatedSprite2D; Flip_H : Boolean);

   --  If true, texture is flipped horizontally.
   function Is_Flipped_H (Self : Godot.AnimatedSprite2D.AnimatedSprite2D) return Boolean;

   --  If true, texture is flipped vertically.
   procedure Set_Flip_V (Self : Godot.AnimatedSprite2D.AnimatedSprite2D; Flip_V : Boolean);

   --  If true, texture is flipped vertically.
   function Is_Flipped_V (Self : Godot.AnimatedSprite2D.AnimatedSprite2D) return Boolean;

   --  The displayed animation frame's index. Setting this property also resets frame_progress. If this is not
   --  desired, use Set_Frame_And_Progress.
   procedure Set_Frame (Self : Godot.AnimatedSprite2D.AnimatedSprite2D; Frame : Integer);

   --  The displayed animation frame's index. Setting this property also resets frame_progress. If this is not
   --  desired, use Set_Frame_And_Progress.
   function Get_Frame (Self : Godot.AnimatedSprite2D.AnimatedSprite2D) return Integer;

   --  The progress value between 0.0 and 1.0 until the current frame transitions to the next frame. If the
   --  animation is playing backwards, the value transitions from 1.0 to 0.0.
   procedure Set_Frame_Progress (Self : Godot.AnimatedSprite2D.AnimatedSprite2D; Progress : Float);

   --  The progress value between 0.0 and 1.0 until the current frame transitions to the next frame. If the
   --  animation is playing backwards, the value transitions from 1.0 to 0.0.
   function Get_Frame_Progress (Self : Godot.AnimatedSprite2D.AnimatedSprite2D) return Float;

   --  Sets frame and frame_progress to the given values. Unlike setting frame, this method does not reset the
   --  frame_progress to 0.0 implicitly.
   --  Example: Change the animation while keeping the same frame and frame_progress:
   --
   --    var current_frame = animated_sprite.get_frame()
   --    var current_progress = animated_sprite.get_frame_progress()
   --    animated_sprite.play("walk_another_skin")
   --    animated_sprite.set_frame_and_progress(current_frame, current_progress)
   procedure Set_Frame_And_Progress
     (Self     : Godot.AnimatedSprite2D.AnimatedSprite2D;
      Frame    : Integer;
      Progress : Float);

   --  The speed scaling ratio. For example, if this value is 1, then the animation plays at normal speed. If
   --  it's 0.5, then it plays at half speed. If it's 2, then it plays at double speed.
   --  If set to a negative value, the animation is played in reverse. If set to 0, the animation will not
   --  advance.
   procedure Set_Speed_Scale (Self : Godot.AnimatedSprite2D.AnimatedSprite2D; Speed_Scale : Float);

   --  The speed scaling ratio. For example, if this value is 1, then the animation plays at normal speed. If
   --  it's 0.5, then it plays at half speed. If it's 2, then it plays at double speed.
   --  If set to a negative value, the animation is played in reverse. If set to 0, the animation will not
   --  advance.
   function Get_Speed_Scale (Self : Godot.AnimatedSprite2D.AnimatedSprite2D) return Float;

   --  Returns the actual playing speed of current animation or 0 if not playing. This speed is the speed_scale
   --  property multiplied by custom_speed argument specified when calling the Play method.
   --  Returns a negative value if the current animation is playing backwards.
   function Get_Playing_Speed (Self : Godot.AnimatedSprite2D.AnimatedSprite2D) return Float;

   --  Make Extended, an Ada type derived from AnimatedSprite2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimatedSprite2D.AnimatedSprite2D with private;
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
      --  Called when CanvasItem has been requested to redraw (after Queue_Redraw is called, either manually
      --  or by the engine). (Godot's _draw; in full: Godot.CanvasItem.Extension)
      Draw :
        access procedure
          (Self : in out Extended) := null;
      --  Called on each idle frame, prior to rendering, and after physics ticks have been processed.
      --  Delta_Value is the time between frames in seconds. (Godot's _process; in full: Godot.Node.Extension)
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called once on each physics tick, and allows Nodes to synchronize their logic with physics ticks.
      --  Delta_Value is the logical time between physics ticks in seconds and is equal to Engine.time_scale /
      --  Engine.physics_ticks_per_second. (Godot's _physics_process; in full: Godot.Node.Extension)
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called when the node enters the SceneTree (e.g. upon instantiating, scene changing, or after calling
      --  Add_Child in a script). If the node has children, its Enter_Tree callback will be called first, and
      --  then that of the children. (Godot's _enter_tree; in full: Godot.Node.Extension)
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is about to leave the SceneTree (e.g. upon freeing, scene changing, or after
      --  calling Remove_Child in a script). If the node has children, its Exit_Tree callback will be called
      --  last, after all its children have left the tree. (Godot's _exit_tree; in full: Godot.Node.Extension)
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is "ready", i.e. when both the node and its children have entered the scene
      --  tree. If the node has children, their Ready callbacks get triggered first, and the parent node will
      --  receive the ready notification afterwards. (Godot's _ready; in full: Godot.Node.Extension)
      Ready :
        access procedure
          (Self : in out Extended) := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script. (Godot's _get_configuration_warnings; in full:
      --  Godot.Node.Extension)
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script, and accessibility warnings are enabled in the editor
      --  settings. (Godot's _get_accessibility_configuration_warnings; in full: Godot.Node.Extension)
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Called when there is an input event. The input event propagates up through the node tree until a
      --  node consumes it. (Godot's _input; in full: Godot.Node.Extension)
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey, InputEventShortcut, or InputEventJoypadButton hasn't been consumed by
      --  Input or any GUI Control item. It is called before Unhandled_Key_Input and Unhandled_Input. The
      --  input event propagates up through the node tree until a node consumes it. (Godot's _shortcut_input;
      --  in full: Godot.Node.Extension)
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEvent hasn't been consumed by Input or any GUI Control item. It is called after
      --  Shortcut_Input and after Unhandled_Key_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_input; in full: Godot.Node.Extension)
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey hasn't been consumed by Input or any GUI Control item. It is called
      --  after Shortcut_Input but before Unhandled_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_key_input; in full: Godot.Node.Extension)
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called during accessibility information updates to determine the currently focused sub-element,
      --  should return a sub-element RID or the value returned by Get_Accessibility_Element. (Godot's
      --  _get_focused_accessibility_element; in full: Godot.Node.Extension)
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "AnimatedSprite2D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.AnimatedSprite2D;
