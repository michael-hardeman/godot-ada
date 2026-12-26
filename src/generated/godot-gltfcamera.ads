--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.Camera3D;

package Godot.GLTFCamera is

   type GLTFCamera is new Godot.Resource.Resource with null record;

   --  A new GLTFCamera, like GLTFCamera.new () in GDScript.
   function Create return GLTFCamera'Class;

   function From_Node (Camera_Node : Godot.Camera3D.Camera3D'Class) return Godot.GLTFCamera.GLTFCamera'Class;

   function To_Node (Self : Godot.GLTFCamera.GLTFCamera) return Godot.Camera3D.Camera3D'Class;

   function From_Dictionary (Dictionary_Value : Godot.Dictionary) return Godot.GLTFCamera.GLTFCamera'Class;

   function To_Dictionary (Self : Godot.GLTFCamera.GLTFCamera) return Godot.Dictionary;

   function Get_Perspective (Self : Godot.GLTFCamera.GLTFCamera) return Boolean;

   procedure Set_Perspective (Self : Godot.GLTFCamera.GLTFCamera; Perspective : Boolean);

   function Get_Fov (Self : Godot.GLTFCamera.GLTFCamera) return Float;

   procedure Set_Fov (Self : Godot.GLTFCamera.GLTFCamera; Fov : Float);

   function Get_Size_Mag (Self : Godot.GLTFCamera.GLTFCamera) return Float;

   procedure Set_Size_Mag (Self : Godot.GLTFCamera.GLTFCamera; Size_Mag : Float);

   function Get_Depth_Far (Self : Godot.GLTFCamera.GLTFCamera) return Float;

   procedure Set_Depth_Far (Self : Godot.GLTFCamera.GLTFCamera; Zdepth_Far : Float);

   function Get_Depth_Near (Self : Godot.GLTFCamera.GLTFCamera) return Float;

   procedure Set_Depth_Near (Self : Godot.GLTFCamera.GLTFCamera; Zdepth_Near : Float);

   --  Make Extended, an Ada type derived from GLTFCamera, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFCamera.GLTFCamera with private;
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

end Godot.GLTFCamera;
