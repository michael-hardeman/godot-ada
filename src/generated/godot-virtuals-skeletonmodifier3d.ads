--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Skeleton3D;
with Godot.SkeletonModifier3D;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of SkeletonModifier3D.
package Godot.Virtuals.SkeletonModifier3D is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.SkeletonModifier3D.SkeletonModifier3D with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float);
   procedure Process_Modification_With_Delta (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.SkeletonModifier3D.SkeletonModifier3D with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Process_Modification (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.SkeletonModifier3D.SkeletonModifier3D with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Old_Skeleton : Godot.Skeleton3D.Skeleton3D'Class;
           New_Skeleton : Godot.Skeleton3D.Skeleton3D'Class);
   procedure Skeleton_Changed (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.SkeletonModifier3D.SkeletonModifier3D with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Validate_Bone_Names (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.SkeletonModifier3D;
