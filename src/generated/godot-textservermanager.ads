--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
limited with Godot.TextServer;

package Godot.TextServerManager is

   type TextServerManager is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return TextServerManager;

   --  A new TextServerManager, like TextServerManager.new () in GDScript.
   function Create return TextServerManager'Class;

   procedure Add_Interface
     (Self            : Godot.TextServerManager.TextServerManager;
      Interface_Value : Godot.TextServer.TextServer'Class);

   function Get_Interface_Count (Self : Godot.TextServerManager.TextServerManager) return Integer;

   procedure Remove_Interface
     (Self            : Godot.TextServerManager.TextServerManager;
      Interface_Value : Godot.TextServer.TextServer'Class);

   function Get_Interface
     (Self : Godot.TextServerManager.TextServerManager;
      Idx  : Integer) return Godot.TextServer.TextServer'Class;

   function Get_Interfaces (Self : Godot.TextServerManager.TextServerManager) return Godot.GArray;

   function Find_Interface
     (Self : Godot.TextServerManager.TextServerManager;
      Name : Godot.GString) return Godot.TextServer.TextServer'Class;

   procedure Set_Primary_Interface
     (Self  : Godot.TextServerManager.TextServerManager;
      Index : Godot.TextServer.TextServer'Class);

   function Get_Primary_Interface
     (Self : Godot.TextServerManager.TextServerManager) return Godot.TextServer.TextServer'Class;

   --  Make Extended, an Ada type derived from TextServerManager, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TextServerManager.TextServerManager with private;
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

end Godot.TextServerManager;
