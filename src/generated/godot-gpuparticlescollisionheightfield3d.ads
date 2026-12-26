--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.GPUParticlesCollision3D;
with Interfaces;
limited with Godot.InputEvent;

package Godot.GPUParticlesCollisionHeightField3D is

   type GPUParticlesCollisionHeightField3D is new Godot.GPUParticlesCollision3D.GPUParticlesCollision3D
     with null record;

   type Resolution is
     (RESOLUTION_256,
      RESOLUTION_512,
      RESOLUTION_1024,
      RESOLUTION_2048,
      RESOLUTION_4096,
      RESOLUTION_8192,
      RESOLUTION_MAX);
   for Resolution use
     (RESOLUTION_256 => 0,
      RESOLUTION_512 => 1,
      RESOLUTION_1024 => 2,
      RESOLUTION_2048 => 3,
      RESOLUTION_4096 => 4,
      RESOLUTION_8192 => 5,
      RESOLUTION_MAX => 6);
   for Resolution'Size use 64;

   type UpdateMode is
     (UPDATE_MODE_WHEN_MOVED,
      UPDATE_MODE_ALWAYS);
   for UpdateMode use
     (UPDATE_MODE_WHEN_MOVED => 0,
      UPDATE_MODE_ALWAYS => 1);
   for UpdateMode'Size use 64;

   --  A new GPUParticlesCollisionHeightField3D, like GPUParticlesCollisionHeightField3D.new () in GDScript.
   function Create return GPUParticlesCollisionHeightField3D'Class;

   procedure Set_Size
     (Self : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D;
      Size : Godot.Vector3);

   function Get_Size
     (Self : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D) return Godot.Vector3;

   procedure Set_Resolution
     (Self             : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D;
      Resolution_Value : Godot.GPUParticlesCollisionHeightField3D.Resolution);

   function Get_Resolution
     (Self : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D)
     return Godot.GPUParticlesCollisionHeightField3D.Resolution;

   procedure Set_Update_Mode
     (Self        : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D;
      Update_Mode : Godot.GPUParticlesCollisionHeightField3D.UpdateMode);

   function Get_Update_Mode
     (Self : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D)
     return Godot.GPUParticlesCollisionHeightField3D.UpdateMode;

   procedure Set_Heightfield_Mask
     (Self             : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D;
      Heightfield_Mask : Interfaces.Unsigned_32);

   function Get_Heightfield_Mask
     (Self : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D)
     return Interfaces.Unsigned_32;

   procedure Set_Heightfield_Mask_Value
     (Self         : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Heightfield_Mask_Value
     (Self         : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D;
      Layer_Number : Integer) return Boolean;

   procedure Set_Follow_Camera_Enabled
     (Self    : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D;
      Enabled : Boolean);

   function Is_Follow_Camera_Enabled
     (Self : Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D) return Boolean;

   --  Make Extended, an Ada type derived from GPUParticlesCollisionHeightField3D, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GPUParticlesCollisionHeightField3D.GPUParticlesCollisionHeightField3D with private;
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

end Godot.GPUParticlesCollisionHeightField3D;
