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
        SkeletonModification2DStackHolder'Tag, Counted => True));
   end Create;

   Set_Held_Modification_Stack_Bind : Runtime.Method_Cache;

   procedure Set_Held_Modification_Stack
     (Self                    : Godot.SkeletonModification2DStackHolder.SkeletonModification2DStackHolder;
      Held_Modification_Stack : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Class) is
      Held_Modification_Stack_Argument : aliased constant System.Address := Godot.Handle (Held_Modification_Stack);
   begin
      Runtime.Call (Set_Held_Modification_Stack_Bind, "SkeletonModification2DStackHolder",
         "set_held_modification_stack", 3907307132, Godot.Handle (Self), [Held_Modification_Stack_Argument'Address],
         System.Null_Address);
   end Set_Held_Modification_Stack;

   Get_Held_Modification_Stack_Bind : Runtime.Method_Cache;

   function Get_Held_Modification_Stack
     (Self : Godot.SkeletonModification2DStackHolder.SkeletonModification2DStackHolder)
     return Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Held_Modification_Stack_Bind, "SkeletonModification2DStackHolder",
         "get_held_modification_stack", 2107508396, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Class (Runtime.Wrap (Result,
         Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Tag, Counted => True, Owned => True));
   end Get_Held_Modification_Stack;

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
         Class := Registry.New_Class (Name, "SkeletonModification2DStackHolder", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("SkeletonModification2DStackHolder",
        Godot.SkeletonModification2DStackHolder.SkeletonModification2DStackHolder'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.SkeletonModification2DStackHolder;
