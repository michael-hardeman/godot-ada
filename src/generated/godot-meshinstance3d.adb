--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.ArrayMesh;
with Godot.Callables;
with Godot.InputEvent;
with Godot.Material;
with Godot.Mesh;
with Godot.MeshConvexDecompositionSettings;
with Godot.Runtime;
with Godot.Skin;
with Godot.SkinReference;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;
with Godot.Virtuals.VisualInstance3D;

package body Godot.MeshInstance3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.MeshInstance3D.MeshInstance3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return MeshInstance3D'Class is
   begin
      return MeshInstance3D'Class (Runtime.Construct_Object ("MeshInstance3D", MeshInstance3D'Tag));
   end Create;

   Set_Mesh_Bind : Runtime.Method_Cache;

   procedure Set_Mesh (Self : Godot.MeshInstance3D.MeshInstance3D; Mesh_Value : Godot.Mesh.Mesh'Class) is
      Mesh_Value_Argument : aliased constant System.Address := Godot.Handle (Mesh_Value);
   begin
      Runtime.Call (Set_Mesh_Bind, "MeshInstance3D", "set_mesh", 194775623, Runtime.Not_Null (Godot.Handle (Self)),
         [Mesh_Value_Argument'Address], System.Null_Address);
   end Set_Mesh;

   Get_Mesh_Bind : Runtime.Method_Cache;

   function Get_Mesh (Self : Godot.MeshInstance3D.MeshInstance3D) return Godot.Mesh.Mesh'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Mesh_Bind, "MeshInstance3D", "get_mesh", 1808005922, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Mesh.Mesh'Class (Runtime.Wrap (Result, Godot.Mesh.Mesh'Tag, Owned => True));
   end Get_Mesh;

   Set_Skeleton_Path_Bind : Runtime.Method_Cache;

   procedure Set_Skeleton_Path (Self : Godot.MeshInstance3D.MeshInstance3D; Skeleton_Path : Godot.NodePath) is
   begin
      Runtime.Call (Set_Skeleton_Path_Bind, "MeshInstance3D", "set_skeleton_path", 1348162250,
         Runtime.Not_Null (Godot.Handle (Self)), [Skeleton_Path.Value.Native'Address], System.Null_Address);
   end Set_Skeleton_Path;

   Get_Skeleton_Path_Bind : Runtime.Method_Cache;

   function Get_Skeleton_Path (Self : Godot.MeshInstance3D.MeshInstance3D) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Skeleton_Path_Bind, "MeshInstance3D", "get_skeleton_path", 277076166,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Skeleton_Path;

   Set_Skin_Bind : Runtime.Method_Cache;

   procedure Set_Skin (Self : Godot.MeshInstance3D.MeshInstance3D; Skin_Value : Godot.Skin.Skin'Class) is
      Skin_Value_Argument : aliased constant System.Address := Godot.Handle (Skin_Value);
   begin
      Runtime.Call (Set_Skin_Bind, "MeshInstance3D", "set_skin", 3971435618, Runtime.Not_Null (Godot.Handle (Self)),
         [Skin_Value_Argument'Address], System.Null_Address);
   end Set_Skin;

   Get_Skin_Bind : Runtime.Method_Cache;

   function Get_Skin (Self : Godot.MeshInstance3D.MeshInstance3D) return Godot.Skin.Skin'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Skin_Bind, "MeshInstance3D", "get_skin", 2074563878, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Skin.Skin'Class (Runtime.Wrap (Result, Godot.Skin.Skin'Tag, Owned => True));
   end Get_Skin;

   Get_Skin_Reference_Bind : Runtime.Method_Cache;

   function Get_Skin_Reference
     (Self : Godot.MeshInstance3D.MeshInstance3D) return Godot.SkinReference.SkinReference'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Skin_Reference_Bind, "MeshInstance3D", "get_skin_reference", 2060603409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.SkinReference.SkinReference'Class (Runtime.Wrap (Result, Godot.SkinReference.SkinReference'Tag,
         Owned => True));
   end Get_Skin_Reference;

   Get_Surface_Override_Material_Count_Bind : Runtime.Method_Cache;

   function Get_Surface_Override_Material_Count (Self : Godot.MeshInstance3D.MeshInstance3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Surface_Override_Material_Count_Bind, "MeshInstance3D", "get_surface_override_material_count",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Surface_Override_Material_Count;

   Set_Surface_Override_Material_Bind : Runtime.Method_Cache;

   procedure Set_Surface_Override_Material
     (Self           : Godot.MeshInstance3D.MeshInstance3D;
      Surface        : Integer;
      Material_Value : Godot.Material.Material'Class) is
      Surface_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface);
      Material_Value_Argument : aliased constant System.Address := Godot.Handle (Material_Value);
   begin
      Runtime.Call (Set_Surface_Override_Material_Bind, "MeshInstance3D", "set_surface_override_material", 3671737478,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Argument'Address, Material_Value_Argument'Address],
         System.Null_Address);
   end Set_Surface_Override_Material;

   Get_Surface_Override_Material_Bind : Runtime.Method_Cache;

   function Get_Surface_Override_Material
     (Self    : Godot.MeshInstance3D.MeshInstance3D;
      Surface : Integer) return Godot.Material.Material'Class is
      Surface_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Surface_Override_Material_Bind, "MeshInstance3D", "get_surface_override_material", 2897466400,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Argument'Address], Result'Address);
      return Godot.Material.Material'Class (Runtime.Wrap (Result, Godot.Material.Material'Tag, Owned => True));
   end Get_Surface_Override_Material;

   Get_Active_Material_Bind : Runtime.Method_Cache;

   function Get_Active_Material
     (Self    : Godot.MeshInstance3D.MeshInstance3D;
      Surface : Integer) return Godot.Material.Material'Class is
      Surface_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Active_Material_Bind, "MeshInstance3D", "get_active_material", 2897466400,
         Runtime.Not_Null (Godot.Handle (Self)), [Surface_Argument'Address], Result'Address);
      return Godot.Material.Material'Class (Runtime.Wrap (Result, Godot.Material.Material'Tag, Owned => True));
   end Get_Active_Material;

   Create_Trimesh_Collision_Bind : Runtime.Method_Cache;

   procedure Create_Trimesh_Collision (Self : Godot.MeshInstance3D.MeshInstance3D) is
   begin
      Runtime.Call (Create_Trimesh_Collision_Bind, "MeshInstance3D", "create_trimesh_collision", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Create_Trimesh_Collision;

   Create_Convex_Collision_Bind : Runtime.Method_Cache;

   procedure Create_Convex_Collision
     (Self     : Godot.MeshInstance3D.MeshInstance3D;
      Clean    : Boolean := True;
      Simplify : Boolean := False) is
      Clean_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Clean);
      Simplify_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Simplify);
   begin
      Runtime.Call (Create_Convex_Collision_Bind, "MeshInstance3D", "create_convex_collision", 2751962654,
         Runtime.Not_Null (Godot.Handle (Self)), [Clean_Argument'Address, Simplify_Argument'Address],
         System.Null_Address);
   end Create_Convex_Collision;

   Create_Multiple_Convex_Collisions_Bind : Runtime.Method_Cache;

   procedure Create_Multiple_Convex_Collisions
     (Self     : Godot.MeshInstance3D.MeshInstance3D;
      Settings : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings'Class) is
      Settings_Argument : aliased constant System.Address := Godot.Handle (Settings);
   begin
      Runtime.Call (Create_Multiple_Convex_Collisions_Bind, "MeshInstance3D", "create_multiple_convex_collisions",
         628789669, Runtime.Not_Null (Godot.Handle (Self)), [Settings_Argument'Address], System.Null_Address);
   end Create_Multiple_Convex_Collisions;

   procedure Create_Multiple_Convex_Collisions (Self : Godot.MeshInstance3D.MeshInstance3D) is
      Settings_Argument : aliased constant System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Multiple_Convex_Collisions_Bind, "MeshInstance3D", "create_multiple_convex_collisions",
         628789669, Runtime.Not_Null (Godot.Handle (Self)), [Settings_Argument'Address], System.Null_Address);
   end Create_Multiple_Convex_Collisions;

   Get_Blend_Shape_Count_Bind : Runtime.Method_Cache;

   function Get_Blend_Shape_Count (Self : Godot.MeshInstance3D.MeshInstance3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Blend_Shape_Count_Bind, "MeshInstance3D", "get_blend_shape_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Blend_Shape_Count;

   Find_Blend_Shape_By_Name_Bind : Runtime.Method_Cache;

   function Find_Blend_Shape_By_Name
     (Self : Godot.MeshInstance3D.MeshInstance3D;
      Name : Godot.StringName) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Find_Blend_Shape_By_Name_Bind, "MeshInstance3D", "find_blend_shape_by_name", 4150868206,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Find_Blend_Shape_By_Name;

   Get_Blend_Shape_Value_Bind : Runtime.Method_Cache;

   function Get_Blend_Shape_Value
     (Self            : Godot.MeshInstance3D.MeshInstance3D;
      Blend_Shape_Idx : Integer) return Float is
      Blend_Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Blend_Shape_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Blend_Shape_Value_Bind, "MeshInstance3D", "get_blend_shape_value", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Blend_Shape_Idx_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Blend_Shape_Value;

   Set_Blend_Shape_Value_Bind : Runtime.Method_Cache;

   procedure Set_Blend_Shape_Value
     (Self            : Godot.MeshInstance3D.MeshInstance3D;
      Blend_Shape_Idx : Integer;
      Value           : Float) is
      Blend_Shape_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Blend_Shape_Idx);
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Set_Blend_Shape_Value_Bind, "MeshInstance3D", "set_blend_shape_value", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Blend_Shape_Idx_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Set_Blend_Shape_Value;

   Create_Debug_Tangents_Bind : Runtime.Method_Cache;

   procedure Create_Debug_Tangents (Self : Godot.MeshInstance3D.MeshInstance3D) is
   begin
      Runtime.Call (Create_Debug_Tangents_Bind, "MeshInstance3D", "create_debug_tangents", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Create_Debug_Tangents;

   Bake_Mesh_From_Current_Blend_Shape_Mix_Bind : Runtime.Method_Cache;

   function Bake_Mesh_From_Current_Blend_Shape_Mix
     (Self     : Godot.MeshInstance3D.MeshInstance3D;
      Existing : Godot.ArrayMesh.ArrayMesh'Class) return Godot.ArrayMesh.ArrayMesh'Class is
      Existing_Argument : aliased constant System.Address := Godot.Handle (Existing);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Bake_Mesh_From_Current_Blend_Shape_Mix_Bind, "MeshInstance3D",
         "bake_mesh_from_current_blend_shape_mix", 1457573577, Runtime.Not_Null (Godot.Handle (Self)),
         [Existing_Argument'Address], Result'Address);
      return Godot.ArrayMesh.ArrayMesh'Class (Runtime.Wrap (Result, Godot.ArrayMesh.ArrayMesh'Tag, Owned => True));
   end Bake_Mesh_From_Current_Blend_Shape_Mix;

   function Bake_Mesh_From_Current_Blend_Shape_Mix
     (Self : Godot.MeshInstance3D.MeshInstance3D) return Godot.ArrayMesh.ArrayMesh'Class is
      Existing_Argument : aliased constant System.Address := System.Null_Address;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Bake_Mesh_From_Current_Blend_Shape_Mix_Bind, "MeshInstance3D",
         "bake_mesh_from_current_blend_shape_mix", 1457573577, Runtime.Not_Null (Godot.Handle (Self)),
         [Existing_Argument'Address], Result'Address);
      return Godot.ArrayMesh.ArrayMesh'Class (Runtime.Wrap (Result, Godot.ArrayMesh.ArrayMesh'Tag, Owned => True));
   end Bake_Mesh_From_Current_Blend_Shape_Mix;

   Bake_Mesh_From_Current_Skeleton_Pose_Bind : Runtime.Method_Cache;

   function Bake_Mesh_From_Current_Skeleton_Pose
     (Self     : Godot.MeshInstance3D.MeshInstance3D;
      Existing : Godot.ArrayMesh.ArrayMesh'Class) return Godot.ArrayMesh.ArrayMesh'Class is
      Existing_Argument : aliased constant System.Address := Godot.Handle (Existing);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Bake_Mesh_From_Current_Skeleton_Pose_Bind, "MeshInstance3D",
         "bake_mesh_from_current_skeleton_pose", 1457573577, Runtime.Not_Null (Godot.Handle (Self)),
         [Existing_Argument'Address], Result'Address);
      return Godot.ArrayMesh.ArrayMesh'Class (Runtime.Wrap (Result, Godot.ArrayMesh.ArrayMesh'Tag, Owned => True));
   end Bake_Mesh_From_Current_Skeleton_Pose;

   function Bake_Mesh_From_Current_Skeleton_Pose
     (Self : Godot.MeshInstance3D.MeshInstance3D) return Godot.ArrayMesh.ArrayMesh'Class is
      Existing_Argument : aliased constant System.Address := System.Null_Address;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Bake_Mesh_From_Current_Skeleton_Pose_Bind, "MeshInstance3D",
         "bake_mesh_from_current_skeleton_pose", 1457573577, Runtime.Not_Null (Godot.Handle (Self)),
         [Existing_Argument'Address], Result'Address);
      return Godot.ArrayMesh.ArrayMesh'Class (Runtime.Wrap (Result, Godot.ArrayMesh.ArrayMesh'Tag, Owned => True));
   end Bake_Mesh_From_Current_Skeleton_Pose;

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

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Aabb_Callback :
        access function
          (Self : in out Extended)
          return Godot.AABB := Get_Aabb;
      procedure Get_Aabb_Thunk
        is new Godot.Virtuals.VisualInstance3D.Get_Aabb
          (Extended, Get_Aabb_Callback);
      Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.Node.Process
          (Extended, Process_Callback);
      Physics_Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.Node.Physics_Process
          (Extended, Physics_Process_Callback);
      Enter_Tree_Callback :
        access procedure
          (Self : in out Extended) := Enter_Tree;
      procedure Enter_Tree_Thunk
        is new Godot.Virtuals.Node.Enter_Tree
          (Extended, Enter_Tree_Callback);
      Exit_Tree_Callback :
        access procedure
          (Self : in out Extended) := Exit_Tree;
      procedure Exit_Tree_Thunk
        is new Godot.Virtuals.Node.Exit_Tree
          (Extended, Exit_Tree_Callback);
      Ready_Callback :
        access procedure
          (Self : in out Extended) := Ready;
      procedure Ready_Thunk
        is new Godot.Virtuals.Node.Ready
          (Extended, Ready_Callback);
      Get_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Configuration_Warnings;
      procedure Get_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Configuration_Warnings
          (Extended, Get_Configuration_Warnings_Callback);
      Get_Accessibility_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Accessibility_Configuration_Warnings;
      procedure Get_Accessibility_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Accessibility_Configuration_Warnings
          (Extended, Get_Accessibility_Configuration_Warnings_Callback);
      Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Input;
      procedure Input_Thunk
        is new Godot.Virtuals.Node.Input
          (Extended, Input_Callback);
      Shortcut_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Shortcut_Input;
      procedure Shortcut_Input_Thunk
        is new Godot.Virtuals.Node.Shortcut_Input
          (Extended, Shortcut_Input_Callback);
      Unhandled_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Input;
      procedure Unhandled_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Input
          (Extended, Unhandled_Input_Callback);
      Unhandled_Key_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Key_Input;
      procedure Unhandled_Key_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Key_Input
          (Extended, Unhandled_Key_Input_Callback);
      Get_Focused_Accessibility_Element_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Focused_Accessibility_Element;
      procedure Get_Focused_Accessibility_Element_Thunk
        is new Godot.Virtuals.Node.Get_Focused_Accessibility_Element
          (Extended, Get_Focused_Accessibility_Element_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "MeshInstance3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Aabb /= null then
            Registry.Add_Virtual (Class, "_get_aabb", Get_Aabb_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Registry.Add_Virtual (Class, "_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Enter_Tree /= null then
            Registry.Add_Virtual (Class, "_enter_tree", Enter_Tree_Thunk'Unrestricted_Access);
         end if;
         if Exit_Tree /= null then
            Registry.Add_Virtual (Class, "_exit_tree", Exit_Tree_Thunk'Unrestricted_Access);
         end if;
         if Ready /= null then
            Registry.Add_Virtual (Class, "_ready", Ready_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_configuration_warnings",
              Get_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_configuration_warnings",
              Get_Accessibility_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Input /= null then
            Registry.Add_Virtual (Class, "_input", Input_Thunk'Unrestricted_Access);
         end if;
         if Shortcut_Input /= null then
            Registry.Add_Virtual (Class, "_shortcut_input", Shortcut_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_input", Unhandled_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Key_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_key_input", Unhandled_Key_Input_Thunk'Unrestricted_Access);
         end if;
         if Get_Focused_Accessibility_Element /= null then
            Registry.Add_Virtual (Class, "_get_focused_accessibility_element",
              Get_Focused_Accessibility_Element_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True, Result => Result);
      end Add_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("MeshInstance3D", Godot.MeshInstance3D.MeshInstance3D'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.MeshInstance3D;
