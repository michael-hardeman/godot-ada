--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.SkeletonModifier3D is

   pragma Warnings (Off, "use clause for*");
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Process_Modification_With_Delta (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Delta_Value_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Delta_Value_Value);
   end Process_Modification_With_Delta;

   procedure Process_Modification (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Process_Modification;

   procedure Skeleton_Changed (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Old_Skeleton_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      New_Skeleton_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.Skeleton3D.Skeleton3D'Class (Runtime.Wrap (Old_Skeleton_Value,
        Godot.Skeleton3D.Skeleton3D'Tag, Counted => False, Owned => False)),
        Godot.Skeleton3D.Skeleton3D'Class (Runtime.Wrap (New_Skeleton_Value, Godot.Skeleton3D.Skeleton3D'Tag,
        Counted => False, Owned => False)));
   end Skeleton_Changed;

   procedure Validate_Bone_Names (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Validate_Bone_Names;

end Godot.Virtuals.SkeletonModifier3D;
