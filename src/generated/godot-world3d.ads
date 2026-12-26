--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.CameraAttributes;
limited with Godot.Environment;
limited with Godot.PhysicsDirectSpaceState3D;

package Godot.World3D is

   type World3D is new Godot.Resource.Resource with null record;

   --  A new World3D, like World3D.new () in GDScript.
   function Create return World3D'Class;

   function Get_Space (Self : Godot.World3D.World3D) return Godot.RID;

   function Get_Navigation_Map (Self : Godot.World3D.World3D) return Godot.RID;

   function Get_Scenario (Self : Godot.World3D.World3D) return Godot.RID;

   procedure Set_Environment (Self : Godot.World3D.World3D; Env : Godot.Environment.Environment'Class);

   function Get_Environment (Self : Godot.World3D.World3D) return Godot.Environment.Environment'Class;

   procedure Set_Fallback_Environment (Self : Godot.World3D.World3D; Env : Godot.Environment.Environment'Class);

   function Get_Fallback_Environment (Self : Godot.World3D.World3D) return Godot.Environment.Environment'Class;

   procedure Set_Camera_Attributes
     (Self       : Godot.World3D.World3D;
      Attributes : Godot.CameraAttributes.CameraAttributes'Class);

   function Get_Camera_Attributes (Self : Godot.World3D.World3D) return Godot.CameraAttributes.CameraAttributes'Class;

   function Get_Direct_Space_State
     (Self : Godot.World3D.World3D) return Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Class;

   --  Make Extended, an Ada type derived from World3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.World3D.World3D with private;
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

end Godot.World3D;
