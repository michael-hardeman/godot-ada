--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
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

   procedure Add_Context_Menu_Item_From_Shortcut
     (Self           : Godot.EditorContextMenuPlugin.EditorContextMenuPlugin;
      Name           : Godot.GString;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Icon           : Godot.Texture2D.Texture2D'Class);

   procedure Add_Context_Submenu_Item
     (Self : Godot.EditorContextMenuPlugin.EditorContextMenuPlugin;
      Name : Godot.GString;
      Menu : Godot.PopupMenu.PopupMenu'Class;
      Icon : Godot.Texture2D.Texture2D'Class);

   --  Make Extended, an Ada type derived from EditorContextMenuPlugin, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorContextMenuPlugin.EditorContextMenuPlugin with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorContextMenuPlugin;
