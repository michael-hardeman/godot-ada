--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node;
with Godot.VisualInstance3D;
limited with Godot.CameraAttributes;
limited with Godot.InputEvent;
limited with Godot.VoxelGIData;

package Godot.VoxelGI is

   type VoxelGI is new Godot.VisualInstance3D.VisualInstance3D with null record;

   type Subdiv is
     (SUBDIV_64,
      SUBDIV_128,
      SUBDIV_256,
      SUBDIV_512,
      SUBDIV_MAX);
   for Subdiv use
     (SUBDIV_64 => 0,
      SUBDIV_128 => 1,
      SUBDIV_256 => 2,
      SUBDIV_512 => 3,
      SUBDIV_MAX => 4);
   for Subdiv'Size use 64;

   --  A new VoxelGI, like VoxelGI.new () in GDScript.
   function Create return VoxelGI'Class;

   procedure Set_Probe_Data (Self : Godot.VoxelGI.VoxelGI; Data : Godot.VoxelGIData.VoxelGIData'Class);

   function Get_Probe_Data (Self : Godot.VoxelGI.VoxelGI) return Godot.VoxelGIData.VoxelGIData'Class;

   procedure Set_Subdiv (Self : Godot.VoxelGI.VoxelGI; Subdiv_Value : Godot.VoxelGI.Subdiv);

   function Get_Subdiv (Self : Godot.VoxelGI.VoxelGI) return Godot.VoxelGI.Subdiv;

   procedure Set_Size (Self : Godot.VoxelGI.VoxelGI; Size : Godot.Vector3);

   function Get_Size (Self : Godot.VoxelGI.VoxelGI) return Godot.Vector3;

   procedure Set_Camera_Attributes
     (Self              : Godot.VoxelGI.VoxelGI;
      Camera_Attributes : Godot.CameraAttributes.CameraAttributes'Class);

   function Get_Camera_Attributes (Self : Godot.VoxelGI.VoxelGI) return Godot.CameraAttributes.CameraAttributes'Class;

   procedure Bake
     (Self                : Godot.VoxelGI.VoxelGI;
      From_Node           : Godot.Node.Node'Class;
      Create_Visual_Debug : Boolean := False);

   procedure Debug_Bake (Self : Godot.VoxelGI.VoxelGI);

   --  Make Extended, an Ada type derived from VoxelGI, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VoxelGI.VoxelGI with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.VoxelGI;
