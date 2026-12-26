--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.SkeletonModificationStack2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;
with Godot.Virtuals.SkeletonModification2D;

package body Godot.SkeletonModification2DTwoBoneIK is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return SkeletonModification2DTwoBoneIK'Class is
   begin
      return SkeletonModification2DTwoBoneIK'Class (Runtime.Construct_Object ("SkeletonModification2DTwoBoneIK",
        SkeletonModification2DTwoBoneIK'Tag));
   end Create;

   Set_Target_Node_Bind : Runtime.Method_Cache;

   procedure Set_Target_Node
     (Self            : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Target_Nodepath : Godot.NodePath) is
   begin
      Runtime.Call (Set_Target_Node_Bind, "SkeletonModification2DTwoBoneIK", "set_target_node", 1348162250,
         Runtime.Not_Null (Godot.Handle (Self)), [Target_Nodepath.Value.Native'Address], System.Null_Address);
   end Set_Target_Node;

   Get_Target_Node_Bind : Runtime.Method_Cache;

   function Get_Target_Node
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Target_Node_Bind, "SkeletonModification2DTwoBoneIK", "get_target_node", 4075236667,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Target_Node;

   Set_Target_Minimum_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Target_Minimum_Distance
     (Self             : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Minimum_Distance : Float) is
      Minimum_Distance_Argument : aliased constant Long_Float := Long_Float (Minimum_Distance);
   begin
      Runtime.Call (Set_Target_Minimum_Distance_Bind, "SkeletonModification2DTwoBoneIK",
         "set_target_minimum_distance", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Minimum_Distance_Argument'Address], System.Null_Address);
   end Set_Target_Minimum_Distance;

   Get_Target_Minimum_Distance_Bind : Runtime.Method_Cache;

   function Get_Target_Minimum_Distance
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Target_Minimum_Distance_Bind, "SkeletonModification2DTwoBoneIK",
         "get_target_minimum_distance", 1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Float (Result);
   end Get_Target_Minimum_Distance;

   Set_Target_Maximum_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Target_Maximum_Distance
     (Self             : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Maximum_Distance : Float) is
      Maximum_Distance_Argument : aliased constant Long_Float := Long_Float (Maximum_Distance);
   begin
      Runtime.Call (Set_Target_Maximum_Distance_Bind, "SkeletonModification2DTwoBoneIK",
         "set_target_maximum_distance", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Maximum_Distance_Argument'Address], System.Null_Address);
   end Set_Target_Maximum_Distance;

   Get_Target_Maximum_Distance_Bind : Runtime.Method_Cache;

   function Get_Target_Maximum_Distance
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Target_Maximum_Distance_Bind, "SkeletonModification2DTwoBoneIK",
         "get_target_maximum_distance", 1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Float (Result);
   end Get_Target_Maximum_Distance;

   Set_Flip_Bend_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Flip_Bend_Direction
     (Self           : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Flip_Direction : Boolean) is
      Flip_Direction_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Flip_Direction);
   begin
      Runtime.Call (Set_Flip_Bend_Direction_Bind, "SkeletonModification2DTwoBoneIK", "set_flip_bend_direction",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Flip_Direction_Argument'Address], System.Null_Address);
   end Set_Flip_Bend_Direction;

   Get_Flip_Bend_Direction_Bind : Runtime.Method_Cache;

   function Get_Flip_Bend_Direction
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Flip_Bend_Direction_Bind, "SkeletonModification2DTwoBoneIK", "get_flip_bend_direction",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Flip_Bend_Direction;

   Set_Joint_One_Bone_2d_Node_Bind : Runtime.Method_Cache;

   procedure Set_Joint_One_Bone_2d_Node
     (Self         : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Bone_2d_Node : Godot.NodePath) is
   begin
      Runtime.Call (Set_Joint_One_Bone_2d_Node_Bind, "SkeletonModification2DTwoBoneIK", "set_joint_one_bone2d_node",
         1348162250, Runtime.Not_Null (Godot.Handle (Self)), [Bone_2d_Node.Value.Native'Address], System.Null_Address);
   end Set_Joint_One_Bone_2d_Node;

   Get_Joint_One_Bone_2d_Node_Bind : Runtime.Method_Cache;

   function Get_Joint_One_Bone_2d_Node
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Joint_One_Bone_2d_Node_Bind, "SkeletonModification2DTwoBoneIK", "get_joint_one_bone2d_node",
         4075236667, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Joint_One_Bone_2d_Node;

   Set_Joint_One_Bone_Idx_Bind : Runtime.Method_Cache;

   procedure Set_Joint_One_Bone_Idx
     (Self     : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Bone_Idx : Integer) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
   begin
      Runtime.Call (Set_Joint_One_Bone_Idx_Bind, "SkeletonModification2DTwoBoneIK", "set_joint_one_bone_idx",
         1286410249, Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], System.Null_Address);
   end Set_Joint_One_Bone_Idx;

   Get_Joint_One_Bone_Idx_Bind : Runtime.Method_Cache;

   function Get_Joint_One_Bone_Idx
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Joint_One_Bone_Idx_Bind, "SkeletonModification2DTwoBoneIK", "get_joint_one_bone_idx",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Joint_One_Bone_Idx;

   Set_Joint_Two_Bone_2d_Node_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Two_Bone_2d_Node
     (Self         : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Bone_2d_Node : Godot.NodePath) is
   begin
      Runtime.Call (Set_Joint_Two_Bone_2d_Node_Bind, "SkeletonModification2DTwoBoneIK", "set_joint_two_bone2d_node",
         1348162250, Runtime.Not_Null (Godot.Handle (Self)), [Bone_2d_Node.Value.Native'Address], System.Null_Address);
   end Set_Joint_Two_Bone_2d_Node;

   Get_Joint_Two_Bone_2d_Node_Bind : Runtime.Method_Cache;

   function Get_Joint_Two_Bone_2d_Node
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Joint_Two_Bone_2d_Node_Bind, "SkeletonModification2DTwoBoneIK", "get_joint_two_bone2d_node",
         4075236667, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Joint_Two_Bone_2d_Node;

   Set_Joint_Two_Bone_Idx_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Two_Bone_Idx
     (Self     : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Bone_Idx : Integer) is
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
   begin
      Runtime.Call (Set_Joint_Two_Bone_Idx_Bind, "SkeletonModification2DTwoBoneIK", "set_joint_two_bone_idx",
         1286410249, Runtime.Not_Null (Godot.Handle (Self)), [Bone_Idx_Argument'Address], System.Null_Address);
   end Set_Joint_Two_Bone_Idx;

   Get_Joint_Two_Bone_Idx_Bind : Runtime.Method_Cache;

   function Get_Joint_Two_Bone_Idx
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Joint_Two_Bone_Idx_Bind, "SkeletonModification2DTwoBoneIK", "get_joint_two_bone_idx",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Joint_Two_Bone_Idx;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Execute_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Execute;
      procedure Execute_Thunk
        is new Godot.Virtuals.SkeletonModification2D.Execute
          (Extended, Execute_Callback);
      Setup_Modification_Callback :
        access procedure
          (Self               : in out Extended;
           Modification_Stack : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Class) :=
             Setup_Modification;
      procedure Setup_Modification_Thunk
        is new Godot.Virtuals.SkeletonModification2D.Setup_Modification
          (Extended, Setup_Modification_Callback);
      Draw_Editor_Gizmo_Callback :
        access procedure
          (Self : in out Extended) := Draw_Editor_Gizmo;
      procedure Draw_Editor_Gizmo_Thunk
        is new Godot.Virtuals.SkeletonModification2D.Draw_Editor_Gizmo
          (Extended, Draw_Editor_Gizmo_Callback);
      Setup_Local_To_Scene_Callback :
        access procedure
          (Self : in out Extended) := Setup_Local_To_Scene;
      procedure Setup_Local_To_Scene_Thunk
        is new Godot.Virtuals.Resource.Setup_Local_To_Scene
          (Extended, Setup_Local_To_Scene_Callback);
      Get_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Rid;
      procedure Get_Rid_Thunk
        is new Godot.Virtuals.Resource.Get_Rid
          (Extended, Get_Rid_Callback);
      Reset_State_Callback :
        access procedure
          (Self : in out Extended) := Reset_State;
      procedure Reset_State_Thunk
        is new Godot.Virtuals.Resource.Reset_State
          (Extended, Reset_State_Callback);
      Set_Path_Cache_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Set_Path_Cache;
      procedure Set_Path_Cache_Thunk
        is new Godot.Virtuals.Resource.Set_Path_Cache
          (Extended, Set_Path_Cache_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Execute /= null then
            Shared.Add_Virtual ("_execute", Execute_Thunk'Unrestricted_Access);
         end if;
         if Setup_Modification /= null then
            Shared.Add_Virtual ("_setup_modification", Setup_Modification_Thunk'Unrestricted_Access);
         end if;
         if Draw_Editor_Gizmo /= null then
            Shared.Add_Virtual ("_draw_editor_gizmo", Draw_Editor_Gizmo_Thunk'Unrestricted_Access);
         end if;
         if Setup_Local_To_Scene /= null then
            Shared.Add_Virtual ("_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Shared.Add_Virtual ("_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Shared.Add_Virtual ("_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Shared.Add_Virtual ("_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("SkeletonModification2DTwoBoneIK",
        Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.SkeletonModification2DTwoBoneIK;
