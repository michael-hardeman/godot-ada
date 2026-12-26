--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
limited with Godot.RDPipelineShader;

package Godot.RDHitGroup is

   type RDHitGroup is new Godot.RefCounted.RefCounted with null record;

   --  A new RDHitGroup, like RDHitGroup.new () in GDScript.
   function Create return RDHitGroup'Class;

   procedure Set_Closest_Hit_Shader
     (Self     : Godot.RDHitGroup.RDHitGroup;
      P_Member : Godot.RDPipelineShader.RDPipelineShader'Class);

   function Get_Closest_Hit_Shader
     (Self : Godot.RDHitGroup.RDHitGroup) return Godot.RDPipelineShader.RDPipelineShader'Class;

   procedure Set_Any_Hit_Shader
     (Self     : Godot.RDHitGroup.RDHitGroup;
      P_Member : Godot.RDPipelineShader.RDPipelineShader'Class);

   function Get_Any_Hit_Shader
     (Self : Godot.RDHitGroup.RDHitGroup) return Godot.RDPipelineShader.RDPipelineShader'Class;

   procedure Set_Intersection_Shader
     (Self     : Godot.RDHitGroup.RDHitGroup;
      P_Member : Godot.RDPipelineShader.RDPipelineShader'Class);

   function Get_Intersection_Shader
     (Self : Godot.RDHitGroup.RDHitGroup) return Godot.RDPipelineShader.RDPipelineShader'Class;

   --  Make Extended, an Ada type derived from RDHitGroup, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RDHitGroup.RDHitGroup with private;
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

end Godot.RDHitGroup;
