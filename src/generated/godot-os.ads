--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.Logger;

package Godot.OS is

   --  Provides access to common operating system functionalities.
   --
   --  The OS class wraps the most common functionalities for communicating with the host operating system, such
   --  as the video driver, delays, environment variables, execution of binaries, command line, etc.
   --  Note: In Godot 4, OS functions related to window management, clipboard, and TTS were moved to the
   --  DisplayServer singleton (and the Window class). Functions related to time were removed and are only
   --  available in the Time class.
   type OS is new Godot.Object.Object with null record;

   type RenderingDriver is
      --  The Vulkan rendering driver. It requires Vulkan 1.0 support and automatically uses features from
      --  Vulkan 1.1, 1.2, and 1.3 if available.
     (RENDERING_DRIVER_VULKAN,
      --  The OpenGL 3 rendering driver. It uses OpenGL 3.3 Core Profile on desktop platforms, OpenGL ES 3.0
      --  on mobile devices, and WebGL 2.0 on Web.
      RENDERING_DRIVER_OPENGL3,
      --  The Direct3D 12 rendering driver. It requires the 12_0 feature level and Shader Model 6.0 support.
      RENDERING_DRIVER_D3D12,
      --  The Metal rendering driver.
      RENDERING_DRIVER_METAL);
   for RenderingDriver use
     (RENDERING_DRIVER_VULKAN => 0,
      RENDERING_DRIVER_OPENGL3 => 1,
      RENDERING_DRIVER_D3D12 => 2,
      RENDERING_DRIVER_METAL => 3);
   for RenderingDriver'Size use 64;

   type SystemDir is
      --  Refers to the Desktop directory path.
     (SYSTEM_DIR_DESKTOP,
      --  Refers to the DCIM (Digital Camera Images) directory path.
      SYSTEM_DIR_DCIM,
      --  Refers to the Documents directory path.
      SYSTEM_DIR_DOCUMENTS,
      --  Refers to the Downloads directory path.
      SYSTEM_DIR_DOWNLOADS,
      --  Refers to the Movies (or Videos) directory path.
      SYSTEM_DIR_MOVIES,
      --  Refers to the Music directory path.
      SYSTEM_DIR_MUSIC,
      --  Refers to the Pictures directory path.
      SYSTEM_DIR_PICTURES,
      --  Refers to the Ringtones directory path.
      SYSTEM_DIR_RINGTONES);
   for SystemDir use
     (SYSTEM_DIR_DESKTOP => 0,
      SYSTEM_DIR_DCIM => 1,
      SYSTEM_DIR_DOCUMENTS => 2,
      SYSTEM_DIR_DOWNLOADS => 3,
      SYSTEM_DIR_MOVIES => 4,
      SYSTEM_DIR_MUSIC => 5,
      SYSTEM_DIR_PICTURES => 6,
      SYSTEM_DIR_RINGTONES => 7);
   for SystemDir'Size use 64;

   type StdHandleType is
      --  Standard I/O device is invalid. No data can be received from or sent to these standard I/O devices.
     (STD_HANDLE_INVALID,
      --  Standard I/O device is a console. This typically occurs when Godot is run from a terminal with no
      --  redirection. This is also used for all standard I/O devices when running Godot from the editor, at
      --  least on desktop platforms.
      STD_HANDLE_CONSOLE,
      --  Standard I/O device is a regular file. This typically occurs with redirection from a terminal, e.g.
      --  godot > stdout.txt, godot < stdin.txt or godot > stdout_stderr.txt 2>&1.
      STD_HANDLE_FILE,
      --  Standard I/O device is a FIFO/pipe. This typically occurs with pipe usage from a terminal, e.g. echo
      --  "Hello" | godot.
      STD_HANDLE_PIPE,
      --  Standard I/O device type is unknown.
      STD_HANDLE_UNKNOWN);
   for StdHandleType use
     (STD_HANDLE_INVALID => 0,
      STD_HANDLE_CONSOLE => 1,
      STD_HANDLE_FILE => 2,
      STD_HANDLE_PIPE => 3,
      STD_HANDLE_UNKNOWN => 4);
   for StdHandleType'Size use 64;

   --  The engine's one instance of this class.
   function Singleton return OS;

   --  A new OS, like OS.new () in GDScript.
   function Create return OS'Class;

   --  Generates a PackedByteArray of cryptographically secure random bytes with given Size.
   --  Note: Generating large quantities of bytes using this method can result in locking and entropy of lower
   --  quality on most platforms. Using Crypto.Generate_Random_Bytes is preferred in most cases.
   function Get_Entropy (Self : Godot.OS.OS; Size : Integer) return Godot.PackedByteArray;

   --  Returns the list of certification authorities trusted by the operating system as a string of concatenated
   --  certificates in PEM format.
   function Get_System_Ca_Certificates (Self : Godot.OS.OS) return Godot.GString;

   --  Returns an array of connected MIDI device names, if they exist. Returns an empty array if the system MIDI
   --  driver has not previously been initialized with Open_Midi_Inputs. See also Close_Midi_Inputs.
   --  Note: This method is implemented on Linux, macOS, Windows, and Web.
   --  Note: On the Web platform, Web MIDI needs to be supported by the browser. For the time being
   --  (https://caniuse.com/midi), it is currently supported by all major browsers, except Safari.
   --  Note: On the Web platform, using MIDI input requires a browser permission to be granted first. This
   --  permission request is performed when calling Open_Midi_Inputs. The browser will refrain from processing
   --  MIDI input until the user accepts the permission request.
   function Get_Connected_Midi_Inputs (Self : Godot.OS.OS) return Godot.PackedStringArray;

   --  Initializes the singleton for the system MIDI driver, allowing Godot to receive InputEventMIDI. See also
   --  Get_Connected_Midi_Inputs and Close_Midi_Inputs.
   --  Note: This method is implemented on Linux, macOS, Windows, and Web.
   --  Note: On the Web platform, Web MIDI needs to be supported by the browser. For the time being
   --  (https://caniuse.com/midi), it is currently supported by all major browsers, except Safari.
   --  Note: On the Web platform, using MIDI input requires a browser permission to be granted first. This
   --  permission request is performed when calling Open_Midi_Inputs. The browser will refrain from processing
   --  MIDI input until the user accepts the permission request.
   procedure Open_Midi_Inputs (Self : Godot.OS.OS);

   --  Shuts down the system MIDI driver. Godot will no longer receive InputEventMIDI. See also Open_Midi_Inputs
   --  and Get_Connected_Midi_Inputs.
   --  Note: This method is implemented on Linux, macOS, Windows, and Web.
   procedure Close_Midi_Inputs (Self : Godot.OS.OS);

   --  Displays a modal dialog box using the host platform's implementation. The engine execution is blocked
   --  until the dialog is closed.
   procedure Alert
     (Self  : Godot.OS.OS;
      Text  : Godot.GString;
      Title : Godot.GString := "Alert!");

   --  Crashes the engine (or the editor if called within a @tool script). See also Kill.
   --  Note: This method should only be used for testing the system's crash handler, not for any other purpose.
   --  For general error reporting, use (in order of preference) @GDScript.Assert, @GlobalScope.Push_Error, or
   --  Alert.
   procedure Crash (Self : Godot.OS.OS; Message : Godot.GString);

   --  If true, the engine optimizes for low processor usage by only refreshing the screen if needed. Can improve
   --  battery consumption on mobile.
   --  Note: On start-up, this is the same as ProjectSettings.application/run/low_processor_mode.
   procedure Set_Low_Processor_Usage_Mode (Self : Godot.OS.OS; Enable : Boolean);

   --  If true, the engine optimizes for low processor usage by only refreshing the screen if needed. Can improve
   --  battery consumption on mobile.
   --  Note: On start-up, this is the same as ProjectSettings.application/run/low_processor_mode.
   function Is_In_Low_Processor_Usage_Mode (Self : Godot.OS.OS) return Boolean;

   --  The amount of sleeping between frames when the low-processor usage mode is enabled, in microseconds.
   --  Higher values will result in lower CPU usage. See also low_processor_usage_mode.
   --  Note: On start-up, this is the same as ProjectSettings.application/run/low_processor_mode_sleep_usec.
   procedure Set_Low_Processor_Usage_Mode_Sleep_Usec (Self : Godot.OS.OS; Usec : Integer);

   --  The amount of sleeping between frames when the low-processor usage mode is enabled, in microseconds.
   --  Higher values will result in lower CPU usage. See also low_processor_usage_mode.
   --  Note: On start-up, this is the same as ProjectSettings.application/run/low_processor_mode_sleep_usec.
   function Get_Low_Processor_Usage_Mode_Sleep_Usec (Self : Godot.OS.OS) return Integer;

   --  If true, the engine filters the time delta measured between each frame, and attempts to compensate for
   --  random variation. This only works on systems where V-Sync is active.
   --  Note: On start-up, this is the same as ProjectSettings.application/run/delta_smoothing.
   procedure Set_Delta_Smoothing (Self : Godot.OS.OS; Delta_Smoothing_Enabled : Boolean);

   --  If true, the engine filters the time delta measured between each frame, and attempts to compensate for
   --  random variation. This only works on systems where V-Sync is active.
   --  Note: On start-up, this is the same as ProjectSettings.application/run/delta_smoothing.
   function Is_Delta_Smoothing_Enabled (Self : Godot.OS.OS) return Boolean;

   --  Returns the number of logical CPU cores available on the host machine. On CPUs with HyperThreading
   --  enabled, this number will be greater than the number of physical CPU cores.
   function Get_Processor_Count (Self : Godot.OS.OS) return Integer;

   --  Returns the full name of the CPU model on the host machine (e.g. "Intel(R) Core(TM) i7-6700K CPU @
   --  4.00GHz").
   --  Note: This method is only implemented on Windows, macOS, Linux, Android (API level 31+), and iOS. On Web,
   --  Get_Processor_Name returns an empty string.
   function Get_Processor_Name (Self : Godot.OS.OS) return Godot.GString;

   --  Returns the list of font family names available.
   --  Note: This method is implemented on Android, iOS, Linux, macOS and Windows.
   function Get_System_Fonts (Self : Godot.OS.OS) return Godot.PackedStringArray;

   --  Returns the path to the system font file with Font_Name and style. Returns an empty string if no matching
   --  fonts found.
   --  The following aliases can be used to request default fonts: "sans-serif", "serif", "monospace", "cursive",
   --  and "fantasy".
   --  Note: Returned font might have different style if the requested style is not available.
   --  Note: This method is implemented on Android, iOS, Linux, macOS and Windows.
   function Get_System_Font_Path
     (Self      : Godot.OS.OS;
      Font_Name : Godot.GString;
      Weight    : Integer := 400;
      Stretch   : Integer := 100;
      Italic    : Boolean := False) return Godot.GString;

   --  Returns an array of the system substitute font file paths, which are similar to the font with Font_Name
   --  and style for the specified text, locale, and script. Returns an empty array if no matching fonts found.
   --  The following aliases can be used to request default fonts: "sans-serif", "serif", "monospace", "cursive",
   --  and "fantasy".
   --  Note: Depending on OS, it's not guaranteed that any of the returned fonts will be suitable for rendering
   --  specified text. Fonts should be loaded and checked in the order they are returned, and the first suitable
   --  one used.
   --  Note: Returned fonts might have different style if the requested style is not available or belong to a
   --  different font family.
   --  Note: This method is implemented on Android, iOS, Linux, macOS and Windows.
   function Get_System_Font_Path_For_Text
     (Self      : Godot.OS.OS;
      Font_Name : Godot.GString;
      Text      : Godot.GString;
      Locale    : Godot.GString := "";
      Script    : Godot.GString := "";
      Weight    : Integer := 400;
      Stretch   : Integer := 100;
      Italic    : Boolean := False) return Godot.PackedStringArray;

   --  Returns the file path to the current engine executable.
   --  Note: On macOS, if you want to launch another instance of Godot, always use Create_Instance instead of
   --  relying on the executable path.
   function Get_Executable_Path (Self : Godot.OS.OS) return Godot.GString;

   --  Reads a user input as a UTF-8 encoded string from the standard input. This operation can be blocking,
   --  which causes the window to freeze if Read_String_From_Stdin is called on the main thread.
   --  - If standard input is console, this method will block until the program receives a line break in standard
   --  input (usually by the user pressing Enter).
   --  - If standard input is pipe, this method will block until a specific amount of data is read or pipe is
   --  closed.
   --  - If standard input is a file, this method will read a specific amount of data (or less if end-of-file is
   --  reached) and return immediately.
   --  Note: This method automatically replaces \r\n line breaks with \n and removes them from the end of the
   --  string. Use Read_Buffer_From_Stdin to read the unprocessed data.
   --  Note: This method is implemented on Linux, macOS, and Windows.
   --  Note: On exported Windows builds, run the console wrapper executable to access the terminal. If standard
   --  input is console, calling this method without console wrapped will freeze permanently. If standard input
   --  is pipe or file, it can be used without console wrapper. If you need a single executable with full console
   --  support, use a custom build compiled with the windows_subsystem=console flag.
   function Read_String_From_Stdin (Self : Godot.OS.OS; Buffer_Size : Long_Long_Integer := 1024) return Godot.GString;

   --  Reads a user input as raw data from the standard input. This operation can be blocking, which causes the
   --  window to freeze if Read_Buffer_From_Stdin is called on the main thread.
   --  - If standard input is console, this method will block until the program receives a line break in standard
   --  input (usually by the user pressing Enter).
   --  - If standard input is pipe, this method will block until a specific amount of data is read or pipe is
   --  closed.
   --  - If standard input is a file, this method will read a specific amount of data (or less if end-of-file is
   --  reached) and return immediately.
   --  Note: This method is implemented on Linux, macOS, and Windows.
   --  Note: On exported Windows builds, run the console wrapper executable to access the terminal. If standard
   --  input is console, calling this method without console wrapped will freeze permanently. If standard input
   --  is pipe or file, it can be used without console wrapper. If you need a single executable with full console
   --  support, use a custom build compiled with the windows_subsystem=console flag.
   function Read_Buffer_From_Stdin
     (Self        : Godot.OS.OS;
      Buffer_Size : Long_Long_Integer := 1024) return Godot.PackedByteArray;

   --  Returns the type of the standard input device.
   --  Note: This method is implemented on Linux, macOS, and Windows.
   --  Note: On exported Windows builds, run the console wrapper executable to access the standard input. If you
   --  need a single executable with full console support, use a custom build compiled with the
   --  windows_subsystem=console flag.
   function Get_Stdin_Type (Self : Godot.OS.OS) return Godot.OS.StdHandleType;

   --  Returns the type of the standard output device.
   --  Note: This method is implemented on Linux, macOS, and Windows.
   function Get_Stdout_Type (Self : Godot.OS.OS) return Godot.OS.StdHandleType;

   --  Returns the type of the standard error device.
   --  Note: This method is implemented on Linux, macOS, and Windows.
   function Get_Stderr_Type (Self : Godot.OS.OS) return Godot.OS.StdHandleType;

   --  Executes the given process in a blocking way. The file specified in Path must exist and be executable. The
   --  system path resolution will be used. The Arguments are used in the given order, separated by spaces, and
   --  wrapped in quotes.
   --  If an Output array is provided, the complete shell output of the process is appended to Output as a single
   --  String element. If Read_Stderr is true, the output to the standard error stream is also appended to the
   --  array.
   --  On Windows, if Open_Console is true and the process is a console app, a new terminal window is opened.
   --  This method returns the exit code of the command, or -1 if the process fails to execute.
   --  Note: The main thread will be blocked until the executed command terminates. Use Thread to create a
   --  separate thread that will not block the main thread, or use Create_Process to create a completely
   --  independent process.
   --  For example, to retrieve a list of the working directory's contents:
   --
   --    var output = []
   --    var exit_code = OS.execute("ls", ["-l", "/tmp"], output)
   --
   --  If you wish to access a shell built-in or execute a composite command, a platform-specific shell can be
   --  invoked. For example:
   --
   --    var output = []
   --    OS.execute("CMD.exe", ["/C", "cd %TEMP% && dir"], output)
   --
   --  Note: This method is implemented on Android, Linux, macOS, and Windows.
   --  Note: To execute a Windows command interpreter built-in command, specify cmd.exe in Path, /c as the first
   --  argument, and the desired command as the second argument.
   --  Note: To execute a PowerShell built-in command, specify powershell.exe in Path, -Command as the first
   --  argument, and the desired command as the second argument.
   --  Note: To execute a Unix shell built-in command, specify shell executable name in Path, -c as the first
   --  argument, and the desired command as the second argument.
   --  Note: On macOS, sandboxed applications are limited to run only embedded helper executables, specified
   --  during export.
   --  Note: On Android, system commands such as dumpsys can only be run on a rooted device.
   function Execute
     (Self         : Godot.OS.OS;
      Path         : Godot.GString;
      Arguments    : Godot.PackedStringArray;
      Output       : Godot.GArray := Godot.Empty;
      Read_Stderr  : Boolean := False;
      Open_Console : Boolean := False) return Integer;

   --  Creates a new process that runs independently of Godot with redirected IO. It will not terminate when
   --  Godot terminates. The path specified in Path must exist and be an executable file or macOS .app bundle.
   --  The path is resolved based on the current platform. The Arguments are used in the given order and
   --  separated by a space.
   --  If Blocking is false, created pipes work in non-blocking mode, i.e. read and write operations will return
   --  immediately. Use FileAccess.Get_Error to check if the last read/write operation was successful.
   --  If the process cannot be created, this method returns an empty Dictionary. Otherwise, this method returns
   --  a Dictionary with the following keys:
   --  - "stdio" - FileAccess to access the process stdin and stdout pipes (read/write).
   --  - "stderr" - FileAccess to access the process stderr pipe (read only).
   --  - "pid" - Process ID as an int, which you can use to monitor the process (and potentially terminate it
   --  with Kill).
   --  Note: This method is implemented on Android, Linux, macOS, and Windows.
   --  Note: To execute a Windows command interpreter built-in command, specify cmd.exe in Path, /c as the first
   --  argument, and the desired command as the second argument.
   --  Note: To execute a PowerShell built-in command, specify powershell.exe in Path, -Command as the first
   --  argument, and the desired command as the second argument.
   --  Note: To execute a Unix shell built-in command, specify shell executable name in Path, -c as the first
   --  argument, and the desired command as the second argument.
   --  Note: On macOS, sandboxed applications are limited to run only embedded helper executables, specified
   --  during export or system .app bundle, system .app bundles will ignore arguments.
   function Execute_With_Pipe
     (Self      : Godot.OS.OS;
      Path      : Godot.GString;
      Arguments : Godot.PackedStringArray;
      Blocking  : Boolean := True) return Godot.Dictionary;

   --  Creates a new process that runs independently of Godot. It will not terminate when Godot terminates. The
   --  path specified in Path must exist and be an executable file or macOS .app bundle. The path is resolved
   --  based on the current platform. The Arguments are used in the given order and separated by a space.
   --  On Windows, if Open_Console is true and the process is a console app, a new terminal window will be
   --  opened.
   --  If the process is successfully created, this method returns its process ID, which you can use to monitor
   --  the process (and potentially terminate it with Kill). Otherwise, this method returns -1.
   --  Example: Run another instance of the project:
   --
   --    var pid = OS.create_process(OS.get_executable_path(), [])
   --
   --  See Execute if you wish to run an external command and retrieve the results.
   --  Note: This method is implemented on Android, Linux, macOS, and Windows.
   --  Note: On macOS, sandboxed applications are limited to run only embedded helper executables, specified
   --  during export or system .app bundle, system .app bundles will ignore arguments.
   function Create_Process
     (Self         : Godot.OS.OS;
      Path         : Godot.GString;
      Arguments    : Godot.PackedStringArray;
      Open_Console : Boolean := False) return Integer;

   --  Creates a new instance of Godot that runs independently. The Arguments are used in the given order and
   --  separated by a space.
   --  If the process is successfully created, this method returns the new process's ID, which you can use to
   --  monitor the process (and potentially terminate it with Kill). If the process cannot be created, this
   --  method returns -1.
   --  See Create_Process if you wish to run a different process.
   --  Note: This method is implemented on Android, Linux, macOS, and Windows.
   function Create_Instance (Self : Godot.OS.OS; Arguments : Godot.PackedStringArray) return Integer;

   --  Opens one or more files/directories with the specified application. The Program_Path specifies the path to
   --  the application to use for opening the files, and Paths contains an array of file/directory paths to open.
   --  Note: This method is mostly only relevant for macOS, where opening files using Create_Process might fail.
   --  On other platforms, this falls back to using Create_Process.
   --  Note: On macOS, Program_Path should ideally be the path to a .app bundle.
   function Open_With_Program
     (Self         : Godot.OS.OS;
      Program_Path : Godot.GString;
      Paths        : Godot.PackedStringArray) return Godot.Global_Scope.Error;

   --  Open_With_Program, raising Godot_Error unless the result is OK.
   procedure Open_With_Program
     (Self         : Godot.OS.OS;
      Program_Path : Godot.GString;
      Paths        : Godot.PackedStringArray);

   --  Kill (terminate) the process identified by the given process ID (Pid), such as the ID returned by Execute
   --  in non-blocking mode. See also Crash.
   --  Note: This method can also be used to kill processes that were not spawned by the engine.
   --  Note: This method is implemented on Android, iOS, Linux, macOS and Windows.
   function Kill (Self : Godot.OS.OS; Pid : Integer) return Godot.Global_Scope.Error;

   --  Kill, raising Godot_Error unless the result is OK.
   procedure Kill (Self : Godot.OS.OS; Pid : Integer);

   --  Requests the OS to open a resource identified by Uri with the most appropriate program. For example:
   --  - OS.shell_open("C:\\Users\\name\\Downloads") on Windows opens the file explorer at the user's Downloads
   --  folder.
   --  - OS.shell_open("C:/Users/name/Downloads") also works on Windows and opens the file explorer at the user's
   --  Downloads folder.
   --  - OS.shell_open("https://godotengine.org") opens the default web browser on the official Godot website.
   --  - OS.shell_open("mailto:example@example.com") opens the default email client with the "To" field set to
   --  example@example.com. See RFC 2368 - The mailto URL scheme (https://datatracker.ietf.org/doc/html/rfc2368)
   --  for a list of fields that can be added.
   --  Use ProjectSettings.Globalize_Path to convert a res:// or user:// project path into a system path for use
   --  with this method.
   --  Note: Use String.Uri_Encode to encode characters within URLs in a URL-safe, portable way. This is
   --  especially required for line breaks. Otherwise, Shell_Open may not work correctly in a project exported to
   --  the Web platform.
   --  Note: This method is implemented on Android, iOS, Web, Linux, macOS and Windows.
   function Shell_Open (Self : Godot.OS.OS; Uri : Godot.GString) return Godot.Global_Scope.Error;

   --  Shell_Open, raising Godot_Error unless the result is OK.
   procedure Shell_Open (Self : Godot.OS.OS; Uri : Godot.GString);

   --  Requests the OS to open the file manager, navigate to the given File_Or_Dir_Path and select the target
   --  file or folder.
   --  If Open_Folder is true and File_Or_Dir_Path is a valid directory path, the OS will open the file manager
   --  and navigate to the target folder without selecting anything.
   --  Use ProjectSettings.Globalize_Path to convert a res:// or user:// project path into a system path to use
   --  with this method.
   --  Note: This method is currently only implemented on Windows and macOS. On other platforms, it will fallback
   --  to Shell_Open with a directory path of File_Or_Dir_Path prefixed with file://.
   function Shell_Show_In_File_Manager
     (Self             : Godot.OS.OS;
      File_Or_Dir_Path : Godot.GString;
      Open_Folder      : Boolean := True) return Godot.Global_Scope.Error;

   --  Shell_Show_In_File_Manager, raising Godot_Error unless the result is OK.
   procedure Shell_Show_In_File_Manager
     (Self             : Godot.OS.OS;
      File_Or_Dir_Path : Godot.GString;
      Open_Folder      : Boolean := True);

   --  Returns true if the child process ID (Pid) is still running or false if it has terminated. Pid must be a
   --  valid ID generated from Create_Process.
   --  Note: This method is implemented on Android, iOS, Linux, macOS, and Windows.
   function Is_Process_Running (Self : Godot.OS.OS; Pid : Integer) return Boolean;

   --  Returns the exit code of a spawned process once it has finished running (see Is_Process_Running).
   --  Returns -1 if the Pid is not a PID of a spawned child process, the process is still running, or the method
   --  is not implemented for the current platform.
   --  Note: Returns -1 if the Pid is a macOS bundled app process.
   --  Note: This method is implemented on Android, Linux, macOS and Windows.
   function Get_Process_Exit_Code (Self : Godot.OS.OS; Pid : Integer) return Integer;

   --  Returns the number used by the host machine to uniquely identify this application.
   --  Note: On Web, this method always returns 0.
   function Get_Process_Id (Self : Godot.OS.OS) return Integer;

   --  Returns true if the environment variable with the name Variable exists.
   --  Note: Double-check the casing of Variable. Environment variable names are case-sensitive on all platforms
   --  except Windows.
   function Has_Environment (Self : Godot.OS.OS; Variable : Godot.GString) return Boolean;

   --  Returns the value of the given environment variable, or an empty string if Variable doesn't exist.
   --  Note: Double-check the casing of Variable. Environment variable names are case-sensitive on all platforms
   --  except Windows.
   --  Note: On macOS, applications do not have access to shell environment variables.
   function Get_Environment (Self : Godot.OS.OS; Variable : Godot.GString) return Godot.GString;

   --  Sets the value of the environment variable Variable to Value. The environment variable will be set for the
   --  Godot process and any process executed with Execute after running Set_Environment. The environment
   --  variable will not persist to processes run after the Godot process was terminated.
   --  Note: Environment variable names are case-sensitive on all platforms except Windows. The Variable name
   --  cannot be empty or include the = character. On Windows, there is a 32767 characters limit for the combined
   --  length of Variable, Value, and the = and null terminator characters that will be registered in the
   --  environment block.
   procedure Set_Environment
     (Self     : Godot.OS.OS;
      Variable : Godot.GString;
      Value    : Godot.GString);

   --  Removes the given environment variable from the current environment, if it exists. The Variable name
   --  cannot be empty or include the = character. The environment variable will be removed for the Godot process
   --  and any process executed with Execute after running Unset_Environment. The removal of the environment
   --  variable will not persist to processes run after the Godot process was terminated.
   --  Note: Environment variable names are case-sensitive on all platforms except Windows.
   procedure Unset_Environment (Self : Godot.OS.OS; Variable : Godot.GString);

   --  Returns the name of the host platform.
   --  - On Windows, this is "Windows".
   --  - On macOS, this is "macOS".
   --  - On Linux-based operating systems, this is "Linux".
   --  - On BSD-based operating systems, this is "FreeBSD", "NetBSD", "OpenBSD", or "BSD" as a fallback.
   --  - On Android, this is "Android".
   --  - On iOS, this is "iOS".
   --  - On Web, this is "Web".
   --  Note: Custom builds of the engine may support additional platforms, such as consoles, possibly returning
   --  other names.
   --
   --    match OS.get_name():
   --        "Windows":
   --            print("Welcome to Windows!")
   --        "macOS":
   --            print("Welcome to macOS!")
   --        "Linux", "FreeBSD", "NetBSD", "OpenBSD", "BSD":
   --            print("Welcome to Linux/BSD!")
   --        "Android":
   --            print("Welcome to Android!")
   --        "iOS":
   --            print("Welcome to iOS!")
   --        "Web":
   --            print("Welcome to the Web!")
   --
   --  Note: On Web platforms, it is still possible to determine the host platform's OS with feature tags. See
   --  Has_Feature.
   function Get_Name (Self : Godot.OS.OS) return Godot.GString;

   --  Returns the name of the distribution for Linux and BSD platforms (e.g. "Ubuntu", "Manjaro", "OpenBSD",
   --  etc.).
   --  Returns the same value as Get_Name for stock Android ROMs, but attempts to return the custom ROM name for
   --  popular Android derivatives such as "LineageOS".
   --  Returns the same value as Get_Name for other platforms.
   --  Note: This method is not supported on the Web platform. It returns an empty string.
   function Get_Distribution_Name (Self : Godot.OS.OS) return Godot.GString;

   --  Returns the exact production and build version of the operating system. This is different from the branded
   --  version used in marketing. This helps to distinguish between different releases of operating systems,
   --  including minor versions, and insider and custom builds.
   --  - For Windows, the major and minor version are returned, as well as the build number. For example, the
   --  returned string may look like 10.0.9926 for a build of Windows 10.
   --  - For rolling distributions, such as Arch Linux, an empty string is returned.
   --  - For macOS and iOS, the major and minor version are returned, as well as the patch number.
   --  - For Android, the SDK version and the incremental build number are returned. If it's a custom ROM, it
   --  attempts to return its version instead.
   --  Note: This method is not supported on the Web platform. It returns an empty string.
   function Get_Version (Self : Godot.OS.OS) return Godot.GString;

   --  Returns the branded version used in marketing, followed by the build number (on Windows), the version
   --  number (on macOS), or the SDK version and incremental build number (on Android). Examples include 11
   --  (build 22000), Sequoia (15.0.0), and 15 (SDK 35 build abc528-11988f).
   --  This value can then be appended to Get_Name to get a full, human-readable operating system name and
   --  version combination for the operating system. Windows feature updates such as 24H2 are not contained in
   --  the resulting string, but Windows Server is recognized as such (e.g. 2025 (build 26100) for Windows Server
   --  2025).
   --  Note: This method is only supported on Windows, macOS, and Android. On other operating systems, it returns
   --  the same value as Get_Version.
   function Get_Version_Alias (Self : Godot.OS.OS) return Godot.GString;

   --  Returns the command-line arguments passed to the engine, excluding arguments processed by the engine, such
   --  as --headless and --fullscreen.
   --
   --    # Godot has been executed with the following command:
   --    # godot --headless --verbose --scene my_scene.tscn --custom
   --    OS.get_cmdline_args() # Returns ["--scene", "my_scene.tscn", "--custom"]
   --
   --  Command-line arguments can be written in any form, including both --key value and --key=value forms so
   --  they can be properly parsed, as long as custom command-line arguments do not conflict with engine
   --  arguments.
   --  You can also incorporate environment variables using the Get_Environment method.
   --  You can set ProjectSettings.editor/run/main_run_args to define command-line arguments to be passed by the
   --  editor when running the project.
   --  Example: Parse command-line arguments into a Dictionary using the --key=value form for arguments:
   --
   --    var arguments = {}
   --    for argument in OS.get_cmdline_args():
   --        if argument.contains("="):
   --            var key_value = argument.split("=")
   --            arguments[key_value[0].trim_prefix("--")] = key_value[1]
   --        else:
   --            # Options without an argument will be present in the dictionary,
   --            # with the value set to an empty string.
   --            arguments[argument.trim_prefix("--")] = ""
   --
   --  Note: Passing custom user arguments directly is not recommended, as the engine may discard or modify them.
   --  Instead, pass the standard UNIX double dash (--) and then the custom arguments, which the engine will
   --  ignore by design. These can be read via Get_Cmdline_User_Args.
   function Get_Cmdline_Args (Self : Godot.OS.OS) return Godot.PackedStringArray;

   --  Returns the command-line user arguments passed to the engine. User arguments are ignored by the engine and
   --  reserved for the user. They are passed after the double dash -- argument. ++ may be used when -- is
   --  intercepted by another program (such as startx).
   --
   --    # Godot has been executed with the following command:
   --    # godot --fullscreen --custom -- --level=2 --hardcore
   --
   --    OS.get_cmdline_args()      # Returns ["--custom"]
   --    OS.get_cmdline_user_args() # Returns ["--level=2", "--hardcore"]
   --
   --  To get arguments passed before -- or ++, use Get_Cmdline_Args.
   function Get_Cmdline_User_Args (Self : Godot.OS.OS) return Godot.PackedStringArray;

   --  Returns the video adapter driver name and version for the user's currently active graphics card, as a
   --  PackedStringArray. See also RenderingServer.Get_Video_Adapter_Api_Version.
   --  The first element holds the driver name, such as nvidia, amdgpu, etc.
   --  The second element holds the driver version. For example, on the nvidia driver on a Linux/BSD platform,
   --  the version is in the format 510.85.02. For Windows, the driver's format is 31.0.15.1659.
   --  Note: This method is only supported on Linux/BSD and Windows when not running in headless mode. On other
   --  platforms, it returns an empty array.
   --  Note: This method will run slowly the first time it is called in a session; it can take several seconds
   --  depending on the operating system and hardware. It is blocking if called on the main thread, so it's
   --  recommended to call it on a separate thread using Thread. This allows the engine to keep running while the
   --  information is being retrieved. However, Get_Video_Adapter_Driver_Info is not thread-safe, so it should
   --  not be called from multiple threads at the same time.
   --
   --    var thread = Thread.new()
   --
   --    func _ready():
   --        thread.start(
   --            func():
   --                var driver_info = OS.get_video_adapter_driver_info()
   --                if not driver_info.is_empty():
   --                    print("Driver: %s %s" % [driver_info[0], driver_info[1]])
   --                else:
   --                    print("Driver: (unknown)")
   --        )
   --
   --    func _exit_tree():
   --        thread.wait_to_finish()
   function Get_Video_Adapter_Driver_Info (Self : Godot.OS.OS) return Godot.PackedStringArray;

   --  If Restart is true, restarts the project automatically when it is exited with SceneTree.Quit or
   --  Node.NOTIFICATION_WM_CLOSE_REQUEST. Command-line Arguments can be supplied. To restart the project with
   --  the same command line arguments as originally used to run the project, pass Get_Cmdline_Args as the value
   --  for Arguments.
   --  This method can be used to apply setting changes that require a restart. See also Is_Restart_On_Exit_Set
   --  and Get_Restart_On_Exit_Arguments.
   --  Note: This method is only effective on desktop platforms, and only when the project isn't started from the
   --  editor. It will have no effect on mobile and Web platforms, or when the project is started from the
   --  editor.
   --  Note: If the project process crashes or is killed by the user (by sending SIGKILL instead of the usual
   --  SIGTERM), the project won't restart automatically.
   procedure Set_Restart_On_Exit
     (Self      : Godot.OS.OS;
      Restart   : Boolean;
      Arguments : Godot.PackedStringArray := Godot.Empty);

   --  Returns true if the project will automatically restart when it exits for any reason, false otherwise. See
   --  also Set_Restart_On_Exit and Get_Restart_On_Exit_Arguments.
   function Is_Restart_On_Exit_Set (Self : Godot.OS.OS) return Boolean;

   --  Returns the list of command line arguments that will be used when the project automatically restarts using
   --  Set_Restart_On_Exit. See also Is_Restart_On_Exit_Set.
   function Get_Restart_On_Exit_Arguments (Self : Godot.OS.OS) return Godot.PackedStringArray;

   --  Delays execution of the current thread by Usec microseconds. Usec must be greater than or equal to 0.
   --  Otherwise, Delay_Usec does nothing and prints an error message.
   --  Note: Delay_Usec is a blocking way to delay code execution. To delay code execution in a non-blocking way,
   --  you may use SceneTree.Create_Timer. Awaiting with a SceneTreeTimer delays the execution of code placed
   --  below the await without affecting the rest of the project (or editor, for EditorPlugins and
   --  EditorScripts).
   --  Note: When Delay_Usec is called on the main thread, it will freeze the project and will prevent it from
   --  redrawing and registering input until the delay has passed. When using Delay_Usec as part of an
   --  EditorPlugin or EditorScript, it will freeze the editor but won't freeze the project if it is currently
   --  running (since the project is an independent child process).
   procedure Delay_Usec (Self : Godot.OS.OS; Usec : Integer);

   --  Delays execution of the current thread by Msec milliseconds. Msec must be greater than or equal to 0.
   --  Otherwise, Delay_Msec does nothing and prints an error message.
   --  Note: Delay_Msec is a blocking way to delay code execution. To delay code execution in a non-blocking way,
   --  you may use SceneTree.Create_Timer. Awaiting with SceneTreeTimer delays the execution of code placed below
   --  the await without affecting the rest of the project (or editor, for EditorPlugins and EditorScripts).
   --  Note: When Delay_Msec is called on the main thread, it will freeze the project and will prevent it from
   --  redrawing and registering input until the delay has passed. When using Delay_Msec as part of an
   --  EditorPlugin or EditorScript, it will freeze the editor but won't freeze the project if it is currently
   --  running (since the project is an independent child process).
   procedure Delay_Msec (Self : Godot.OS.OS; Msec : Integer);

   --  Returns the host OS locale as a String of the form language_Script_COUNTRY_VARIANT@extra. Every substring
   --  after language is optional and may not exist.
   --  - language - 2 or 3-letter language code (https://en.wikipedia.org/wiki/List_of_ISO_639-1_codes), in lower
   --  case.
   --  - [code skip-lint]Script[/code] - 4-letter script code (https://en.wikipedia.org/wiki/ISO_15924), in title
   --  case.
   --  - COUNTRY - 2 or 3-letter country code (https://en.wikipedia.org/wiki/ISO_3166-1), in upper case.
   --  - VARIANT - language variant, region, and sort order. The variant can have any number of underscored
   --  keywords.
   --  - extra - semicolon separated list of additional key words. This may include currency, calendar, sort
   --  order, and numbering system information.
   --  If you want only the language code and not the fully specified locale from the OS, you can use
   --  Get_Locale_Language.
   function Get_Locale (Self : Godot.OS.OS) return Godot.GString;

   --  Returns an array of locales preferred by the user, in order of preference. Each locale is as a String on
   --  the form language_Script_COUNTRY_VARIANT@extra. Every substring after language is optional and may not
   --  exist.
   --  - language - 2 or 3-letter language code (https://en.wikipedia.org/wiki/List_of_ISO_639-1_codes), in lower
   --  case.
   --  - [code skip-lint]Script[/code] - 4-letter script code (https://en.wikipedia.org/wiki/ISO_15924), in title
   --  case.
   --  - COUNTRY - 2 or 3-letter country code (https://en.wikipedia.org/wiki/ISO_3166-1), in upper case.
   --  - VARIANT - language variant, region, and sort order. The variant can have any number of underscored
   --  keywords.
   --  - extra - semicolon separated list of additional key words. This may include currency, calendar, sort
   --  order, and numbering system information.
   --  Note: This method is implemented on macOS, iOS, and Windows.
   function Get_Preferred_Locales (Self : Godot.OS.OS) return Godot.PackedStringArray;

   --  Returns the host OS locale's 2 or 3-letter language code
   --  (https://en.wikipedia.org/wiki/List_of_ISO_639-1_codes) as a string which should be consistent on all
   --  platforms. This is equivalent to extracting the language part of the Get_Locale string.
   --  This can be used to narrow down fully specified locale strings to only the "common" language code, when
   --  you don't need the additional information about country code or variants. For example, for a French
   --  Canadian user with fr_CA locale, this would return fr.
   function Get_Locale_Language (Self : Godot.OS.OS) return Godot.GString;

   --  Returns the model name of the current device.
   --  Note: This method is implemented on Android, iOS, macOS, and Windows. Returns "GenericDevice" on
   --  unsupported platforms.
   function Get_Model_Name (Self : Godot.OS.OS) return Godot.GString;

   --  Returns true if the user:// file system is persistent, that is, its state is the same after a player quits
   --  and starts the game again. Relevant to the Web platform, where this persistence may be unavailable.
   function Is_Userfs_Persistent (Self : Godot.OS.OS) return Boolean;

   --  Returns true if the engine was executed with the --verbose or -v command line argument, or if
   --  ProjectSettings.debug/settings/stdout/verbose_stdout is true. See also @GlobalScope.Print_Verbose.
   function Is_Stdout_Verbose (Self : Godot.OS.OS) return Boolean;

   --  Returns true if the Godot binary used to run the project is a debug export template, or when running in
   --  the editor.
   --  Returns false if the Godot binary used to run the project is a release export template.
   --  Note: To check whether the Godot binary used to run the project is an export template (debug or release),
   --  use OS.has_feature("template") instead.
   function Is_Debug_Build (Self : Godot.OS.OS) return Boolean;

   --  Returns the amount of static memory being used by the program in bytes. Only works in debug builds.
   function Get_Static_Memory_Usage (Self : Godot.OS.OS) return Interfaces.Unsigned_64;

   --  Returns the maximum amount of static memory used. Only works in debug builds.
   function Get_Static_Memory_Peak_Usage (Self : Godot.OS.OS) return Interfaces.Unsigned_64;

   --  Returns a Dictionary containing information about the current memory with the following entries:
   --  - "physical" - total amount of usable physical memory in bytes. This value can be slightly less than the
   --  actual physical memory amount, since it does not include memory reserved by the kernel and devices.
   --  - "free" - amount of physical memory, that can be immediately allocated without disk access or other
   --  costly operations, in bytes. The process might be able to allocate more physical memory, but this action
   --  will require moving inactive pages to disk, which can be expensive.
   --  - "available" - amount of memory that can be allocated without extending the swap file(s), in bytes. This
   --  value includes both physical memory and swap.
   --  - "stack" - size of the current thread stack in bytes.
   --  Note: Each entry's value may be -1 if it is unknown.
   function Get_Memory_Info (Self : Godot.OS.OS) return Godot.Dictionary;

   --  Moves the file or directory at the given Path to the system's recycle bin. See also DirAccess.Remove.
   --  The method takes only global paths, so you may need to use ProjectSettings.Globalize_Path. Do not use it
   --  for files in res:// as it will not work in exported projects.
   --  Returns FAILED if the file or directory cannot be found, or the system does not support this method.
   --
   --    var file_to_remove = "user://slot1.save"
   --    OS.move_to_trash(ProjectSettings.globalize_path(file_to_remove))
   --
   --  Note: This method is implemented on Android, Linux, macOS and Windows.
   --  Note: If the user has disabled the recycle bin on their system, the file will be permanently deleted
   --  instead.
   function Move_To_Trash (Self : Godot.OS.OS; Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Move_To_Trash, raising Godot_Error unless the result is OK.
   procedure Move_To_Trash (Self : Godot.OS.OS; Path : Godot.GString);

   --  Returns the absolute directory path where user data is written (the user:// directory in Godot). The path
   --  depends on the project name and ProjectSettings.application/config/use_custom_user_dir.
   --  - On Windows, this is %AppData%\Godot\app_userdata\[project_name], or %AppData%\[custom_name] if
   --  use_custom_user_dir is set. %AppData% expands to %UserProfile%\AppData\Roaming.
   --  - On macOS, this is ~/Library/Application Support/Godot/app_userdata/[project_name], or
   --  ~/Library/Application Support/[custom_name] if use_custom_user_dir is set.
   --  - On Linux and BSD, this is ~/.local/share/godot/app_userdata/[project_name], or
   --  ~/.local/share/[custom_name] if use_custom_user_dir is set.
   --  - On Android and iOS, this is a sandboxed directory in either internal or external storage, depending on
   --  the user's configuration.
   --  - On Web, this is a virtual directory managed by the browser.
   --  If the project name is empty, [project_name] falls back to [unnamed project].
   --  Not to be confused with Get_Data_Dir, which returns the global (non-project-specific) user home directory.
   function Get_User_Data_Dir (Self : Godot.OS.OS) return Godot.GString;

   --  Returns the path to commonly used folders across different platforms, as defined by Dir. See the SystemDir
   --  constants for available locations.
   --  Note: This method is implemented on Android, Linux, macOS and Windows.
   --  Note: Shared storage is implemented on Android and allows to differentiate between app specific and shared
   --  directories, if Shared_Storage is true. Shared directories have additional restrictions on Android.
   function Get_System_Dir
     (Self           : Godot.OS.OS;
      Dir            : Godot.OS.SystemDir;
      Shared_Storage : Boolean := True) return Godot.GString;

   --  Returns the global user configuration directory according to the operating system's standards.
   --  On the Linux/BSD platform, this path can be overridden by setting the XDG_CONFIG_HOME environment variable
   --  before starting the project. See File paths in Godot projects ($DOCS_URL/tutorials/io/data_paths.html) in
   --  the documentation for more information. See also Get_Cache_Dir and Get_Data_Dir.
   --  Not to be confused with Get_User_Data_Dir, which returns the project-specific user data path.
   function Get_Config_Dir (Self : Godot.OS.OS) return Godot.GString;

   --  Returns the global user data directory according to the operating system's standards.
   --  On the Linux/BSD platform, this path can be overridden by setting the XDG_DATA_HOME environment variable
   --  before starting the project. See File paths in Godot projects ($DOCS_URL/tutorials/io/data_paths.html) in
   --  the documentation for more information. See also Get_Cache_Dir and Get_Config_Dir.
   --  Not to be confused with Get_User_Data_Dir, which returns the project-specific user data path.
   function Get_Data_Dir (Self : Godot.OS.OS) return Godot.GString;

   --  Returns the global cache data directory according to the operating system's standards.
   --  On the Linux/BSD platform, this path can be overridden by setting the XDG_CACHE_HOME environment variable
   --  before starting the project. See File paths in Godot projects ($DOCS_URL/tutorials/io/data_paths.html) in
   --  the documentation for more information. See also Get_Config_Dir and Get_Data_Dir.
   --  Not to be confused with Get_User_Data_Dir, which returns the project-specific user data path.
   function Get_Cache_Dir (Self : Godot.OS.OS) return Godot.GString;

   --  Returns the global temporary data directory according to the operating system's standards.
   function Get_Temp_Dir (Self : Godot.OS.OS) return Godot.GString;

   --  Returns a string that is unique to the device.
   --  Note: This string may change without notice if the user reinstalls their operating system, upgrades it, or
   --  modifies their hardware. This means it should generally not be used to encrypt persistent data, as the
   --  data saved before an unexpected ID change would become inaccessible. The returned string may also be
   --  falsified using external programs, so do not rely on the string returned by this method for security
   --  purposes.
   --  Note: On Web, returns an empty string and generates an error, as this method cannot be implemented for
   --  security reasons.
   function Get_Unique_Id (Self : Godot.OS.OS) return Godot.GString;

   --  Returns the given keycode as a String.
   --
   --    print(OS.get_keycode_string(KEY_C))                    # Prints "C"
   --    print(OS.get_keycode_string(KEY_ESCAPE))               # Prints "Escape"
   --    print(OS.get_keycode_string(KEY_MASK_SHIFT | KEY_TAB)) # Prints "Shift+Tab"
   --
   --  See also Find_Keycode_From_String, InputEventKey.keycode, and InputEventKey.Get_Keycode_With_Modifiers.
   function Get_Keycode_String (Self : Godot.OS.OS; Code : Godot.Global_Scope.Key) return Godot.GString;

   --  Returns true if the input keycode corresponds to a Unicode character. For a list of codes, see the Key
   --  constants.
   --
   --    print(OS.is_keycode_unicode(KEY_G))      # Prints true
   --    print(OS.is_keycode_unicode(KEY_KP_4))   # Prints true
   --    print(OS.is_keycode_unicode(KEY_TAB))    # Prints false
   --    print(OS.is_keycode_unicode(KEY_ESCAPE)) # Prints false
   function Is_Keycode_Unicode (Self : Godot.OS.OS; Code : Wide_Wide_Character) return Boolean;

   --  Finds the keycode for the given string. The returned values are equivalent to the Key constants.
   --
   --    print(OS.find_keycode_from_string("C"))         # Prints 67 (KEY_C)
   --    print(OS.find_keycode_from_string("Escape"))    # Prints 4194305 (KEY_ESCAPE)
   --    print(OS.find_keycode_from_string("Shift+Tab")) # Prints 37748738 (KEY_MASK_SHIFT | KEY_TAB)
   --    print(OS.find_keycode_from_string("Unknown"))   # Prints 0 (KEY_NONE)
   --
   --  See also Get_Keycode_String.
   function Find_Keycode_From_String (Self : Godot.OS.OS; String : Godot.GString) return Godot.Global_Scope.Key;

   --  If Enabled is true, when opening a file for writing, a temporary file is used in its place. When closed,
   --  it is automatically applied to the target file.
   --  This can useful when files may be opened by other applications, such as antiviruses, text editors, or even
   --  the Godot editor itself.
   procedure Set_Use_File_Access_Save_And_Swap (Self : Godot.OS.OS; Enabled : Boolean);

   --  Assigns the given name to the current thread. Returns ERR_UNAVAILABLE if unavailable on the current
   --  platform.
   function Set_Thread_Name (Self : Godot.OS.OS; Name : Godot.GString) return Godot.Global_Scope.Error;

   --  Set_Thread_Name, raising Godot_Error unless the result is OK.
   procedure Set_Thread_Name (Self : Godot.OS.OS; Name : Godot.GString);

   --  Returns the ID of the current thread. This can be used in logs to ease debugging of multi-threaded
   --  applications.
   --  Note: Thread IDs are not deterministic and may be reused across application restarts.
   function Get_Thread_Caller_Id (Self : Godot.OS.OS) return Interfaces.Unsigned_64;

   --  Returns the ID of the main thread. See Get_Thread_Caller_Id.
   --  Note: Thread IDs are not deterministic and may be reused across application restarts.
   function Get_Main_Thread_Id (Self : Godot.OS.OS) return Interfaces.Unsigned_64;

   --  Returns true if the feature for the given feature tag is supported in the currently running instance,
   --  depending on the platform, build, etc. Can be used to check whether you're currently running a debug
   --  build, on a certain platform or arch, etc. Refer to the Feature Tags
   --  ($DOCS_URL/tutorials/export/feature_tags.html) documentation for more details.
   --  Note: Tag names are case-sensitive.
   --  Note: On the Web platform, one of the following additional tags is defined to indicate the host platform:
   --  web_android, web_ios, web_linuxbsd, web_macos, or web_windows.
   function Has_Feature (Self : Godot.OS.OS; Tag_Name : Godot.GString) return Boolean;

   --  Returns true if the application is running in the sandbox.
   --  Note: This method is only implemented on macOS and Linux.
   function Is_Sandboxed (Self : Godot.OS.OS) return Boolean;

   --  Requests permission from the OS for the given Name. Returns true if the permission has already been
   --  granted. See also MainLoop.on_request_permissions_result.
   --  The Name must be the full permission name. For example:
   --  - OS.request_permission("android.permission.READ_EXTERNAL_STORAGE")
   --  - OS.request_permission("android.permission.POST_NOTIFICATIONS")
   --  - OS.request_permission("macos.permission.RECORD_SCREEN")
   --  - OS.request_permission("appleembedded.permission.AUDIO_RECORD")
   --  Note: On Android, permission must be checked during export.
   --  Note: This method is implemented on Android, macOS, and visionOS platforms.
   function Request_Permission (Self : Godot.OS.OS; Name : Godot.GString) return Boolean;

   --  Requests dangerous permissions from the OS. Returns true if permissions have already been granted. See
   --  also MainLoop.on_request_permissions_result.
   --  Note: Permissions must be checked during export.
   --  Note: This method is only implemented on Android. Normal permissions are automatically granted at install
   --  time in Android applications.
   function Request_Permissions (Self : Godot.OS.OS) return Boolean;

   --  On Android devices: Returns the list of dangerous permissions that have been granted.
   --  On macOS: Returns the list of granted permissions and user selected folders accessible to the application
   --  (sandboxed applications only). Use the native file dialog to request folder access permission.
   --  On iOS, visionOS: Returns the list of granted permissions.
   function Get_Granted_Permissions (Self : Godot.OS.OS) return Godot.PackedStringArray;

   --  On macOS (sandboxed applications only), this function clears list of user selected folders accessible to
   --  the application.
   procedure Revoke_Granted_Permissions (Self : Godot.OS.OS);

   --  Add a custom logger to intercept the internal message stream.
   procedure Add_Logger (Self : Godot.OS.OS; Logger_Value : Godot.Logger.Logger'Class);

   --  Remove a custom logger added by Add_Logger.
   procedure Remove_Logger (Self : Godot.OS.OS; Logger_Value : Godot.Logger.Logger'Class);

   --  The methods above, called on the Singleton.
   function Get_Entropy (Size : Integer) return Godot.PackedByteArray;
   function Get_System_Ca_Certificates return Godot.GString;
   function Get_Connected_Midi_Inputs return Godot.PackedStringArray;
   procedure Open_Midi_Inputs;
   procedure Close_Midi_Inputs;
   procedure Alert (Text : Godot.GString; Title : Godot.GString := "Alert!");
   procedure Crash (Message : Godot.GString);
   procedure Set_Low_Processor_Usage_Mode (Enable : Boolean);
   function Is_In_Low_Processor_Usage_Mode return Boolean;
   procedure Set_Low_Processor_Usage_Mode_Sleep_Usec (Usec : Integer);
   function Get_Low_Processor_Usage_Mode_Sleep_Usec return Integer;
   procedure Set_Delta_Smoothing (Delta_Smoothing_Enabled : Boolean);
   function Is_Delta_Smoothing_Enabled return Boolean;
   function Get_Processor_Count return Integer;
   function Get_Processor_Name return Godot.GString;
   function Get_System_Fonts return Godot.PackedStringArray;
   function Get_System_Font_Path
     (Font_Name : Godot.GString;
      Weight    : Integer := 400;
      Stretch   : Integer := 100;
      Italic    : Boolean := False) return Godot.GString;
   function Get_System_Font_Path_For_Text
     (Font_Name : Godot.GString;
      Text      : Godot.GString;
      Locale    : Godot.GString := "";
      Script    : Godot.GString := "";
      Weight    : Integer := 400;
      Stretch   : Integer := 100;
      Italic    : Boolean := False) return Godot.PackedStringArray;
   function Get_Executable_Path return Godot.GString;
   function Read_String_From_Stdin (Buffer_Size : Long_Long_Integer := 1024) return Godot.GString;
   function Read_Buffer_From_Stdin (Buffer_Size : Long_Long_Integer := 1024) return Godot.PackedByteArray;
   function Get_Stdin_Type return Godot.OS.StdHandleType;
   function Get_Stdout_Type return Godot.OS.StdHandleType;
   function Get_Stderr_Type return Godot.OS.StdHandleType;
   function Execute
     (Path         : Godot.GString;
      Arguments    : Godot.PackedStringArray;
      Output       : Godot.GArray := Godot.Empty;
      Read_Stderr  : Boolean := False;
      Open_Console : Boolean := False) return Integer;
   function Execute_With_Pipe
     (Path      : Godot.GString;
      Arguments : Godot.PackedStringArray;
      Blocking  : Boolean := True) return Godot.Dictionary;
   function Create_Process
     (Path         : Godot.GString;
      Arguments    : Godot.PackedStringArray;
      Open_Console : Boolean := False) return Integer;
   function Create_Instance (Arguments : Godot.PackedStringArray) return Integer;
   function Open_With_Program
     (Program_Path : Godot.GString;
      Paths        : Godot.PackedStringArray) return Godot.Global_Scope.Error;
   procedure Open_With_Program (Program_Path : Godot.GString; Paths : Godot.PackedStringArray);
   function Kill (Pid : Integer) return Godot.Global_Scope.Error;
   procedure Kill (Pid : Integer);
   function Shell_Open (Uri : Godot.GString) return Godot.Global_Scope.Error;
   procedure Shell_Open (Uri : Godot.GString);
   function Shell_Show_In_File_Manager
     (File_Or_Dir_Path : Godot.GString;
      Open_Folder      : Boolean := True) return Godot.Global_Scope.Error;
   procedure Shell_Show_In_File_Manager (File_Or_Dir_Path : Godot.GString; Open_Folder : Boolean := True);
   function Is_Process_Running (Pid : Integer) return Boolean;
   function Get_Process_Exit_Code (Pid : Integer) return Integer;
   function Get_Process_Id return Integer;
   function Has_Environment (Variable : Godot.GString) return Boolean;
   function Get_Environment (Variable : Godot.GString) return Godot.GString;
   procedure Set_Environment (Variable : Godot.GString; Value : Godot.GString);
   procedure Unset_Environment (Variable : Godot.GString);
   function Get_Name return Godot.GString;
   function Get_Distribution_Name return Godot.GString;
   function Get_Version return Godot.GString;
   function Get_Version_Alias return Godot.GString;
   function Get_Cmdline_Args return Godot.PackedStringArray;
   function Get_Cmdline_User_Args return Godot.PackedStringArray;
   function Get_Video_Adapter_Driver_Info return Godot.PackedStringArray;
   procedure Set_Restart_On_Exit (Restart : Boolean; Arguments : Godot.PackedStringArray := Godot.Empty);
   function Is_Restart_On_Exit_Set return Boolean;
   function Get_Restart_On_Exit_Arguments return Godot.PackedStringArray;
   procedure Delay_Usec (Usec : Integer);
   procedure Delay_Msec (Msec : Integer);
   function Get_Locale return Godot.GString;
   function Get_Preferred_Locales return Godot.PackedStringArray;
   function Get_Locale_Language return Godot.GString;
   function Get_Model_Name return Godot.GString;
   function Is_Userfs_Persistent return Boolean;
   function Is_Stdout_Verbose return Boolean;
   function Is_Debug_Build return Boolean;
   function Get_Static_Memory_Usage return Interfaces.Unsigned_64;
   function Get_Static_Memory_Peak_Usage return Interfaces.Unsigned_64;
   function Get_Memory_Info return Godot.Dictionary;
   function Move_To_Trash (Path : Godot.GString) return Godot.Global_Scope.Error;
   procedure Move_To_Trash (Path : Godot.GString);
   function Get_User_Data_Dir return Godot.GString;
   function Get_System_Dir (Dir : Godot.OS.SystemDir; Shared_Storage : Boolean := True) return Godot.GString;
   function Get_Config_Dir return Godot.GString;
   function Get_Data_Dir return Godot.GString;
   function Get_Cache_Dir return Godot.GString;
   function Get_Temp_Dir return Godot.GString;
   function Get_Unique_Id return Godot.GString;
   function Get_Keycode_String (Code : Godot.Global_Scope.Key) return Godot.GString;
   function Is_Keycode_Unicode (Code : Wide_Wide_Character) return Boolean;
   function Find_Keycode_From_String (String : Godot.GString) return Godot.Global_Scope.Key;
   procedure Set_Use_File_Access_Save_And_Swap (Enabled : Boolean);
   function Set_Thread_Name (Name : Godot.GString) return Godot.Global_Scope.Error;
   procedure Set_Thread_Name (Name : Godot.GString);
   function Get_Thread_Caller_Id return Interfaces.Unsigned_64;
   function Get_Main_Thread_Id return Interfaces.Unsigned_64;
   function Has_Feature (Tag_Name : Godot.GString) return Boolean;
   function Is_Sandboxed return Boolean;
   function Request_Permission (Name : Godot.GString) return Boolean;
   function Request_Permissions return Boolean;
   function Get_Granted_Permissions return Godot.PackedStringArray;
   procedure Revoke_Granted_Permissions;
   procedure Add_Logger (Logger_Value : Godot.Logger.Logger'Class);
   procedure Remove_Logger (Logger_Value : Godot.Logger.Logger'Class);

   --  Make Extended, an Ada type derived from OS, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OS.OS with private;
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
        (Extended, Name, "OS", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.OS;
