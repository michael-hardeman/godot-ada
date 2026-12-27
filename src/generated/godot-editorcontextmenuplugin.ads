--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.PopupMenu;
limited with Godot.Shortcut;
limited with Godot.Texture2D;

package Godot.EditorContextMenuPlugin is

   --  Plugin for adding custom context menus in the editor.
   --
   --  EditorContextMenuPlugin allows for the addition of custom options in the editor's context menu. Register
   --  them with EditorPlugin.Add_Context_Menu_Plugin.
   --  See ContextMenuSlot for the list of available areas where context menu plugins are supported.
   type EditorContextMenuPlugin is new Godot.RefCounted.RefCounted with null record;

   type ContextMenuSlot is
      --  Context menu of Scene dock. The data Dictionary contains:
      --  &"selected_nodes": Array[Node] - The list of currently selected nodes (same as
      --  EditorSelection.Get_Top_Selected_Nodes).
     (CONTEXT_SLOT_SCENE_TREE,
      --  Context menu of FileSystem dock. The data Dictionary contains:
      --  &"selected_files": PackedStringArray - The list of selected files.
      CONTEXT_SLOT_FILESYSTEM,
      --  Context menu of Script editor's script tabs and Shader editor's shader tabs. The data Dictionary
      --  contains:
      --  &"selected_resource": Resource - The currently selected resource. Can be a Script, a Shader, a text
      --  file, or null in case of help pages.
      --  &"path": String - The path of the selected file. If a help page is selected, the path will be the
      --  name of the opened class, prefixed with help:.
      CONTEXT_SLOT_SCRIPT_EDITOR,
      --  The "Create..." submenu of FileSystem dock's context menu, or the "New" section of the main context
      --  menu when empty space is clicked. The data Dictionary contains:
      --  &"base_directory": String - Path to the base directory where a file should be created.
      --  &"needs_prefix": bool - Whether the option needs a "New" prefix (for consistency with native
      --  options).
      --
      --    func _get_menu_options(data):
      --        if data["needs_prefix"]:
      --            add_context_menu_item("New Image File...", create_image)
      --        else:
      --            add_context_menu_item("Image File...", create_image)
      CONTEXT_SLOT_FILESYSTEM_CREATE,
      --  Context menu of Script editor's code editor. The data Dictionary contains:
      --  &"code_edit": CodeEdit - The code editor instance.
      --  &"file_path": String - Path to the currently edited file.
      CONTEXT_SLOT_SCRIPT_EDITOR_CODE,
      --  Context menu of scene tabs. The data Dictionary contains:
      --  &"selected_scene": String - Scene path of the selected/clicked scene tab. Empty if empty space was
      --  clicked.
      CONTEXT_SLOT_SCENE_TABS,
      --  Context menu of the 2D editor's viewport. The data Dictionary contains:
      --  &"hovered_nodes": Array[CanvasItem] - The CanvasItem nodes under the cursor.
      --  &"mouse_position": Vector2 - The local mouse position in the 2D scene.
      CONTEXT_SLOT_2D_EDITOR,
      --  Context menu of an editor property in the inspector. The data Dictionary contains:
      --  &"property": EditorProperty - The clicked EditorProperty object.
      --  &"object": Object - The object edited by the inspector.
      --  &"property_name": StringName - The name of the object's property that was clicked.
      CONTEXT_SLOT_INSPECTOR_PROPERTY);
   for ContextMenuSlot use
     (CONTEXT_SLOT_SCENE_TREE => 0,
      CONTEXT_SLOT_FILESYSTEM => 1,
      CONTEXT_SLOT_SCRIPT_EDITOR => 2,
      CONTEXT_SLOT_FILESYSTEM_CREATE => 3,
      CONTEXT_SLOT_SCRIPT_EDITOR_CODE => 4,
      CONTEXT_SLOT_SCENE_TABS => 5,
      CONTEXT_SLOT_2D_EDITOR => 6,
      CONTEXT_SLOT_INSPECTOR_PROPERTY => 7);
   for ContextMenuSlot'Size use 64;

   --  A new EditorContextMenuPlugin, like EditorContextMenuPlugin.new () in GDScript.
   function Create return EditorContextMenuPlugin'Class;

   --  Registers a shortcut associated with the plugin's context menu. This method should be called once (e.g. in
   --  the plugin's Object.Init). Callback will be called when user presses the specified Shortcut while the
   --  menu's context is in effect (e.g. FileSystem dock is focused). Callback should take single data
   --  Dictionary, same as in Add_Context_Menu_Item.
   --
   --    func _init():
   --        add_menu_shortcut(SHORTCUT, handle)
   procedure Add_Menu_Shortcut
     (Self           : Godot.EditorContextMenuPlugin.EditorContextMenuPlugin;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Callback       : Godot.Callable);

   --  Add custom option to the context menu of the plugin's specified slot. Callback should be a method that
   --  takes a single argument of type Dictionary. It will be called when the option is activated and the data
   --  received in the callback is the same as in Get_Menu_Options.
   --
   --    func _get_menu_options(data):
   --        add_context_menu_item("File Custom options", handle, ICON)
   --
   --  If you want to assign shortcut to the menu item, use Add_Context_Menu_Item_From_Shortcut instead.
   procedure Add_Context_Menu_Item
     (Self     : Godot.EditorContextMenuPlugin.EditorContextMenuPlugin;
      Name     : Godot.GString;
      Callback : Godot.Callable;
      Icon     : Godot.Texture2D.Texture2D'Class);

   --  Add_Context_Menu_Item with Icon at its default.
   procedure Add_Context_Menu_Item
     (Self     : Godot.EditorContextMenuPlugin.EditorContextMenuPlugin;
      Name     : Godot.GString;
      Callback : Godot.Callable);

   --  Add custom option to the context menu of the plugin's specified slot. The option will have the Shortcut
   --  assigned and reuse its callback. The shortcut has to be registered beforehand with Add_Menu_Shortcut.
   --
   --    func _init():
   --        add_menu_shortcut(SHORTCUT, handle)
   --
   --    func _get_menu_options(paths):
   --        add_context_menu_item_from_shortcut("File Custom options", SHORTCUT, ICON)
   procedure Add_Context_Menu_Item_From_Shortcut
     (Self           : Godot.EditorContextMenuPlugin.EditorContextMenuPlugin;
      Name           : Godot.GString;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Icon           : Godot.Texture2D.Texture2D'Class);

   --  Add_Context_Menu_Item_From_Shortcut with Icon at its default.
   procedure Add_Context_Menu_Item_From_Shortcut
     (Self           : Godot.EditorContextMenuPlugin.EditorContextMenuPlugin;
      Name           : Godot.GString;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class);

   --  Add a submenu to the context menu of the plugin's specified slot. The submenu is not automatically
   --  handled, you need to connect to its signals yourself. Also the submenu is freed on every popup, so provide
   --  a new PopupMenu every time.
   --
   --    func _get_menu_options(data):
   --        var popup_menu = PopupMenu.new()
   --        popup_menu.add_item("Blue")
   --        popup_menu.add_item("White")
   --        popup_menu.id_pressed.connect(_on_color_submenu_option)
   --
   --        add_context_submenu_item("Set Node Color", popup_menu)
   procedure Add_Context_Submenu_Item
     (Self : Godot.EditorContextMenuPlugin.EditorContextMenuPlugin;
      Name : Godot.GString;
      Menu : Godot.PopupMenu.PopupMenu'Class;
      Icon : Godot.Texture2D.Texture2D'Class);

   --  Add_Context_Submenu_Item with Icon at its default.
   procedure Add_Context_Submenu_Item
     (Self : Godot.EditorContextMenuPlugin.EditorContextMenuPlugin;
      Name : Godot.GString;
      Menu : Godot.PopupMenu.PopupMenu'Class);

   --  Make Extended, an Ada type derived from EditorContextMenuPlugin, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorContextMenuPlugin.EditorContextMenuPlugin with private;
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
      --  Called when creating a context menu, custom options can be added by using the Add_Context_Menu_Item
      --  or Add_Context_Menu_Item_From_Shortcut functions. Data contains the context data, which differs
      --  depending on the context menu slot. See the descriptions of ContextMenuSlot for more information.
      Get_Menu_Options :
        access procedure
          (Self : in out Extended;
           Data : Godot.Dictionary) := null;
      --  Note: Implementing this method makes the shortcut callbacks receive legacy data (for compatibility
      --  reasons).
      Popup_Menu :
        access procedure
          (Self  : in out Extended;
           Paths : Godot.PackedStringArray) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "EditorContextMenuPlugin", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.EditorContextMenuPlugin;
