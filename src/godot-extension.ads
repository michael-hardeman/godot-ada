--  The entry point Godot calls when it loads your library, and the hooks you register for each initialization level.
--
--  In your .gdextension file:
--
--     [configuration]
--     entry_symbol = "godot_ada_init"
--     compatibility_minimum = "4.8"
--
--  In the spec of a package listed in your library project's Library_Interface:
--
--     with Godot.Extension;
--     package My_Game is
--        procedure Initialize (Level : Godot.Extension.Initialization_Level);
--        package Extension is new Godot.Extension.Library (Initialize'Access);
--     end My_Game;
--
--  Initialize is called once per level as the engine starts; register your classes at the Scene level.
private with Godot.Thin;

package Godot.Extension is

   --  The engine starts up in these levels, in order, and shuts down in reverse order.
   type Initialization_Level is (Core, Servers, Scene, Editor);

   type Level_Procedure is access procedure (Level : Initialization_Level);

   --  Instantiate exactly once per library, at library level: it exports the godot_ada_init entry symbol.
   --  Initialize and Deinitialize are called once for every level. Minimum_Level is the lowest level your library
   --  needs: Core or Servers mean the editor must restart, rather than reload, to pick up a rebuilt library.
   generic
      Initialize    : not null Level_Procedure;
      Deinitialize  : Level_Procedure := null;
      Minimum_Level : Initialization_Level := Scene;
   package Library is
   private
      --  One entry symbol per library is the point; linking two instances fails, as it should.
      pragma Warnings (Off, "all instances of ""Entry_Point"" will have the same external name");
      function Entry_Point
        (Get_Proc_Address : Thin.GDExtensionInterfaceGetProcAddress;
         Library          : Thin.GDExtensionClassLibraryPtr;
         Initialization   : access Thin.GDExtensionInitialization) return Thin.GDExtensionBool
        with Export, Convention => C, External_Name => "godot_ada_init";
      pragma Warnings (On, "all instances of ""Entry_Point"" will have the same external name");
   end Library;

private

   function Start
     (Get_Proc_Address : Thin.GDExtensionInterfaceGetProcAddress;
      Library          : Thin.GDExtensionClassLibraryPtr;
      Initialization   : access Thin.GDExtensionInitialization;
      Initialize       : not null Level_Procedure;
      Deinitialize     : Level_Procedure;
      Minimum_Level    : Initialization_Level) return Thin.GDExtensionBool;

end Godot.Extension;
