with System;
with Godot.Registry;
with Godot.Runtime;

package body Godot.Extension is

   use type Thin.GDExtensionInitializationLevel;

   On_Level_Up   : Level_Procedure;
   On_Level_Down : Level_Procedure;

   procedure Dispatch (Callback : Level_Procedure; Level : Thin.GDExtensionInitializationLevel) is
   begin
      if Callback /= null
        and then Level <= Initialization_Level'Pos (Initialization_Level'Last)
      then
         Callback (Initialization_Level'Val (Level));
      end if;
   exception
      when Error : others =>
         Runtime.Report (Error);
   end Dispatch;

   procedure Initialize_Level (Userdata : System.Address; Level : Thin.GDExtensionInitializationLevel)
     with Convention => C;

   procedure Initialize_Level (Userdata : System.Address; Level : Thin.GDExtensionInitializationLevel) is
      pragma Unreferenced (Userdata);
   begin
      Dispatch (On_Level_Up, Level);
   end Initialize_Level;

   procedure Deinitialize_Level (Userdata : System.Address; Level : Thin.GDExtensionInitializationLevel)
     with Convention => C;

   procedure Deinitialize_Level (Userdata : System.Address; Level : Thin.GDExtensionInitializationLevel) is
      pragma Unreferenced (Userdata);
   begin
      Dispatch (On_Level_Down, Level);
      if Level = Initialization_Level'Pos (Editor) then
         Registry.Remove_Editor_Plugins;
      end if;
      --  Classes are registered at the Scene level; take them away as it shuts down.
      if Level = Initialization_Level'Pos (Scene) then
         Registry.Unregister_All;
      end if;
   exception
      when Error : others =>
         Runtime.Report (Error);
   end Deinitialize_Level;

   package body Library is

      function Entry_Point
        (Get_Proc_Address : Thin.GDExtensionInterfaceGetProcAddress;
         Library          : Thin.GDExtensionClassLibraryPtr;
         Initialization   : access Thin.GDExtensionInitialization) return Thin.GDExtensionBool is
      begin
         return Start (Get_Proc_Address, Library, Initialization, Initialize, Deinitialize, Minimum_Level);
      end Entry_Point;

   end Library;

   function Start
     (Get_Proc_Address : Thin.GDExtensionInterfaceGetProcAddress;
      Library          : Thin.GDExtensionClassLibraryPtr;
      Initialization   : access Thin.GDExtensionInitialization;
      Initialize       : not null Level_Procedure;
      Deinitialize     : Level_Procedure;
      Minimum_Level    : Initialization_Level) return Thin.GDExtensionBool is
   begin
      declare
         Missing : constant String := Thin.Load (Get_Proc_Address);
      begin
         if Missing /= "" then
            Runtime.Report_Error ("godot_ada: this Godot lacks interface functions the library needs: " & Missing);
            return 0;
         end if;
      end;
      Runtime.Library := Library;
      Runtime.Loaded := True;
      On_Level_Up := Initialize;
      On_Level_Down := Deinitialize;
      Initialization.all :=
        (minimum_initialization_level => Initialization_Level'Pos (Minimum_Level),
         userdata                     => System.Null_Address,
         initialize                   => Initialize_Level'Access,
         deinitialize                 => Deinitialize_Level'Access);
      return 1;
   exception
      when Error : others =>
         Runtime.Report (Error);
         return 0;
   end Start;

end Godot.Extension;
