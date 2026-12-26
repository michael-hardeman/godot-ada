--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;

package Godot.PhysicsMaterial is

   type PhysicsMaterial is new Godot.Resource.Resource with null record;

   --  A new PhysicsMaterial, like PhysicsMaterial.new () in GDScript.
   function Create return PhysicsMaterial'Class;

   procedure Set_Friction (Self : Godot.PhysicsMaterial.PhysicsMaterial; Friction : Float);

   function Get_Friction (Self : Godot.PhysicsMaterial.PhysicsMaterial) return Float;

   procedure Set_Rough (Self : Godot.PhysicsMaterial.PhysicsMaterial; Rough : Boolean);

   function Is_Rough (Self : Godot.PhysicsMaterial.PhysicsMaterial) return Boolean;

   procedure Set_Bounce (Self : Godot.PhysicsMaterial.PhysicsMaterial; Bounce : Float);

   function Get_Bounce (Self : Godot.PhysicsMaterial.PhysicsMaterial) return Float;

   procedure Set_Absorbent (Self : Godot.PhysicsMaterial.PhysicsMaterial; Absorbent : Boolean);

   function Is_Absorbent (Self : Godot.PhysicsMaterial.PhysicsMaterial) return Boolean;

   --  Make Extended, an Ada type derived from PhysicsMaterial, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsMaterial.PhysicsMaterial with private;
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

end Godot.PhysicsMaterial;
