--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Shape3D;

package Godot.CapsuleShape3D is

   type CapsuleShape3D is new Godot.Shape3D.Shape3D with null record;

   --  A new CapsuleShape3D, like CapsuleShape3D.new () in GDScript.
   function Create return CapsuleShape3D'Class;

   procedure Set_Radius (Self : Godot.CapsuleShape3D.CapsuleShape3D; Radius : Float);

   function Get_Radius (Self : Godot.CapsuleShape3D.CapsuleShape3D) return Float;

   procedure Set_Height (Self : Godot.CapsuleShape3D.CapsuleShape3D; Height : Float);

   function Get_Height (Self : Godot.CapsuleShape3D.CapsuleShape3D) return Float;

   procedure Set_Mid_Height (Self : Godot.CapsuleShape3D.CapsuleShape3D; Mid_Height : Float);

   function Get_Mid_Height (Self : Godot.CapsuleShape3D.CapsuleShape3D) return Float;

   --  Make Extended, an Ada type derived from CapsuleShape3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CapsuleShape3D.CapsuleShape3D with private;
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

end Godot.CapsuleShape3D;
