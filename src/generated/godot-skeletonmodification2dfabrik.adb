--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.SkeletonModificationStack2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;
with Godot.Virtuals.SkeletonModification2D;

package body Godot.SkeletonModification2DFABRIK is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return SkeletonModification2DFABRIK'Class is
   begin
      return SkeletonModification2DFABRIK'Class (Runtime.Construct_Object ("SkeletonModification2DFABRIK",
        SkeletonModification2DFABRIK'Tag));
   end Create;

   Set_Target_Node_Bind : Runtime.Method_Cache;

   procedure Set_Target_Node
     (Self            : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK;
      Target_Nodepath : Godot.NodePath) is
   begin
      Runtime.Call (Set_Target_Node_Bind, "SkeletonModification2DFABRIK", "set_target_node", 1348162250,
         Runtime.Not_Null (Godot.Handle (Self)), [Target_Nodepath.Value.Native'Address], System.Null_Address);
   end Set_Target_Node;

   Get_Target_Node_Bind : Runtime.Method_Cache;

   function Get_Target_Node
     (Self : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Target_Node_Bind, "SkeletonModification2DFABRIK", "get_target_node", 4075236667,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Target_Node;

   Set_Fabrik_Data_Chain_Length_Bind : Runtime.Method_Cache;

   procedure Set_Fabrik_Data_Chain_Length
     (Self   : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK;
      Length : Integer) is
      Length_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Length);
   begin
      Runtime.Call (Set_Fabrik_Data_Chain_Length_Bind, "SkeletonModification2DFABRIK", "set_fabrik_data_chain_length",
         1286410249, Runtime.Not_Null (Godot.Handle (Self)), [Length_Argument'Address], System.Null_Address);
   end Set_Fabrik_Data_Chain_Length;

   Get_Fabrik_Data_Chain_Length_Bind : Runtime.Method_Cache;

   function Get_Fabrik_Data_Chain_Length
     (Self : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Fabrik_Data_Chain_Length_Bind, "SkeletonModification2DFABRIK", "get_fabrik_data_chain_length",
         2455072627, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Fabrik_Data_Chain_Length;

   Set_Fabrik_Joint_Bone_2d_Node_Bind : Runtime.Method_Cache;

   procedure Set_Fabrik_Joint_Bone_2d_Node
     (Self             : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK;
      Joint_Idx        : Integer;
      Bone_2d_Nodepath : Godot.NodePath) is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
   begin
      Runtime.Call (Set_Fabrik_Joint_Bone_2d_Node_Bind, "SkeletonModification2DFABRIK",
         "set_fabrik_joint_bone2d_node", 2761262315, Runtime.Not_Null (Godot.Handle (Self)),
         [Joint_Idx_Argument'Address, Bone_2d_Nodepath.Value.Native'Address], System.Null_Address);
   end Set_Fabrik_Joint_Bone_2d_Node;

   Get_Fabrik_Joint_Bone_2d_Node_Bind : Runtime.Method_Cache;

   function Get_Fabrik_Joint_Bone_2d_Node
     (Self      : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK;
      Joint_Idx : Integer) return Godot.NodePath is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Fabrik_Joint_Bone_2d_Node_Bind, "SkeletonModification2DFABRIK",
         "get_fabrik_joint_bone2d_node", 408788394, Runtime.Not_Null (Godot.Handle (Self)),
         [Joint_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Fabrik_Joint_Bone_2d_Node;

   Set_Fabrik_Joint_Bone_Index_Bind : Runtime.Method_Cache;

   procedure Set_Fabrik_Joint_Bone_Index
     (Self      : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK;
      Joint_Idx : Integer;
      Bone_Idx  : Integer) is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Bone_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone_Idx);
   begin
      Runtime.Call (Set_Fabrik_Joint_Bone_Index_Bind, "SkeletonModification2DFABRIK", "set_fabrik_joint_bone_index",
         3937882851, Runtime.Not_Null (Godot.Handle (Self)), [Joint_Idx_Argument'Address, Bone_Idx_Argument'Address],
         System.Null_Address);
   end Set_Fabrik_Joint_Bone_Index;

   Get_Fabrik_Joint_Bone_Index_Bind : Runtime.Method_Cache;

   function Get_Fabrik_Joint_Bone_Index
     (Self      : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK;
      Joint_Idx : Integer) return Integer is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Fabrik_Joint_Bone_Index_Bind, "SkeletonModification2DFABRIK", "get_fabrik_joint_bone_index",
         923996154, Runtime.Not_Null (Godot.Handle (Self)), [Joint_Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Fabrik_Joint_Bone_Index;

   Set_Fabrik_Joint_Magnet_Position_Bind : Runtime.Method_Cache;

   procedure Set_Fabrik_Joint_Magnet_Position
     (Self            : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK;
      Joint_Idx       : Integer;
      Magnet_Position : Godot.Vector2) is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Magnet_Position_Argument : aliased constant Godot.Vector2 := Magnet_Position;
   begin
      Runtime.Call (Set_Fabrik_Joint_Magnet_Position_Bind, "SkeletonModification2DFABRIK",
         "set_fabrik_joint_magnet_position", 163021252, Runtime.Not_Null (Godot.Handle (Self)),
         [Joint_Idx_Argument'Address, Magnet_Position_Argument'Address], System.Null_Address);
   end Set_Fabrik_Joint_Magnet_Position;

   Get_Fabrik_Joint_Magnet_Position_Bind : Runtime.Method_Cache;

   function Get_Fabrik_Joint_Magnet_Position
     (Self      : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK;
      Joint_Idx : Integer) return Godot.Vector2 is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Fabrik_Joint_Magnet_Position_Bind, "SkeletonModification2DFABRIK",
         "get_fabrik_joint_magnet_position", 2299179447, Runtime.Not_Null (Godot.Handle (Self)),
         [Joint_Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Fabrik_Joint_Magnet_Position;

   Set_Fabrik_Joint_Use_Target_Rotation_Bind : Runtime.Method_Cache;

   procedure Set_Fabrik_Joint_Use_Target_Rotation
     (Self                : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK;
      Joint_Idx           : Integer;
      Use_Target_Rotation : Boolean) is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Use_Target_Rotation_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Target_Rotation);
   begin
      Runtime.Call (Set_Fabrik_Joint_Use_Target_Rotation_Bind, "SkeletonModification2DFABRIK",
         "set_fabrik_joint_use_target_rotation", 300928843, Runtime.Not_Null (Godot.Handle (Self)),
         [Joint_Idx_Argument'Address, Use_Target_Rotation_Argument'Address], System.Null_Address);
   end Set_Fabrik_Joint_Use_Target_Rotation;

   Get_Fabrik_Joint_Use_Target_Rotation_Bind : Runtime.Method_Cache;

   function Get_Fabrik_Joint_Use_Target_Rotation
     (Self      : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK;
      Joint_Idx : Integer) return Boolean is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Fabrik_Joint_Use_Target_Rotation_Bind, "SkeletonModification2DFABRIK",
         "get_fabrik_joint_use_target_rotation", 1116898809, Runtime.Not_Null (Godot.Handle (Self)),
         [Joint_Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Fabrik_Joint_Use_Target_Rotation;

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
      Runtime.Register_Class ("SkeletonModification2DFABRIK",
        Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.SkeletonModification2DFABRIK;
