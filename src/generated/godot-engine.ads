--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.MainLoop;
limited with Godot.ScriptLanguage;

package Godot.Engine is

   --  Provides access to engine properties.
   --
   --  The Engine singleton allows you to query and modify the project's run-time parameters, such as frames per
   --  second, time scale, and others. It also stores information about the current build of Godot, such as the
   --  current version.
   type Engine is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return Engine;

   --  A new Engine, like Engine.new () in GDScript.
   function Create return Engine'Class;

   --  The number of fixed iterations per second. This controls how often physics simulation and the
   --  Node.Physics_Process method are run.
   --  CPU usage scales approximately with the physics tick rate. However, at very low tick rates (usually below
   --  30), physics behavior can break down. Input can also become less responsive at low tick rates as there can
   --  be a gap between input being registered, and the response on the next physics tick. High tick rates give
   --  more accurate physics simulation, particularly for fast moving objects. For example, racing games may
   --  benefit from increasing the tick rate above the default 60.
   --  See also max_fps and ProjectSettings.physics/common/physics_ticks_per_second.
   --  Note: Only max_physics_steps_per_frame physics ticks may be simulated per rendered frame at most. If more
   --  physics ticks have to be simulated per rendered frame to keep up with rendering, the project will appear
   --  to slow down (even if delta is used consistently in physics calculations). Therefore, it is recommended to
   --  also increase max_physics_steps_per_frame if increasing physics_ticks_per_second significantly above its
   --  default value.
   --  Note: Consider enabling physics interpolation ($DOCS_URL/tutorials/physics/interpolation/index.html) if
   --  you change physics_ticks_per_second to a value that is not a multiple of 60. Using physics interpolation
   --  will avoid jittering when the monitor refresh rate and physics update rate don't exactly match.
   procedure Set_Physics_Ticks_Per_Second (Self : Godot.Engine.Engine; Physics_Ticks_Per_Second : Integer);

   --  The number of fixed iterations per second. This controls how often physics simulation and the
   --  Node.Physics_Process method are run.
   --  CPU usage scales approximately with the physics tick rate. However, at very low tick rates (usually below
   --  30), physics behavior can break down. Input can also become less responsive at low tick rates as there can
   --  be a gap between input being registered, and the response on the next physics tick. High tick rates give
   --  more accurate physics simulation, particularly for fast moving objects. For example, racing games may
   --  benefit from increasing the tick rate above the default 60.
   --  See also max_fps and ProjectSettings.physics/common/physics_ticks_per_second.
   --  Note: Only max_physics_steps_per_frame physics ticks may be simulated per rendered frame at most. If more
   --  physics ticks have to be simulated per rendered frame to keep up with rendering, the project will appear
   --  to slow down (even if delta is used consistently in physics calculations). Therefore, it is recommended to
   --  also increase max_physics_steps_per_frame if increasing physics_ticks_per_second significantly above its
   --  default value.
   --  Note: Consider enabling physics interpolation ($DOCS_URL/tutorials/physics/interpolation/index.html) if
   --  you change physics_ticks_per_second to a value that is not a multiple of 60. Using physics interpolation
   --  will avoid jittering when the monitor refresh rate and physics update rate don't exactly match.
   function Get_Physics_Ticks_Per_Second (Self : Godot.Engine.Engine) return Integer;

   --  The maximum number of physics steps that can be simulated each rendered frame.
   --  Note: The default value is tuned to prevent expensive physics simulations from triggering even more
   --  expensive simulations indefinitely. However, the game will appear to slow down if the rendering FPS is
   --  less than 1 / max_physics_steps_per_frame of physics_ticks_per_second. This occurs even if delta is
   --  consistently used in physics calculations. To avoid this, increase max_physics_steps_per_frame if you have
   --  increased physics_ticks_per_second significantly above its default value.
   procedure Set_Max_Physics_Steps_Per_Frame (Self : Godot.Engine.Engine; Max_Physics_Steps : Integer);

   --  The maximum number of physics steps that can be simulated each rendered frame.
   --  Note: The default value is tuned to prevent expensive physics simulations from triggering even more
   --  expensive simulations indefinitely. However, the game will appear to slow down if the rendering FPS is
   --  less than 1 / max_physics_steps_per_frame of physics_ticks_per_second. This occurs even if delta is
   --  consistently used in physics calculations. To avoid this, increase max_physics_steps_per_frame if you have
   --  increased physics_ticks_per_second significantly above its default value.
   function Get_Max_Physics_Steps_Per_Frame (Self : Godot.Engine.Engine) return Integer;

   --  How much physics ticks are synchronized with real time. If 0 or less, the ticks are fully synchronized.
   --  Higher values cause the in-game clock to deviate more from the real clock, but they smooth out framerate
   --  jitters.
   --  Note: The default value of 0.5 should be good enough for most cases; values above 2 could cause the game
   --  to react to dropped frames with a noticeable delay and are not recommended.
   --  Note: When using a custom physics interpolation solution, or within a network game, it's recommended to
   --  disable the physics jitter fix by setting this property to 0.
   procedure Set_Physics_Jitter_Fix (Self : Godot.Engine.Engine; Physics_Jitter_Fix : Long_Float);

   --  How much physics ticks are synchronized with real time. If 0 or less, the ticks are fully synchronized.
   --  Higher values cause the in-game clock to deviate more from the real clock, but they smooth out framerate
   --  jitters.
   --  Note: The default value of 0.5 should be good enough for most cases; values above 2 could cause the game
   --  to react to dropped frames with a noticeable delay and are not recommended.
   --  Note: When using a custom physics interpolation solution, or within a network game, it's recommended to
   --  disable the physics jitter fix by setting this property to 0.
   function Get_Physics_Jitter_Fix (Self : Godot.Engine.Engine) return Long_Float;

   --  Returns the fraction through the current physics tick we are at the time of rendering the frame. This can
   --  be used to implement fixed timestep interpolation.
   function Get_Physics_Interpolation_Fraction (Self : Godot.Engine.Engine) return Long_Float;

   --  The maximum number of frames that can be rendered every second (FPS). A value of 0 means the framerate is
   --  uncapped.
   --  Limiting the FPS can be useful to reduce the host machine's power consumption, which reduces heat, noise
   --  emissions, and improves battery life.
   --  If ProjectSettings.display/window/vsync/vsync_mode is Enabled or Adaptive, the setting takes precedence
   --  and the max FPS number cannot exceed the monitor's refresh rate. See also
   --  DisplayServer.Screen_Get_Refresh_Rate.
   --  If ProjectSettings.display/window/vsync/vsync_mode is Enabled, on monitors with variable refresh rate
   --  enabled (G-Sync/FreeSync), using an FPS limit a few frames lower than the monitor's refresh rate will
   --  reduce input lag while avoiding tearing (https://blurbusters.com/howto-low-lag-vsync-on/). At higher
   --  refresh rates, the difference between the FPS limit and the monitor refresh rate should be increased to
   --  ensure frames to account for timing inaccuracies. The optimal formula for the FPS limit value in this
   --  scenario is r - (r * r) / 3600.0, where r is the monitor's refresh rate.
   --  Note: The actual number of frames per second may still be below this value if the CPU or GPU cannot keep
   --  up with the project's logic and rendering.
   --  Note: If ProjectSettings.display/window/vsync/vsync_mode is Disabled, limiting the FPS to a high value
   --  that can be consistently reached on the system can reduce input lag compared to an uncapped framerate.
   --  Since this works by ensuring the GPU load is lower than 100%, this latency reduction is only effective in
   --  GPU-bottlenecked scenarios, not CPU-bottlenecked scenarios.
   procedure Set_Max_Fps (Self : Godot.Engine.Engine; Max_Fps : Integer);

   --  The maximum number of frames that can be rendered every second (FPS). A value of 0 means the framerate is
   --  uncapped.
   --  Limiting the FPS can be useful to reduce the host machine's power consumption, which reduces heat, noise
   --  emissions, and improves battery life.
   --  If ProjectSettings.display/window/vsync/vsync_mode is Enabled or Adaptive, the setting takes precedence
   --  and the max FPS number cannot exceed the monitor's refresh rate. See also
   --  DisplayServer.Screen_Get_Refresh_Rate.
   --  If ProjectSettings.display/window/vsync/vsync_mode is Enabled, on monitors with variable refresh rate
   --  enabled (G-Sync/FreeSync), using an FPS limit a few frames lower than the monitor's refresh rate will
   --  reduce input lag while avoiding tearing (https://blurbusters.com/howto-low-lag-vsync-on/). At higher
   --  refresh rates, the difference between the FPS limit and the monitor refresh rate should be increased to
   --  ensure frames to account for timing inaccuracies. The optimal formula for the FPS limit value in this
   --  scenario is r - (r * r) / 3600.0, where r is the monitor's refresh rate.
   --  Note: The actual number of frames per second may still be below this value if the CPU or GPU cannot keep
   --  up with the project's logic and rendering.
   --  Note: If ProjectSettings.display/window/vsync/vsync_mode is Disabled, limiting the FPS to a high value
   --  that can be consistently reached on the system can reduce input lag compared to an uncapped framerate.
   --  Since this works by ensuring the GPU load is lower than 100%, this latency reduction is only effective in
   --  GPU-bottlenecked scenarios, not CPU-bottlenecked scenarios.
   function Get_Max_Fps (Self : Godot.Engine.Engine) return Integer;

   --  The speed multiplier at which the in-game clock updates, compared to real time. For example, if set to 2.0
   --  the game runs twice as fast, and if set to 0.5 the game runs half as fast.
   --  This value affects Timer, SceneTreeTimer, and all other simulations that make use of delta time (such as
   --  Node.Process and Node.Physics_Process).
   --  Note: It's recommended to keep this property above 0.0, as the game may behave unexpectedly otherwise.
   --  Note: This does not affect audio playback speed. Use AudioServer.playback_speed_scale to adjust audio
   --  playback speed independently of Engine.time_scale.
   --  Note: This does not automatically adjust physics_ticks_per_second. With values above 1.0 physics
   --  simulation may become less precise, as each physics tick will stretch over a larger period of engine time.
   --  If you're modifying Engine.time_scale to speed up simulation by a large factor, consider also increasing
   --  physics_ticks_per_second to make the simulation more reliable.
   procedure Set_Time_Scale (Self : Godot.Engine.Engine; Time_Scale : Long_Float);

   --  The speed multiplier at which the in-game clock updates, compared to real time. For example, if set to 2.0
   --  the game runs twice as fast, and if set to 0.5 the game runs half as fast.
   --  This value affects Timer, SceneTreeTimer, and all other simulations that make use of delta time (such as
   --  Node.Process and Node.Physics_Process).
   --  Note: It's recommended to keep this property above 0.0, as the game may behave unexpectedly otherwise.
   --  Note: This does not affect audio playback speed. Use AudioServer.playback_speed_scale to adjust audio
   --  playback speed independently of Engine.time_scale.
   --  Note: This does not automatically adjust physics_ticks_per_second. With values above 1.0 physics
   --  simulation may become less precise, as each physics tick will stretch over a larger period of engine time.
   --  If you're modifying Engine.time_scale to speed up simulation by a large factor, consider also increasing
   --  physics_ticks_per_second to make the simulation more reliable.
   function Get_Time_Scale (Self : Godot.Engine.Engine) return Long_Float;

   --  Returns the total number of frames drawn since the engine started.
   --  Note: On headless platforms, or if rendering is disabled with --disable-render-loop via command line, this
   --  method always returns 0. See also Get_Process_Frames.
   function Get_Frames_Drawn (Self : Godot.Engine.Engine) return Integer;

   --  Returns the average frames rendered every second (FPS), also known as the framerate.
   function Get_Frames_Per_Second (Self : Godot.Engine.Engine) return Long_Float;

   --  Returns the total number of frames passed since the engine started. This number is increased every physics
   --  frame. See also Get_Process_Frames.
   --  This method can be used to run expensive logic less often without relying on a Timer:
   --
   --    func _physics_process(_delta):
   --        if Engine.get_physics_frames() % 2 == 0:
   --            pass # Run expensive logic only once every 2 physics frames here.
   function Get_Physics_Frames (Self : Godot.Engine.Engine) return Interfaces.Unsigned_64;

   --  Returns the total number of frames passed since the engine started. This number is increased every process
   --  frame, regardless of whether the render loop is enabled. See also Get_Frames_Drawn and Get_Physics_Frames.
   --  This method can be used to run expensive logic less often without relying on a Timer:
   --
   --    func _process(_delta):
   --        if Engine.get_process_frames() % 5 == 0:
   --            pass # Run expensive logic only once every 5 process (render) frames here.
   function Get_Process_Frames (Self : Godot.Engine.Engine) return Interfaces.Unsigned_64;

   --  Returns the instance of the MainLoop. This is usually the main SceneTree and is the same as Node.Get_Tree.
   --  Note: The type instantiated as the main loop can changed with
   --  ProjectSettings.application/run/main_loop_type.
   function Get_Main_Loop (Self : Godot.Engine.Engine) return Godot.MainLoop.MainLoop'Class;

   --  Returns the current engine version information as a Dictionary containing the following entries:
   --  - major - Major version number as an int;
   --  - minor - Minor version number as an int;
   --  - patch - Patch version number as an int;
   --  - hex - Full version encoded as a hexadecimal int with one byte (2 hex digits) per number (see example
   --  below);
   --  - status - Status (such as "beta", "rc1", "rc2", "stable", etc.) as a String;
   --  - build - Build name (e.g. "custom_build") as a String;
   --  - hash - Full Git commit hash as a String;
   --  - timestamp - Holds the Git commit date UNIX timestamp in seconds as an int, or 0 if unavailable;
   --  - string - major, minor, patch, status, and build in a single String.
   --  The hex value is encoded as follows, from left to right: one byte for the major, one byte for the minor,
   --  one byte for the patch version. For example, "3.1.12" would be 0x03010C.
   --  Note: The hex value is still an int internally, and printing it will give you its decimal representation,
   --  which is not particularly meaningful. Use hexadecimal literals for quick version comparisons from code:
   --
   --    if Engine.get_version_info().hex >= 0x040100:
   --        pass # Do things specific to version 4.1 or later.
   --    else:
   --        pass # Do things specific to versions before 4.1.
   function Get_Version_Info (Self : Godot.Engine.Engine) return Godot.Dictionary;

   --  Returns the engine author information as a Dictionary, where each entry is an Array of strings with the
   --  names of notable contributors to the Godot Engine: lead_developers, founders, project_managers, and
   --  developers.
   function Get_Author_Info (Self : Godot.Engine.Engine) return Godot.Dictionary;

   --  Returns an Array of dictionaries with copyright information for every component of Godot's source code.
   --  Every Dictionary contains a name identifier, and a parts array of dictionaries. It describes the component
   --  in detail with the following entries:
   --  - files - Array of file paths from the source code affected by this component;
   --  - copyright - Array of owners of this component;
   --  - license - The license applied to this component (such as "Expat
   --  (https://en.wikipedia.org/wiki/MIT_License#Ambiguity_and_variants)" or "CC-BY-4.0
   --  (https://creativecommons.org/licenses/by/4.0/)").
   --  Godot types: the result is Array[Dictionary].
   function Get_Copyright_Info (Self : Godot.Engine.Engine) return Godot.GArray;

   --  Returns a Dictionary of categorized donor names. Each entry is an Array of strings:
   --  {platinum_sponsors, gold_sponsors, silver_sponsors, bronze_sponsors, mini_sponsors, gold_donors,
   --  silver_donors, bronze_donors}
   function Get_Donor_Info (Self : Godot.Engine.Engine) return Godot.Dictionary;

   --  Returns a Dictionary of licenses used by Godot and included third party components. Each entry is a
   --  license name (such as "Expat (https://en.wikipedia.org/wiki/MIT_License#Ambiguity_and_variants)") and its
   --  associated text.
   function Get_License_Info (Self : Godot.Engine.Engine) return Godot.Dictionary;

   --  Returns the full Godot license text.
   function Get_License_Text (Self : Godot.Engine.Engine) return Godot.GString;

   --  Returns the name of the CPU architecture the Godot binary was built for. Possible return values include
   --  "x86_64", "x86_32", "arm64", "arm32", "rv64", "ppc64", "loongarch64", "wasm64", and "wasm32".
   --  To detect whether the current build is 64-bit, or the type of architecture, don't use the architecture
   --  name. Instead, use OS.Has_Feature to check for the "64" feature tag, or tags such as "x86" or "arm". See
   --  the Feature Tags ($DOCS_URL/tutorials/export/feature_tags.html) documentation for more details.
   --  Note: This method does not return the name of the system's CPU architecture (like OS.Get_Processor_Name).
   --  For example, when running an x86_32 Godot binary on an x86_64 system, the returned value will still be
   --  "x86_32".
   function Get_Architecture_Name (Self : Godot.Engine.Engine) return Godot.GString;

   --  Returns true if the engine is inside the fixed physics process step of the main loop.
   --
   --    func _enter_tree():
   --        # Depending on when the node is added to the tree,
   --        # prints either "true" or "false".
   --        print(Engine.is_in_physics_frame())
   --
   --    func _process(delta):
   --        print(Engine.is_in_physics_frame()) # Prints false
   --
   --    func _physics_process(delta):
   --        print(Engine.is_in_physics_frame()) # Prints true
   function Is_In_Physics_Frame (Self : Godot.Engine.Engine) return Boolean;

   --  Returns true if a singleton with the given Name exists in the global scope. See also Get_Singleton.
   --
   --    print(Engine.has_singleton("OS"))          # Prints true
   --    print(Engine.has_singleton("Engine"))      # Prints true
   --    print(Engine.has_singleton("AudioServer")) # Prints true
   --    print(Engine.has_singleton("Unknown"))     # Prints false
   --
   --  Note: Global singletons are not the same as autoloaded nodes, which are configurable in the project
   --  settings.
   function Has_Singleton (Self : Godot.Engine.Engine; Name : Godot.StringName) return Boolean;

   --  Returns the global singleton with the given Name, or null if it does not exist. Often used for plugins.
   --  See also Has_Singleton and Get_Singleton_List.
   --  Note: Global singletons are not the same as autoloaded nodes, which are configurable in the project
   --  settings.
   function Get_Singleton (Self : Godot.Engine.Engine; Name : Godot.StringName) return Godot.Object.Object'Class;

   --  Registers the given Object Instance as a singleton, available globally under Name. Useful for plugins.
   procedure Register_Singleton
     (Self     : Godot.Engine.Engine;
      Name     : Godot.StringName;
      Instance : Godot.Object.Object'Class);

   --  Removes the singleton registered under Name. The singleton object is not freed. Only works with
   --  user-defined singletons registered with Register_Singleton.
   procedure Unregister_Singleton (Self : Godot.Engine.Engine; Name : Godot.StringName);

   --  Returns a list of names of all available global singletons. See also Get_Singleton.
   function Get_Singleton_List (Self : Godot.Engine.Engine) return Godot.PackedStringArray;

   --  Registers a ScriptLanguage instance to be available with ScriptServer.
   --  Returns:
   --  - OK on success;
   --  - ERR_UNAVAILABLE if ScriptServer has reached the limit and cannot register any new language;
   --  - ERR_ALREADY_EXISTS if ScriptServer already contains a language with similar extension/name/type.
   function Register_Script_Language
     (Self     : Godot.Engine.Engine;
      Language : Godot.ScriptLanguage.ScriptLanguage'Class) return Godot.Global_Scope.Error;

   --  Register_Script_Language, raising Godot_Error unless the result is OK.
   procedure Register_Script_Language
     (Self     : Godot.Engine.Engine;
      Language : Godot.ScriptLanguage.ScriptLanguage'Class);

   --  Unregisters the ScriptLanguage instance from ScriptServer.
   --  Returns:
   --  - OK on success;
   --  - ERR_DOES_NOT_EXIST if the language is not registered in ScriptServer.
   function Unregister_Script_Language
     (Self     : Godot.Engine.Engine;
      Language : Godot.ScriptLanguage.ScriptLanguage'Class) return Godot.Global_Scope.Error;

   --  Unregister_Script_Language, raising Godot_Error unless the result is OK.
   procedure Unregister_Script_Language
     (Self     : Godot.Engine.Engine;
      Language : Godot.ScriptLanguage.ScriptLanguage'Class);

   --  Returns the number of available script languages. Use with Get_Script_Language.
   function Get_Script_Language_Count (Self : Godot.Engine.Engine) return Integer;

   --  Returns an instance of a ScriptLanguage with the given Index.
   function Get_Script_Language
     (Self  : Godot.Engine.Engine;
      Index : Integer) return Godot.ScriptLanguage.ScriptLanguage'Class;

   --  Captures and returns backtraces from all registered script languages.
   --  By default, the returned ScriptBacktrace will only contain stack frames in editor builds and debug builds.
   --  To enable them for release builds as well, you need to enable
   --  ProjectSettings.debug/settings/gdscript/always_track_call_stacks.
   --  If Include_Variables is true, the backtrace will also include the names and values of any global variables
   --  (e.g. autoload singletons) at the point of the capture, as well as local variables and class member
   --  variables at each stack frame. This will however will only be respected when running the game with a
   --  debugger attached, like when running the game from the editor. To enable it for export builds as well, you
   --  need to enable ProjectSettings.debug/settings/gdscript/always_track_local_variables.
   --  Warning: When Include_Variables is true, any captured variables can potentially (e.g. with GDScript
   --  backtraces) be their actual values, including any object references. This means that storing such a
   --  ScriptBacktrace will prevent those objects from being deallocated, so it's generally recommended not to do
   --  so.
   --  Godot types: the result is Array[ScriptBacktrace].
   function Capture_Script_Backtraces
     (Self              : Godot.Engine.Engine;
      Include_Variables : Boolean := False) return Godot.GArray;

   --  Returns true if the script is currently running inside the editor, otherwise returns false. This is useful
   --  for @tool scripts to conditionally draw editor helpers, or prevent accidentally running "game" code that
   --  would affect the scene state while in the editor:
   --
   --    if Engine.is_editor_hint():
   --        draw_gizmos()
   --    else:
   --        simulate_physics()
   --
   --  See Running code in the editor ($DOCS_URL/tutorials/plugins/running_code_in_the_editor.html) in the
   --  documentation for more information.
   --  Note: To detect whether the script is running on an editor build (such as when pressing F5), use
   --  OS.Has_Feature with the "editor" argument instead. OS.has_feature("editor") evaluate to true both when the
   --  script is running in the editor and when running the project from the editor, but returns false when run
   --  from an exported project.
   function Is_Editor_Hint (Self : Godot.Engine.Engine) return Boolean;

   --  Returns true if the engine is running embedded in the editor. This is useful to prevent attempting to
   --  update window mode or window flags that are not supported when running the project embedded in the editor.
   function Is_Embedded_In_Editor (Self : Godot.Engine.Engine) return Boolean;

   --  Returns the path to the MovieWriter's output file, or an empty string if the engine wasn't started in
   --  Movie Maker mode. The default path can be changed in ProjectSettings.editor/movie_writer/movie_file.
   function Get_Write_Movie_Path (Self : Godot.Engine.Engine) return Godot.GString;

   --  If false, stops printing messages (for example using @GlobalScope.Print) to the console, log files, and
   --  editor Output log. This property is equivalent to the ProjectSettings.application/run/disable_stdout
   --  project setting.
   --  Note: This does not stop printing errors or warnings produced by scripts to the console or log files, for
   --  more details see print_error_messages.
   procedure Set_Print_To_Stdout (Self : Godot.Engine.Engine; Enabled : Boolean);

   --  If false, stops printing messages (for example using @GlobalScope.Print) to the console, log files, and
   --  editor Output log. This property is equivalent to the ProjectSettings.application/run/disable_stdout
   --  project setting.
   --  Note: This does not stop printing errors or warnings produced by scripts to the console or log files, for
   --  more details see print_error_messages.
   function Is_Printing_To_Stdout (Self : Godot.Engine.Engine) return Boolean;

   --  If false, stops printing error and warning messages to the console and editor Output log. This can be used
   --  to hide error and warning messages during unit test suite runs. This property is equivalent to the
   --  ProjectSettings.application/run/disable_stderr project setting.
   --  Note: This property does not impact the editor's Errors tab when running a project from the editor.
   --  Warning: If set to false anywhere in the project, important error messages may be hidden even if they are
   --  emitted from other scripts. In a @tool script, this will also impact the editor itself. Do not report bugs
   --  before ensuring error messages are enabled (as they are by default).
   procedure Set_Print_Error_Messages (Self : Godot.Engine.Engine; Enabled : Boolean);

   --  If false, stops printing error and warning messages to the console and editor Output log. This can be used
   --  to hide error and warning messages during unit test suite runs. This property is equivalent to the
   --  ProjectSettings.application/run/disable_stderr project setting.
   --  Note: This property does not impact the editor's Errors tab when running a project from the editor.
   --  Warning: If set to false anywhere in the project, important error messages may be hidden even if they are
   --  emitted from other scripts. In a @tool script, this will also impact the editor itself. Do not report bugs
   --  before ensuring error messages are enabled (as they are by default).
   function Is_Printing_Error_Messages (Self : Godot.Engine.Engine) return Boolean;

   --  The methods above, called on the Singleton.
   procedure Set_Physics_Ticks_Per_Second (Physics_Ticks_Per_Second : Integer);
   function Get_Physics_Ticks_Per_Second return Integer;
   procedure Set_Max_Physics_Steps_Per_Frame (Max_Physics_Steps : Integer);
   function Get_Max_Physics_Steps_Per_Frame return Integer;
   procedure Set_Physics_Jitter_Fix (Physics_Jitter_Fix : Long_Float);
   function Get_Physics_Jitter_Fix return Long_Float;
   function Get_Physics_Interpolation_Fraction return Long_Float;
   procedure Set_Max_Fps (Max_Fps : Integer);
   function Get_Max_Fps return Integer;
   procedure Set_Time_Scale (Time_Scale : Long_Float);
   function Get_Time_Scale return Long_Float;
   function Get_Frames_Drawn return Integer;
   function Get_Frames_Per_Second return Long_Float;
   function Get_Physics_Frames return Interfaces.Unsigned_64;
   function Get_Process_Frames return Interfaces.Unsigned_64;
   function Get_Main_Loop return Godot.MainLoop.MainLoop'Class;
   function Get_Version_Info return Godot.Dictionary;
   function Get_Author_Info return Godot.Dictionary;
   function Get_Copyright_Info return Godot.GArray;
   function Get_Donor_Info return Godot.Dictionary;
   function Get_License_Info return Godot.Dictionary;
   function Get_License_Text return Godot.GString;
   function Get_Architecture_Name return Godot.GString;
   function Is_In_Physics_Frame return Boolean;
   function Has_Singleton (Name : Godot.StringName) return Boolean;
   function Get_Singleton (Name : Godot.StringName) return Godot.Object.Object'Class;
   procedure Register_Singleton (Name : Godot.StringName; Instance : Godot.Object.Object'Class);
   procedure Unregister_Singleton (Name : Godot.StringName);
   function Get_Singleton_List return Godot.PackedStringArray;
   function Register_Script_Language
     (Language : Godot.ScriptLanguage.ScriptLanguage'Class) return Godot.Global_Scope.Error;
   procedure Register_Script_Language (Language : Godot.ScriptLanguage.ScriptLanguage'Class);
   function Unregister_Script_Language
     (Language : Godot.ScriptLanguage.ScriptLanguage'Class) return Godot.Global_Scope.Error;
   procedure Unregister_Script_Language (Language : Godot.ScriptLanguage.ScriptLanguage'Class);
   function Get_Script_Language_Count return Integer;
   function Get_Script_Language (Index : Integer) return Godot.ScriptLanguage.ScriptLanguage'Class;
   function Capture_Script_Backtraces (Include_Variables : Boolean := False) return Godot.GArray;
   function Is_Editor_Hint return Boolean;
   function Is_Embedded_In_Editor return Boolean;
   function Get_Write_Movie_Path return Godot.GString;
   procedure Set_Print_To_Stdout (Enabled : Boolean);
   function Is_Printing_To_Stdout return Boolean;
   procedure Set_Print_Error_Messages (Enabled : Boolean);
   function Is_Printing_Error_Messages return Boolean;

   --  Make Extended, an Ada type derived from Engine, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Engine.Engine with private;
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
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "Engine", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Engine;
