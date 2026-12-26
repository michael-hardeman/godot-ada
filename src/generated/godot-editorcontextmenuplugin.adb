--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PopupMenu;
with Godot.Runtime;
with Godot.Shortcut;
with Godot.Texture2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.EditorContextMenuPlugin;

package body Godot.EditorContextMenuPlugin is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorContextMenuPlugin.EditorContextMenuPlugin do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return EditorContextMenuPlugin'Class is
   begin
      return EditorContextMenuPlugin'Class (Runtime.Construct_Object ("EditorContextMenuPlugin",
        EditorContextMenuPlugin'Tag, Counted => True));
   end Create;

   Add_Menu_Shortcut_Bind : Runtime.Method_Cache;

   procedure Add_Menu_Shortcut
     (Self           : Godot.EditorContextMenuPlugin.EditorContextMenuPlugin;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Callback       : Godot.Callable) is
      Shortcut_Value_Argument : aliased constant System.Address := Godot.Handle (Shortcut_Value);
   begin
      Runtime.Call (Add_Menu_Shortcut_Bind, "EditorContextMenuPlugin", "add_menu_shortcut", 851596305,
         Godot.Handle (Self), [Shortcut_Value_Argument'Address, Callback.Value.Native'Address], System.Null_Address);
   end Add_Menu_Shortcut;

   Add_Context_Menu_Item_Bind : Runtime.Method_Cache;

   procedure Add_Context_Menu_Item
     (Self     : Godot.EditorContextMenuPlugin.EditorContextMenuPlugin;
      Name     : Godot.GString;
      Callback : Godot.Callable;
      Icon     : Godot.Texture2D.Texture2D'Class) is
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
   begin
      Runtime.Call (Add_Context_Menu_Item_Bind, "EditorContextMenuPlugin", "add_context_menu_item", 2748336951,
         Godot.Handle (Self), [Name.Value.Native'Address, Callback.Value.Native'Address, Icon_Argument'Address],
         System.Null_Address);
   end Add_Context_Menu_Item;

   Add_Context_Menu_Item_From_Shortcut_Bind : Runtime.Method_Cache;

   procedure Add_Context_Menu_Item_From_Shortcut
     (Self           : Godot.EditorContextMenuPlugin.EditorContextMenuPlugin;
      Name           : Godot.GString;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Icon           : Godot.Texture2D.Texture2D'Class) is
      Shortcut_Value_Argument : aliased constant System.Address := Godot.Handle (Shortcut_Value);
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
   begin
      Runtime.Call (Add_Context_Menu_Item_From_Shortcut_Bind, "EditorContextMenuPlugin",
         "add_context_menu_item_from_shortcut", 3799546916, Godot.Handle (Self), [Name.Value.Native'Address,
         Shortcut_Value_Argument'Address, Icon_Argument'Address], System.Null_Address);
   end Add_Context_Menu_Item_From_Shortcut;

   Add_Context_Submenu_Item_Bind : Runtime.Method_Cache;

   procedure Add_Context_Submenu_Item
     (Self : Godot.EditorContextMenuPlugin.EditorContextMenuPlugin;
      Name : Godot.GString;
      Menu : Godot.PopupMenu.PopupMenu'Class;
      Icon : Godot.Texture2D.Texture2D'Class) is
      Menu_Argument : aliased constant System.Address := Godot.Handle (Menu);
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
   begin
      Runtime.Call (Add_Context_Submenu_Item_Bind, "EditorContextMenuPlugin", "add_context_submenu_item", 1994674995,
         Godot.Handle (Self), [Name.Value.Native'Address, Menu_Argument'Address, Icon_Argument'Address],
         System.Null_Address);
   end Add_Context_Submenu_Item;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Menu_Options_Callback :
        access procedure
          (Self : in out Extended;
           Data : Godot.Dictionary) := Get_Menu_Options;
      procedure Get_Menu_Options_Thunk
        is new Godot.Virtuals.EditorContextMenuPlugin.Get_Menu_Options
          (Extended, Get_Menu_Options_Callback);
      Popup_Menu_Callback :
        access procedure
          (Self  : in out Extended;
           Paths : Godot.PackedStringArray) := Popup_Menu;
      procedure Popup_Menu_Thunk
        is new Godot.Virtuals.EditorContextMenuPlugin.Popup_Menu
          (Extended, Popup_Menu_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "EditorContextMenuPlugin", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Menu_Options /= null then
            Registry.Add_Virtual (Class, "_get_menu_options", Get_Menu_Options_Thunk'Unrestricted_Access);
         end if;
         if Popup_Menu /= null then
            Registry.Add_Virtual (Class, "_popup_menu", Popup_Menu_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorContextMenuPlugin", Godot.EditorContextMenuPlugin.EditorContextMenuPlugin'Tag,
        Make'Access);
   end Register;

begin
   Register;
end Godot.EditorContextMenuPlugin;
