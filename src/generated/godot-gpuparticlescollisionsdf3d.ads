--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.GPUParticlesCollision3D;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.Texture3D;

package Godot.GPUParticlesCollisionSDF3D is

   type GPUParticlesCollisionSDF3D is new Godot.GPUParticlesCollision3D.GPUParticlesCollision3D with null record;

   type Resolution is
     (RESOLUTION_16,
      RESOLUTION_32,
      RESOLUTION_64,
      RESOLUTION_128,
      RESOLUTION_256,
      RESOLUTION_512,
      RESOLUTION_MAX);
   for Resolution use
     (RESOLUTION_16 => 0,
      RESOLUTION_32 => 1,
      RESOLUTION_64 => 2,
      RESOLUTION_128 => 3,
      RESOLUTION_256 => 4,
      RESOLUTION_512 => 5,
      RESOLUTION_MAX => 6);
   for Resolution'Size use 64;

   --  A new GPUParticlesCollisionSDF3D, like GPUParticlesCollisionSDF3D.new () in GDScript.
   function Create return GPUParticlesCollisionSDF3D'Class;

   procedure Set_Size (Self : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D; Size : Godot.Vector3);

   function Get_Size (Self : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D) return Godot.Vector3;

   procedure Set_Resolution
     (Self             : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D;
      Resolution_Value : Godot.GPUParticlesCollisionSDF3D.Resolution);

   function Get_Resolution
     (Self : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D)
     return Godot.GPUParticlesCollisionSDF3D.Resolution;

   procedure Set_Texture
     (Self    : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D;
      Texture : Godot.Texture3D.Texture3D'Class);

   function Get_Texture
     (Self : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D) return Godot.Texture3D.Texture3D'Class;

   procedure Set_Thickness (Self : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D; Thickness : Float);

   function Get_Thickness (Self : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D) return Float;

   procedure Set_Bake_Mask
     (Self : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D;
      Mask : Interfaces.Unsigned_32);

   function Get_Bake_Mask
     (Self : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D) return Interfaces.Unsigned_32;

   procedure Set_Bake_Mask_Value
     (Self         : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Bake_Mask_Value
     (Self         : Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D;
      Layer_Number : Integer) return Boolean;

   --  Make Extended, an Ada type derived from GPUParticlesCollisionSDF3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GPUParticlesCollisionSDF3D.GPUParticlesCollisionSDF3D with private;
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

end Godot.GPUParticlesCollisionSDF3D;
