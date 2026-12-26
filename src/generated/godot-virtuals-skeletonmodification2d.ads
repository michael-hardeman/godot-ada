--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.SkeletonModification2D;
with Godot.SkeletonModificationStack2D;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of SkeletonModification2D.
package Godot.Virtuals.SkeletonModification2D is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.SkeletonModification2D.SkeletonModification2D with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float);
   procedure Execute (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.SkeletonModification2D.SkeletonModification2D with private;
      Callback :
        access procedure
          (Self               : in out Extended;
           Modification_Stack : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Class);
   procedure Setup_Modification (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.SkeletonModification2D.SkeletonModification2D with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Draw_Editor_Gizmo (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.SkeletonModification2D;
