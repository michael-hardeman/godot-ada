--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.SkeletonModificationStack2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;
with Godot.Virtuals.SkeletonModification2D;

package body Godot.SkeletonModification2DStackHolder is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SkeletonModification2DStackHolder.SkeletonModification2DStackHolder do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return SkeletonModification2DStackHolder'Class is
   begin
      return SkeletonModification2DStackHolder'Class (Runtime.Construct_Object ("SkeletonModification2DStackHolder",
        SkeletonModification2DStackHolder'Tag));
   end Create;

   Set_Held_Modification_Stack_Bind : Runtime.Method_Cache;

   procedure Set_Held_Modification_Stack
     (Self                    : Godot.SkeletonModification2DStackHolder.SkeletonModification2DStackHolder;
      Held_Modification_Stack : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Class) is
      Held_Modification_Stack_Argument : aliased constant System.Address := Godot.Handle (Held_Modification_Stack);
   begin
      Runtime.Call (Set_Held_Modification_Stack_Bind, "SkeletonModification2DStackHolder",
         "set_held_modification_stack", 3907307132, Runtime.Not_Null (Godot.Handle (Self)),
         [Held_Modification_Stack_Argument'Address], System.Null_Address);
   end Set_Held_Modification_Stack;

   Get_Held_Modification_Stack_Bind : Runtime.Method_Cache;

   function Get_Held_Modification_Stack
     (Self : Godot.SkeletonModification2DStackHolder.SkeletonModification2DStackHolder)
     return Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Held_Modification_Stack_Bind, "SkeletonModification2DStackHolder",
         "get_held_modification_stack", 2107508396, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Class (Runtime.Wrap (Result,
         Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Tag, Owned => True));
   end Get_Held_Modification_Stack;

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
      Runtime.Register_Class ("SkeletonModification2DStackHolder",
        Godot.SkeletonModification2DStackHolder.SkeletonModification2DStackHolder'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.SkeletonModification2DStackHolder;
