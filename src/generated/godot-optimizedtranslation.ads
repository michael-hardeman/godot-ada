--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Translation;

package Godot.OptimizedTranslation is

   type OptimizedTranslation is new Godot.Translation.Translation with null record;

   --  A new OptimizedTranslation, like OptimizedTranslation.new () in GDScript.
   function Create return OptimizedTranslation'Class;

   function Generate
     (Self : Godot.OptimizedTranslation.OptimizedTranslation;
      From : Godot.Translation.Translation'Class) return Boolean;

   --  Make Extended, an Ada type derived from OptimizedTranslation, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OptimizedTranslation.OptimizedTranslation with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Plural_Message :
        access function
          (Self               : in out Extended;
           Src_Message        : Godot.StringName;
           Src_Plural_Message : Godot.StringName;
           N                  : Integer;
           Context            : Godot.StringName)
          return Godot.StringName := null;
      Get_Message :
        access function
          (Self        : in out Extended;
           Src_Message : Godot.StringName;
           Context     : Godot.StringName)
          return Godot.StringName := null;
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

end Godot.OptimizedTranslation;
