--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.PopupMenu;
limited with Godot.Shortcut;
limited with Godot.Texture2D;

package Godot.EditorContextMenuPlugin is

   type EditorContextMenuPlugin is new Godot.RefCounted.RefCounted with null record;

   type ContextMenuSlot is
     (CONTEXT_SLOT_SCENE_TREE,
      CONTEXT_SLOT_FILESYSTEM,
      CONTEXT_SLOT_SCRIPT_EDITOR,
      CONTEXT_SLOT_FILESYSTEM_CREATE,
      CONTEXT_SLOT_SCRIPT_EDITOR_CODE,
      CONTEXT_SLOT_SCENE_TABS,
      CONTEXT_SLOT_2D_EDITOR,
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

   procedure Add_Menu_Shortcut
     (Self           : Godot.EditorContextMenuPlugin.EditorContextMenuPlugin;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Callback       : Godot.Callable);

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
      Get_Menu_Options :
        access procedure
          (Self : in out Extended;
           Data : Godot.Dictionary) := null;
      Popup_Menu :
        access procedure
          (Self  : in out Extended;
           Paths : Godot.PackedStringArray) := null;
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

end Godot.EditorContextMenuPlugin;
