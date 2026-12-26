--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;

package Godot.GDExtension is

   type GDExtension is new Godot.Resource.Resource with null record;

   type InitializationLevel is
     (INITIALIZATION_LEVEL_CORE,
      INITIALIZATION_LEVEL_SERVERS,
      INITIALIZATION_LEVEL_SCENE,
      INITIALIZATION_LEVEL_EDITOR);
   for InitializationLevel use
     (INITIALIZATION_LEVEL_CORE => 0,
      INITIALIZATION_LEVEL_SERVERS => 1,
      INITIALIZATION_LEVEL_SCENE => 2,
      INITIALIZATION_LEVEL_EDITOR => 3);
   for InitializationLevel'Size use 64;

   --  A new GDExtension, like GDExtension.new () in GDScript.
   function Create return GDExtension'Class;

   function Is_Library_Open (Self : Godot.GDExtension.GDExtension) return Boolean;

   function Get_Minimum_Library_Initialization_Level
     (Self : Godot.GDExtension.GDExtension) return Godot.GDExtension.InitializationLevel;

   --  Make Extended, an Ada type derived from GDExtension, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GDExtension.GDExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.GDExtension;
