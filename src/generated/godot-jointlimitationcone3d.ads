--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.JointLimitation3D;

package Godot.JointLimitationCone3D is

   type JointLimitationCone3D is new Godot.JointLimitation3D.JointLimitation3D with null record;

   --  A new JointLimitationCone3D, like JointLimitationCone3D.new () in GDScript.
   function Create return JointLimitationCone3D'Class;

   procedure Set_Angle (Self : Godot.JointLimitationCone3D.JointLimitationCone3D; Angle : Float);

   function Get_Angle (Self : Godot.JointLimitationCone3D.JointLimitationCone3D) return Float;

   --  Make Extended, an Ada type derived from JointLimitationCone3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.JointLimitationCone3D.JointLimitationCone3D with private;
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

end Godot.JointLimitationCone3D;
