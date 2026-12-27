--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;

package Godot.MainLoop is

   --  Abstract base class for the game's main loop.
   --
   --  MainLoop is the abstract base class for a Godot project's game loop. It is inherited by SceneTree, which
   --  is the default game loop implementation used in Godot projects, though it is also possible to write and
   --  use one's own MainLoop subclass instead of the scene tree.
   --  Upon the application start, a MainLoop implementation must be provided to the OS; otherwise, the
   --  application will exit. This happens automatically (and a SceneTree is created) unless a MainLoop Script is
   --  provided from the command line (with e.g. godot -s my_loop.gd) or the
   --  ProjectSettings.application/run/main_loop_type project setting is overwritten.
   --  Here is an example script implementing a simple MainLoop:
   --
   --    class_name CustomMainLoop
   --    extends MainLoop
   --
   --    var time_elapsed = 0
   --
   --    func _initialize():
   --        print("Initialized:")
   --        print("  Starting time: %s" % str(time_elapsed))
   --
   --    func _process(delta):
   --        time_elapsed += delta
   --        # Return true to end the main loop.
   --        return Input.get_mouse_button_mask() != 0 || Input.is_key_pressed(KEY_ESCAPE)
   --
   --    func _finalize():
   --        print("Finalized:")
   --        print("  End time: %s" % str(time_elapsed))
   type MainLoop is new Godot.Object.Object with null record;

   --  Notification received from the OS when the application is exceeding its allocated memory.
   --  Specific to the iOS platform.
   NOTIFICATION_OS_MEMORY_WARNING : constant := 2009;
   --  Notification received when translations may have changed. Can be triggered by the user changing the
   --  locale. Can be used to respond to language changes, for example to change the UI strings on the fly.
   --  Useful when working with the built-in translation support, like Object.Tr.
   NOTIFICATION_TRANSLATION_CHANGED : constant := 2010;
   --  Notification received from the OS when a request for "About" information is sent.
   --  Specific to the macOS platform.
   NOTIFICATION_WM_ABOUT : constant := 2011;
   --  Notification received from Godot's crash handler when the engine is about to crash.
   --  Implemented on desktop platforms if the crash handler is enabled.
   NOTIFICATION_CRASH : constant := 2012;
   --  Notification received from the OS when an update of the Input Method Engine occurs (e.g. change of IME
   --  cursor position or composition string).
   --  Implemented on desktop and web platforms.
   NOTIFICATION_OS_IME_UPDATE : constant := 2013;
   --  Notification received from the OS when the application is resumed.
   --  Specific to the Android and iOS platforms.
   NOTIFICATION_APPLICATION_RESUMED : constant := 2014;
   --  Notification received from the OS when the application is paused.
   --  Specific to the Android and iOS platforms.
   --  Note: On iOS, you only have approximately 5 seconds to finish a task started by this signal. If you go
   --  over this allotment, iOS will kill the app instead of pausing it.
   NOTIFICATION_APPLICATION_PAUSED : constant := 2015;
   --  Notification received from the OS when the application is focused, i.e. when changing the focus from the
   --  OS desktop or a thirdparty application to any open window of the Godot instance.
   --  Implemented on desktop and mobile platforms.
   NOTIFICATION_APPLICATION_FOCUS_IN : constant := 2016;
   --  Notification received from the OS when the application is defocused, i.e. when changing the focus from any
   --  open window of the Godot instance to the OS desktop or a thirdparty application.
   --  Implemented on desktop and mobile platforms.
   NOTIFICATION_APPLICATION_FOCUS_OUT : constant := 2017;
   --  Notification received when text server is changed.
   NOTIFICATION_TEXT_SERVER_CHANGED : constant := 2018;
   --  Notification received when the application enters picture-in-picture mode.
   NOTIFICATION_APPLICATION_PIP_MODE_ENTERED : constant := 2019;
   --  Notification received when the application exits picture-in-picture mode.
   NOTIFICATION_APPLICATION_PIP_MODE_EXITED : constant := 2020;

   --  A new MainLoop, like MainLoop.new () in GDScript.
   function Create return MainLoop'Class;

   --  Make Extended, an Ada type derived from MainLoop, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MainLoop.MainLoop with private;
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
      --  Called once during initialization.
      Initialize :
        access procedure
          (Self : in out Extended) := null;
      --  Called each physics tick. Delta_Value is the logical time between physics ticks in seconds and is
      --  equal to Engine.time_scale / Engine.physics_ticks_per_second. Equivalent to Node.Physics_Process.
      --  If implemented, the method must return a boolean value. true ends the main loop, while false lets it
      --  proceed to the next step.
      --  Note: Physics_Process may be called up to Engine.max_physics_steps_per_frame times per (idle) frame.
      --  This step limit may be reached when the engine is suffering performance issues.
      --  Note: Accumulated Delta_Value may diverge from real world seconds.
      Physics_Process :
        access function
          (Self        : in out Extended;
           Delta_Value : Long_Float)
          return Boolean := null;
      --  Called on each idle frame, prior to rendering, and after physics ticks have been processed.
      --  Delta_Value is the time between frames in seconds. Equivalent to Node.Process.
      --  If implemented, the method must return a boolean value. true ends the main loop, while false lets it
      --  proceed to the next frame.
      --  Note: When the engine is struggling and the frame rate is lowered, Delta_Value will increase. When
      --  Delta_Value is increased, it's capped at a maximum of Engine.time_scale *
      --  Engine.max_physics_steps_per_frame / Engine.physics_ticks_per_second. As a result, accumulated
      --  Delta_Value may not represent real world time.
      --  Note: When --fixed-fps is enabled or the engine is running in Movie Maker mode (see MovieWriter),
      --  process Delta_Value will always be the same for every frame, regardless of how much time the frame
      --  took to render.
      --  Note: Frame delta may be post-processed by OS.delta_smoothing if this is enabled for the project.
      Process :
        access function
          (Self        : in out Extended;
           Delta_Value : Long_Float)
          return Boolean := null;
      --  Called before the program exits.
      Finalize :
        access procedure
          (Self : in out Extended) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "MainLoop", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.MainLoop;
