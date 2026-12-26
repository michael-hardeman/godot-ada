--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRStructureBase;
with Interfaces;

package Godot.OpenXRSpatialContextPersistenceConfig is

   type OpenXRSpatialContextPersistenceConfig is new Godot.OpenXRStructureBase.OpenXRStructureBase with null record;

   --  A new OpenXRSpatialContextPersistenceConfig, like OpenXRSpatialContextPersistenceConfig.new () in GDScript.
   function Create return OpenXRSpatialContextPersistenceConfig'Class;

   procedure Add_Persistence_Context
     (Self                : Godot.OpenXRSpatialContextPersistenceConfig.OpenXRSpatialContextPersistenceConfig;
      Persistence_Context : Godot.RID);

   procedure Remove_Persistence_Context
     (Self                : Godot.OpenXRSpatialContextPersistenceConfig.OpenXRSpatialContextPersistenceConfig;
      Persistence_Context : Godot.RID);

   function Get_Persistence_Contexts
     (Self : Godot.OpenXRSpatialContextPersistenceConfig.OpenXRSpatialContextPersistenceConfig) return Godot.GArray;

   --  Make Extended, an Ada type derived from OpenXRSpatialContextPersistenceConfig, a new Godot class named
   --  Name. Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out
   --  the others. Instantiate at library level, and call Register when your library initializes at the Scene
   --  level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRSpatialContextPersistenceConfig.OpenXRSpatialContextPersistenceConfig
        with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Header :
        access function
          (Self : in out Extended;
           Next : Interfaces.Unsigned_64)
          return Interfaces.Unsigned_64 := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.OpenXRSpatialContextPersistenceConfig;
