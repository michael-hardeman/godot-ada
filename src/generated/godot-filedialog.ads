--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.ConfirmationDialog;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.LineEdit;
limited with Godot.VBoxContainer;

package Godot.FileDialog is

   --  A dialog for selecting files or directories in the filesystem.
   --
   --  FileDialog is a preset dialog used to choose files and directories in the filesystem. It supports filter
   --  masks. FileDialog automatically sets its window title according to the file_mode, if Window.title is
   --  empty.
   --  Note: FileDialog is invisible by default. To make it visible, call one of the popup_* methods from Window
   --  on the node, such as Window.Popup_Centered_Clamped.
   type FileDialog is new Godot.ConfirmationDialog.ConfirmationDialog with null record;

   type FileMode is
      --  The dialog allows selecting one, and only one file.
     (FILE_MODE_OPEN_FILE,
      --  The dialog allows selecting multiple files.
      FILE_MODE_OPEN_FILES,
      --  The dialog only allows selecting a directory, disallowing the selection of any file.
      FILE_MODE_OPEN_DIR,
      --  The dialog allows selecting one file or directory.
      FILE_MODE_OPEN_ANY,
      --  The dialog will warn when a file exists.
      FILE_MODE_SAVE_FILE);
   for FileMode use
     (FILE_MODE_OPEN_FILE => 0,
      FILE_MODE_OPEN_FILES => 1,
      FILE_MODE_OPEN_DIR => 2,
      FILE_MODE_OPEN_ANY => 3,
      FILE_MODE_SAVE_FILE => 4);
   for FileMode'Size use 64;

   type Access_Kind is
      --  The dialog only allows accessing files under the Resource path (res://).
     (ACCESS_RESOURCES,
      --  The dialog only allows accessing files under user data path (user://).
      ACCESS_USERDATA,
      --  The dialog allows accessing files on the whole file system.
      ACCESS_FILESYSTEM);
   for Access_Kind use
     (ACCESS_RESOURCES => 0,
      ACCESS_USERDATA => 1,
      ACCESS_FILESYSTEM => 2);
   for Access_Kind'Size use 64;

   type DisplayMode is
      --  The dialog displays files as a grid of thumbnails. Use thumbnail_size to adjust their size.
     (DISPLAY_THUMBNAILS,
      --  The dialog displays files as a list of filenames.
      DISPLAY_LIST);
   for DisplayMode use
     (DISPLAY_THUMBNAILS => 0,
      DISPLAY_LIST => 1);
   for DisplayMode'Size use 64;

   type Customization is
      --  If enabled, shows the toggle hidden files button.
      --  Equivalent to hidden_files_toggle_enabled.
     (CUSTOMIZATION_HIDDEN_FILES,
      --  If enabled, shows the button for creating new directories (when using FILE_MODE_OPEN_DIR,
      --  FILE_MODE_OPEN_ANY, or FILE_MODE_SAVE_FILE).
      --  Equivalent to folder_creation_enabled.
      CUSTOMIZATION_CREATE_FOLDER,
      --  If enabled, shows the toggle file filter button.
      --  Equivalent to file_filter_toggle_enabled.
      CUSTOMIZATION_FILE_FILTER,
      --  If enabled, shows the file sorting options button.
      --  Equivalent to file_sort_options_enabled.
      CUSTOMIZATION_FILE_SORT,
      --  If enabled, shows the toggle favorite button and favorite list on the left side of the dialog.
      --  Equivalent to favorites_enabled.
      CUSTOMIZATION_FAVORITES,
      --  If enabled, shows the recent directories list on the left side of the dialog.
      --  Equivalent to recent_list_enabled.
      CUSTOMIZATION_RECENT,
      --  If enabled, shows the layout switch buttons (list/thumbnails).
      --  Equivalent to layout_toggle_enabled.
      CUSTOMIZATION_LAYOUT,
      --  If enabled, the FileDialog will warn the user before overwriting files in save mode.
      --  Equivalent to overwrite_warning_enabled.
      CUSTOMIZATION_OVERWRITE_WARNING,
      --  If enabled, the context menu will show the "Delete" option, which allows moving files and folders to
      --  trash.
      --  Equivalent to deleting_enabled.
      CUSTOMIZATION_DELETE,
      --  If enabled, shows the go back/forward buttons on the toolbar.
      --  Equivalent to navigation_buttons_enabled.
      CUSTOMIZATION_NAVIGATION_BUTTONS,
      --  If enabled, shows the drive select dropdown next to the current path.
      --  Equivalent to drive_selector_enabled.
      CUSTOMIZATION_DRIVE_SELECTOR,
      --  If enabled, shows the file extension filter dropdown next to the file name.
      --  Equivalent to filters_enabled.
      CUSTOMIZATION_FILTERS);
   for Customization use
     (CUSTOMIZATION_HIDDEN_FILES => 0,
      CUSTOMIZATION_CREATE_FOLDER => 1,
      CUSTOMIZATION_FILE_FILTER => 2,
      CUSTOMIZATION_FILE_SORT => 3,
      CUSTOMIZATION_FAVORITES => 4,
      CUSTOMIZATION_RECENT => 5,
      CUSTOMIZATION_LAYOUT => 6,
      CUSTOMIZATION_OVERWRITE_WARNING => 7,
      CUSTOMIZATION_DELETE => 8,
      CUSTOMIZATION_NAVIGATION_BUTTONS => 9,
      CUSTOMIZATION_DRIVE_SELECTOR => 10,
      CUSTOMIZATION_FILTERS => 11);
   for Customization'Size use 64;

   --  A new FileDialog, like FileDialog.new () in GDScript.
   function Create return FileDialog'Class;

   --  Clear all the added filters in the dialog.
   procedure Clear_Filters (Self : Godot.FileDialog.FileDialog);

   --  Adds a comma-separated file extension Filter and comma-separated MIME type Mime_Type option to the
   --  FileDialog with an optional Description, which restricts what files can be picked.
   --  A Filter should be of the form "filename.extension", where filename and extension can be * to match any
   --  string. Filters starting with . (i.e. empty filenames) are not allowed.
   --  For example, a Filter of "*.png, *.jpg", a Mime_Type of image/png, image/jpeg, and a Description of
   --  "Images" results in filter text "Images (*.png, *.jpg)".
   --  Note: Embedded file dialogs and Windows file dialogs support only file extensions, while Android, Linux,
   --  and macOS file dialogs also support MIME types.
   procedure Add_Filter
     (Self        : Godot.FileDialog.FileDialog;
      Filter      : Godot.GString;
      Description : Godot.GString := "";
      Mime_Type   : Godot.GString := "");

   --  The available file type filters. Each filter string in the array should be formatted like this:
   --  *.png,*.jpg,*.jpeg;Image Files;image/png,image/jpeg. The description text of the filter is optional and
   --  can be omitted. Both file extensions and MIME type should be always set.
   --  Note: Embedded file dialogs and Windows file dialogs support only file extensions, while Android, Linux,
   --  and macOS file dialogs also support MIME types.
   procedure Set_Filters (Self : Godot.FileDialog.FileDialog; Filters : Godot.PackedStringArray);

   --  The available file type filters. Each filter string in the array should be formatted like this:
   --  *.png,*.jpg,*.jpeg;Image Files;image/png,image/jpeg. The description text of the filter is optional and
   --  can be omitted. Both file extensions and MIME type should be always set.
   --  Note: Embedded file dialogs and Windows file dialogs support only file extensions, while Android, Linux,
   --  and macOS file dialogs also support MIME types.
   function Get_Filters (Self : Godot.FileDialog.FileDialog) return Godot.PackedStringArray;

   --  Clear the filter for file names.
   procedure Clear_Filename_Filter (Self : Godot.FileDialog.FileDialog);

   --  The filter for file names (case-insensitive). When set to a non-empty string, only files that contains the
   --  substring will be shown. filename_filter can be edited by the user with the filter button at the top of
   --  the file dialog.
   --  See also filters, which should be used to restrict the file types that can be selected instead of
   --  filename_filter which is meant to be set by the user.
   procedure Set_Filename_Filter (Self : Godot.FileDialog.FileDialog; Filter : Godot.GString);

   --  The filter for file names (case-insensitive). When set to a non-empty string, only files that contains the
   --  substring will be shown. filename_filter can be edited by the user with the filter button at the top of
   --  the file dialog.
   --  See also filters, which should be used to restrict the file types that can be selected instead of
   --  filename_filter which is meant to be set by the user.
   function Get_Filename_Filter (Self : Godot.FileDialog.FileDialog) return Godot.GString;

   --  Returns the name of the OptionButton or CheckBox with index Option.
   function Get_Option_Name (Self : Godot.FileDialog.FileDialog; Option : Integer) return Godot.GString;

   --  Returns an array of values of the OptionButton with index Option.
   function Get_Option_Values (Self : Godot.FileDialog.FileDialog; Option : Integer) return Godot.PackedStringArray;

   --  Returns the default value index of the OptionButton or CheckBox with index Option.
   function Get_Option_Default (Self : Godot.FileDialog.FileDialog; Option : Integer) return Integer;

   --  Sets the name of the OptionButton or CheckBox with index Option.
   procedure Set_Option_Name
     (Self   : Godot.FileDialog.FileDialog;
      Option : Integer;
      Name   : Godot.GString);

   --  Sets the option values of the OptionButton with index Option.
   procedure Set_Option_Values
     (Self   : Godot.FileDialog.FileDialog;
      Option : Integer;
      Values : Godot.PackedStringArray);

   --  Sets the default value index of the OptionButton or CheckBox with index Option.
   procedure Set_Option_Default
     (Self                : Godot.FileDialog.FileDialog;
      Option              : Integer;
      Default_Value_Index : Integer);

   --  The number of additional OptionButtons and CheckBoxes in the dialog.
   procedure Set_Option_Count (Self : Godot.FileDialog.FileDialog; Count : Integer);

   --  The number of additional OptionButtons and CheckBoxes in the dialog.
   function Get_Option_Count (Self : Godot.FileDialog.FileDialog) return Integer;

   --  Adds an additional OptionButton to the file dialog. If Values is empty, a CheckBox is added instead.
   --  Default_Value_Index should be an index of the value in the Values. If Values is empty it should be either
   --  1 (checked), or 0 (unchecked).
   procedure Add_Option
     (Self                : Godot.FileDialog.FileDialog;
      Name                : Godot.GString;
      Values              : Godot.PackedStringArray;
      Default_Value_Index : Integer);

   --  Returns a Dictionary with the selected values of the additional OptionButtons and/or CheckBoxes.
   --  Dictionary keys are names and values are selected value indices.
   function Get_Selected_Options (Self : Godot.FileDialog.FileDialog) return Godot.Dictionary;

   --  The current working directory of the file dialog.
   --  Note: For native file dialogs, this property is only treated as a hint and may not be respected by
   --  specific OS implementations.
   function Get_Current_Dir (Self : Godot.FileDialog.FileDialog) return Godot.GString;

   --  The currently selected file of the file dialog.
   function Get_Current_File (Self : Godot.FileDialog.FileDialog) return Godot.GString;

   --  The currently selected file path of the file dialog.
   function Get_Current_Path (Self : Godot.FileDialog.FileDialog) return Godot.GString;

   --  The current working directory of the file dialog.
   --  Note: For native file dialogs, this property is only treated as a hint and may not be respected by
   --  specific OS implementations.
   procedure Set_Current_Dir (Self : Godot.FileDialog.FileDialog; Dir : Godot.GString);

   --  The currently selected file of the file dialog.
   procedure Set_Current_File (Self : Godot.FileDialog.FileDialog; File : Godot.GString);

   --  The currently selected file path of the file dialog.
   procedure Set_Current_Path (Self : Godot.FileDialog.FileDialog; Path : Godot.GString);

   --  The dialog's open or save mode, which affects the selection behavior.
   procedure Set_File_Mode (Self : Godot.FileDialog.FileDialog; Mode : Godot.FileDialog.FileMode);

   --  The dialog's open or save mode, which affects the selection behavior.
   function Get_File_Mode (Self : Godot.FileDialog.FileDialog) return Godot.FileDialog.FileMode;

   --  Display mode of the dialog's file list.
   procedure Set_Display_Mode (Self : Godot.FileDialog.FileDialog; Mode : Godot.FileDialog.DisplayMode);

   --  Display mode of the dialog's file list.
   function Get_Display_Mode (Self : Godot.FileDialog.FileDialog) return Godot.FileDialog.DisplayMode;

   --  Returns the vertical box container of the dialog, custom controls can be added to it.
   --  Warning: This is a required internal node, removing and freeing it may cause a crash. If you wish to hide
   --  it or any of its children, use their CanvasItem.visible property.
   --  Note: Changes to this node are ignored by native file dialogs, use Add_Option to add custom elements to
   --  the dialog instead.
   function Get_Vbox (Self : Godot.FileDialog.FileDialog) return Godot.VBoxContainer.VBoxContainer'Class;

   --  Returns the LineEdit for the selected file.
   --  Warning: This is a required internal node, removing and freeing it may cause a crash. If you wish to hide
   --  it or any of its children, use their CanvasItem.visible property.
   function Get_Line_Edit (Self : Godot.FileDialog.FileDialog) return Godot.LineEdit.LineEdit'Class;

   --  The file system access scope.
   --  Warning: In Web builds, FileDialog cannot access the host file system. In sandboxed Linux and macOS
   --  environments, use_native_dialog is automatically used to allow limited access to host file system.
   procedure Set_Access (Self : Godot.FileDialog.FileDialog; Access_Value : Godot.FileDialog.Access_Kind);

   --  The file system access scope.
   --  Warning: In Web builds, FileDialog cannot access the host file system. In sandboxed Linux and macOS
   --  environments, use_native_dialog is automatically used to allow limited access to host file system.
   function Get_Access (Self : Godot.FileDialog.FileDialog) return Godot.FileDialog.Access_Kind;

   --  If non-empty, the given sub-folder will be "root" of this FileDialog, i.e. user won't be able to go to its
   --  parent directory.
   --  Note: This property is ignored by native file dialogs.
   procedure Set_Root_Subfolder (Self : Godot.FileDialog.FileDialog; Dir : Godot.GString);

   --  If non-empty, the given sub-folder will be "root" of this FileDialog, i.e. user won't be able to go to its
   --  parent directory.
   --  Note: This property is ignored by native file dialogs.
   function Get_Root_Subfolder (Self : Godot.FileDialog.FileDialog) return Godot.GString;

   --  If true, the dialog will show hidden files.
   --  Note: This property is ignored by native file dialogs on Android and Linux.
   procedure Set_Show_Hidden_Files (Self : Godot.FileDialog.FileDialog; Show : Boolean);

   --  If true, the dialog will show hidden files.
   --  Note: This property is ignored by native file dialogs on Android and Linux.
   function Is_Showing_Hidden_Files (Self : Godot.FileDialog.FileDialog) return Boolean;

   --  If true, and if supported by the current DisplayServer, OS native dialog will be used instead of custom
   --  one.
   --  Note: Native dialogs can emit the following signals: dir_selected, file_selected, files_selected, and
   --  AcceptDialog.canceled.
   --  Note: On Android, it is only supported when using ACCESS_FILESYSTEM. For access mode ACCESS_RESOURCES and
   --  ACCESS_USERDATA, the system will fall back to custom FileDialog.
   --  Note: On Linux and macOS, sandboxed apps always use native dialogs to access the host file system.
   --  Note: On macOS, sandboxed apps will save security-scoped bookmarks to retain access to the opened folders
   --  across multiple sessions. Use OS.Get_Granted_Permissions to get a list of saved bookmarks.
   --  Note: Native dialogs are isolated from the base process, file dialog properties can't be modified once the
   --  dialog is shown.
   --  Note: This property is ignored in EditorFileDialog.
   procedure Set_Use_Native_Dialog (Self : Godot.FileDialog.FileDialog; Native : Boolean);

   --  If true, and if supported by the current DisplayServer, OS native dialog will be used instead of custom
   --  one.
   --  Note: Native dialogs can emit the following signals: dir_selected, file_selected, files_selected, and
   --  AcceptDialog.canceled.
   --  Note: On Android, it is only supported when using ACCESS_FILESYSTEM. For access mode ACCESS_RESOURCES and
   --  ACCESS_USERDATA, the system will fall back to custom FileDialog.
   --  Note: On Linux and macOS, sandboxed apps always use native dialogs to access the host file system.
   --  Note: On macOS, sandboxed apps will save security-scoped bookmarks to retain access to the opened folders
   --  across multiple sessions. Use OS.Get_Granted_Permissions to get a list of saved bookmarks.
   --  Note: Native dialogs are isolated from the base process, file dialog properties can't be modified once the
   --  dialog is shown.
   --  Note: This property is ignored in EditorFileDialog.
   function Get_Use_Native_Dialog (Self : Godot.FileDialog.FileDialog) return Boolean;

   --  Sets the specified customization Flag, allowing to customize the features available in this FileDialog.
   procedure Set_Customization_Flag_Enabled
     (Self    : Godot.FileDialog.FileDialog;
      Flag    : Godot.FileDialog.Customization;
      Enabled : Boolean);

   --  Returns true if the provided Flag is enabled.
   function Is_Customization_Flag_Enabled
     (Self : Godot.FileDialog.FileDialog;
      Flag : Godot.FileDialog.Customization) return Boolean;

   --  Clear all currently selected items in the dialog.
   procedure Deselect_All (Self : Godot.FileDialog.FileDialog);

   --  Sets the list of favorite directories, which is shared by all FileDialog nodes. Useful to restore the list
   --  of favorites saved with Get_Favorite_List. This method can be called only from the main thread.
   --  Note: FileDialog will update its internal ItemList of favorites when its visibility changes. Be sure to
   --  call this method earlier if you want your changes to have effect.
   procedure Set_Favorite_List (Favorites : Godot.PackedStringArray);

   --  Returns the list of favorite directories, which is shared by all FileDialog nodes. Useful to store the
   --  list of favorites between project sessions. This method can be called only from the main thread.
   function Get_Favorite_List return Godot.PackedStringArray;

   --  Sets the list of recent directories, which is shared by all FileDialog nodes. Useful to restore the list
   --  of recents saved with Set_Recent_List. This method can be called only from the main thread.
   --  Note: FileDialog will update its internal ItemList of recent directories when its visibility changes. Be
   --  sure to call this method earlier if you want your changes to have effect.
   procedure Set_Recent_List (Recents : Godot.PackedStringArray);

   --  Returns the list of recent directories, which is shared by all FileDialog nodes. Useful to store the list
   --  of recents between project sessions. This method can be called only from the main thread.
   function Get_Recent_List return Godot.PackedStringArray;

   --  Sets the callback used by the FileDialog nodes to get a file icon, when DISPLAY_LIST mode is used. The
   --  callback should take a single String argument (file path), and return a Texture2D. If an invalid texture
   --  is returned, the file icon will be used instead.
   procedure Set_Get_Icon_Callback (Callback : Godot.Callable);

   --  Sets the callback used by the FileDialog nodes to get a file icon, when DISPLAY_THUMBNAILS mode is used.
   --  The callback should take a single String argument (file path), and return a Texture2D. If an invalid
   --  texture is returned, the file_thumbnail icon will be used instead.
   --  Thumbnails are usually more complex and may take a while to load. To avoid stalling the application, you
   --  can use ImageTexture to asynchronously create the thumbnail.
   --
   --    func _ready():
   --        FileDialog.set_get_thumbnail_callback(thumbnail_method)
   --
   --    func thumbnail_method(path):
   --        var image_texture = ImageTexture.new()
   --        make_thumbnail_async(path, image_texture)
   --        return image_texture
   --
   --    func make_thumbnail_async(path, image_texture):
   --        var thumbnail_texture = await generate_thumbnail(path) # Some method that generates a thumbnail.
   --        image_texture.set_image(thumbnail_texture.get_image())
   procedure Set_Get_Thumbnail_Callback (Callback : Godot.Callable);

   --  Shows the FileDialog using the default size and position for file dialogs, and selects the file name if
   --  there is a current file.
   procedure Popup_File_Dialog (Self : Godot.FileDialog.FileDialog);

   --  Invalidates and updates this dialog's content list.
   --  Note: This method does nothing on native file dialogs.
   procedure Invalidate (Self : Godot.FileDialog.FileDialog);

   --  Has no effect and always equals to true.
   procedure Set_Mode_Overrides_Title (Self : Godot.FileDialog.FileDialog; Override : Boolean);

   --  Has no effect and always equals to true.
   function Is_Mode_Overriding_Title (Self : Godot.FileDialog.FileDialog) return Boolean;

   --  Make Extended, an Ada type derived from FileDialog, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.FileDialog.FileDialog with private;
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
      --  Virtual method to be implemented by the user. Overrides the value returned by
      --  Get_Contents_Minimum_Size. (Godot's _get_contents_minimum_size; in full: Godot.Window.Extension)
      Get_Contents_Minimum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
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
        (Extended, Name, "FileDialog", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.FileDialog;
