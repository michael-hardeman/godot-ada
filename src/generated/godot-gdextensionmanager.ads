--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
with System;
limited with Godot.GDExtension;

package Godot.GDExtensionManager is

   type GDExtensionManager is new Godot.Object.Object with null record;

   type LoadStatus is
     (LOAD_STATUS_OK,
      LOAD_STATUS_FAILED,
      LOAD_STATUS_ALREADY_LOADED,
      LOAD_STATUS_NOT_LOADED,
      LOAD_STATUS_NEEDS_RESTART);
   for LoadStatus use
     (LOAD_STATUS_OK => 0,
      LOAD_STATUS_FAILED => 1,
      LOAD_STATUS_ALREADY_LOADED => 2,
      LOAD_STATUS_NOT_LOADED => 3,
      LOAD_STATUS_NEEDS_RESTART => 4);
   for LoadStatus'Size use 64;

   --  The engine's one instance of this class.
   function Singleton return GDExtensionManager;

   function Load_Extension
     (Self : Godot.GDExtensionManager.GDExtensionManager;
      Path : Godot.GString) return Godot.GDExtensionManager.LoadStatus;

   function Load_Extension_From_Function
     (Self      : Godot.GDExtensionManager.GDExtensionManager;
      Path      : Godot.GString;
      Init_Func : System.Address) return Godot.GDExtensionManager.LoadStatus;

   function Reload_Extension
     (Self : Godot.GDExtensionManager.GDExtensionManager;
      Path : Godot.GString) return Godot.GDExtensionManager.LoadStatus;

   function Unload_Extension
     (Self : Godot.GDExtensionManager.GDExtensionManager;
      Path : Godot.GString) return Godot.GDExtensionManager.LoadStatus;

   function Is_Extension_Loaded
     (Self : Godot.GDExtensionManager.GDExtensionManager;
      Path : Godot.GString) return Boolean;

   function Get_Loaded_Extensions (Self : Godot.GDExtensionManager.GDExtensionManager) return Godot.PackedStringArray;

   function Get_Extension
     (Self : Godot.GDExtensionManager.GDExtensionManager;
      Path : Godot.GString) return Godot.GDExtension.GDExtension'Class;

   --  Make Extended, an Ada type derived from GDExtensionManager, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GDExtensionManager.GDExtensionManager with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.GDExtensionManager;
