--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.SkeletonModificationStack2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;
with Godot.Virtuals.SkeletonModification2D;

package body Godot.SkeletonModification2DPhysicalBones is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SkeletonModification2DPhysicalBones.SkeletonModification2DPhysicalBones do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return SkeletonModification2DPhysicalBones'Class is
   begin
      return SkeletonModification2DPhysicalBones'Class (Runtime.Construct_Object
        ("SkeletonModification2DPhysicalBones", SkeletonModification2DPhysicalBones'Tag, Counted => True));
   end Create;

   Set_Physical_Bone_Chain_Length_Bind : Runtime.Method_Cache;

   procedure Set_Physical_Bone_Chain_Length
     (Self   : Godot.SkeletonModification2DPhysicalBones.SkeletonModification2DPhysicalBones;
      Length : Integer) is
      Length_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Length);
   begin
      Runtime.Call (Set_Physical_Bone_Chain_Length_Bind, "SkeletonModification2DPhysicalBones",
         "set_physical_bone_chain_length", 1286410249, Godot.Handle (Self), [Length_Argument'Address],
         System.Null_Address);
   end Set_Physical_Bone_Chain_Length;

   Get_Physical_Bone_Chain_Length_Bind : Runtime.Method_Cache;

   function Get_Physical_Bone_Chain_Length
     (Self : Godot.SkeletonModification2DPhysicalBones.SkeletonModification2DPhysicalBones) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Physical_Bone_Chain_Length_Bind, "SkeletonModification2DPhysicalBones",
         "get_physical_bone_chain_length", 2455072627, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Physical_Bone_Chain_Length;

   Set_Physical_Bone_Node_Bind : Runtime.Method_Cache;

   procedure Set_Physical_Bone_Node
     (Self                 : Godot.SkeletonModification2DPhysicalBones.SkeletonModification2DPhysicalBones;
      Joint_Idx            : Integer;
      Physicalbone_2d_Node : Godot.NodePath) is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
   begin
      Runtime.Call (Set_Physical_Bone_Node_Bind, "SkeletonModification2DPhysicalBones", "set_physical_bone_node",
         2761262315, Godot.Handle (Self), [Joint_Idx_Argument'Address, Physicalbone_2d_Node.Value.Native'Address],
         System.Null_Address);
   end Set_Physical_Bone_Node;

   Get_Physical_Bone_Node_Bind : Runtime.Method_Cache;

   function Get_Physical_Bone_Node
     (Self      : Godot.SkeletonModification2DPhysicalBones.SkeletonModification2DPhysicalBones;
      Joint_Idx : Integer) return Godot.NodePath is
      Joint_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Joint_Idx);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Physical_Bone_Node_Bind, "SkeletonModification2DPhysicalBones", "get_physical_bone_node",
         408788394, Godot.Handle (Self), [Joint_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Physical_Bone_Node;

   Fetch_Physical_Bones_Bind : Runtime.Method_Cache;

   procedure Fetch_Physical_Bones
     (Self : Godot.SkeletonModification2DPhysicalBones.SkeletonModification2DPhysicalBones) is
   begin
      Runtime.Call (Fetch_Physical_Bones_Bind, "SkeletonModification2DPhysicalBones", "fetch_physical_bones",
         3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Fetch_Physical_Bones;

   Start_Simulation_Bind : Runtime.Method_Cache;

   procedure Start_Simulation
     (Self  : Godot.SkeletonModification2DPhysicalBones.SkeletonModification2DPhysicalBones;
      Bones : Godot.GArray := Godot.Empty) is
   begin
      Runtime.Call (Start_Simulation_Bind, "SkeletonModification2DPhysicalBones", "start_simulation", 2787316981,
         Godot.Handle (Self), [Bones.Value.Native'Address], System.Null_Address);
   end Start_Simulation;

   Stop_Simulation_Bind : Runtime.Method_Cache;

   procedure Stop_Simulation
     (Self  : Godot.SkeletonModification2DPhysicalBones.SkeletonModification2DPhysicalBones;
      Bones : Godot.GArray := Godot.Empty) is
   begin
      Runtime.Call (Stop_Simulation_Bind, "SkeletonModification2DPhysicalBones", "stop_simulation", 2787316981,
         Godot.Handle (Self), [Bones.Value.Native'Address], System.Null_Address);
   end Stop_Simulation;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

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
         Class := Registry.New_Class (Name, "SkeletonModification2DPhysicalBones", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Execute /= null then
            Registry.Add_Virtual (Class, "_execute", Execute_Thunk'Unrestricted_Access);
         end if;
         if Setup_Modification /= null then
            Registry.Add_Virtual (Class, "_setup_modification", Setup_Modification_Thunk'Unrestricted_Access);
         end if;
         if Draw_Editor_Gizmo /= null then
            Registry.Add_Virtual (Class, "_draw_editor_gizmo", Draw_Editor_Gizmo_Thunk'Unrestricted_Access);
         end if;
         if Setup_Local_To_Scene /= null then
            Registry.Add_Virtual (Class, "_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Registry.Add_Virtual (Class, "_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Registry.Add_Virtual (Class, "_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Registry.Add_Virtual (Class, "_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("SkeletonModification2DPhysicalBones",
        Godot.SkeletonModification2DPhysicalBones.SkeletonModification2DPhysicalBones'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.SkeletonModification2DPhysicalBones;
