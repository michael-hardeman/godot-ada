--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CollisionObject3D;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.GLTFPhysicsBody is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GLTFPhysicsBody.GLTFPhysicsBody do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GLTFPhysicsBody'Class is
   begin
      return GLTFPhysicsBody'Class (Runtime.Construct_Object ("GLTFPhysicsBody", GLTFPhysicsBody'Tag));
   end Create;

   From_Node_Bind : Runtime.Method_Cache;

   function From_Node
     (Body_Node : Godot.CollisionObject3D.CollisionObject3D'Class) return Godot.GLTFPhysicsBody.GLTFPhysicsBody'Class is
      Body_Node_Argument : aliased constant System.Address := Godot.Handle (Body_Node);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (From_Node_Bind, "GLTFPhysicsBody", "from_node", 420544174, System.Null_Address,
         [Body_Node_Argument'Address], Result'Address);
      return Godot.GLTFPhysicsBody.GLTFPhysicsBody'Class (Runtime.Wrap (Result,
         Godot.GLTFPhysicsBody.GLTFPhysicsBody'Tag, Owned => True));
   end From_Node;

   To_Node_Bind : Runtime.Method_Cache;

   function To_Node
     (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.CollisionObject3D.CollisionObject3D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (To_Node_Bind, "GLTFPhysicsBody", "to_node", 3224013656, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CollisionObject3D.CollisionObject3D'Class (Runtime.Wrap (Result,
         Godot.CollisionObject3D.CollisionObject3D'Tag, Owned => False));
   end To_Node;

   From_Dictionary_Bind : Runtime.Method_Cache;

   function From_Dictionary (Dictionary_Value : Godot.Dictionary) return Godot.GLTFPhysicsBody.GLTFPhysicsBody'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (From_Dictionary_Bind, "GLTFPhysicsBody", "from_dictionary", 1177544336, System.Null_Address,
         [Dictionary_Value.Value.Native'Address], Result'Address);
      return Godot.GLTFPhysicsBody.GLTFPhysicsBody'Class (Runtime.Wrap (Result,
         Godot.GLTFPhysicsBody.GLTFPhysicsBody'Tag, Owned => True));
   end From_Dictionary;

   To_Dictionary_Bind : Runtime.Method_Cache;

   function To_Dictionary (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (To_Dictionary_Bind, "GLTFPhysicsBody", "to_dictionary", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Dictionary;

   Get_Body_Type_Bind : Runtime.Method_Cache;

   function Get_Body_Type (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Body_Type_Bind, "GLTFPhysicsBody", "get_body_type", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Body_Type;

   Set_Body_Type_Bind : Runtime.Method_Cache;

   procedure Set_Body_Type (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody; Body_Type : Godot.GString) is
   begin
      Runtime.Call (Set_Body_Type_Bind, "GLTFPhysicsBody", "set_body_type", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Body_Type.Value.Native'Address], System.Null_Address);
   end Set_Body_Type;

   Get_Mass_Bind : Runtime.Method_Cache;

   function Get_Mass (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Mass_Bind, "GLTFPhysicsBody", "get_mass", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Mass;

   Set_Mass_Bind : Runtime.Method_Cache;

   procedure Set_Mass (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody; Mass : Float) is
      Mass_Argument : aliased constant Long_Float := Long_Float (Mass);
   begin
      Runtime.Call (Set_Mass_Bind, "GLTFPhysicsBody", "set_mass", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Mass_Argument'Address], System.Null_Address);
   end Set_Mass;

   Get_Linear_Velocity_Bind : Runtime.Method_Cache;

   function Get_Linear_Velocity (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Linear_Velocity_Bind, "GLTFPhysicsBody", "get_linear_velocity", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Linear_Velocity;

   Set_Linear_Velocity_Bind : Runtime.Method_Cache;

   procedure Set_Linear_Velocity (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody; Linear_Velocity : Godot.Vector3) is
      Linear_Velocity_Argument : aliased constant Godot.Vector3 := Linear_Velocity;
   begin
      Runtime.Call (Set_Linear_Velocity_Bind, "GLTFPhysicsBody", "set_linear_velocity", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Linear_Velocity_Argument'Address], System.Null_Address);
   end Set_Linear_Velocity;

   Get_Angular_Velocity_Bind : Runtime.Method_Cache;

   function Get_Angular_Velocity (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Angular_Velocity_Bind, "GLTFPhysicsBody", "get_angular_velocity", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Angular_Velocity;

   Set_Angular_Velocity_Bind : Runtime.Method_Cache;

   procedure Set_Angular_Velocity (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody; Angular_Velocity : Godot.Vector3) is
      Angular_Velocity_Argument : aliased constant Godot.Vector3 := Angular_Velocity;
   begin
      Runtime.Call (Set_Angular_Velocity_Bind, "GLTFPhysicsBody", "set_angular_velocity", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Angular_Velocity_Argument'Address], System.Null_Address);
   end Set_Angular_Velocity;

   Get_Center_Of_Mass_Bind : Runtime.Method_Cache;

   function Get_Center_Of_Mass (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Center_Of_Mass_Bind, "GLTFPhysicsBody", "get_center_of_mass", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Center_Of_Mass;

   Set_Center_Of_Mass_Bind : Runtime.Method_Cache;

   procedure Set_Center_Of_Mass (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody; Center_Of_Mass : Godot.Vector3) is
      Center_Of_Mass_Argument : aliased constant Godot.Vector3 := Center_Of_Mass;
   begin
      Runtime.Call (Set_Center_Of_Mass_Bind, "GLTFPhysicsBody", "set_center_of_mass", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Center_Of_Mass_Argument'Address], System.Null_Address);
   end Set_Center_Of_Mass;

   Get_Inertia_Diagonal_Bind : Runtime.Method_Cache;

   function Get_Inertia_Diagonal (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Inertia_Diagonal_Bind, "GLTFPhysicsBody", "get_inertia_diagonal", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Inertia_Diagonal;

   Set_Inertia_Diagonal_Bind : Runtime.Method_Cache;

   procedure Set_Inertia_Diagonal (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody; Inertia_Diagonal : Godot.Vector3) is
      Inertia_Diagonal_Argument : aliased constant Godot.Vector3 := Inertia_Diagonal;
   begin
      Runtime.Call (Set_Inertia_Diagonal_Bind, "GLTFPhysicsBody", "set_inertia_diagonal", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Inertia_Diagonal_Argument'Address], System.Null_Address);
   end Set_Inertia_Diagonal;

   Get_Inertia_Orientation_Bind : Runtime.Method_Cache;

   function Get_Inertia_Orientation (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.Quaternion is
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call (Get_Inertia_Orientation_Bind, "GLTFPhysicsBody", "get_inertia_orientation", 1222331677,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Inertia_Orientation;

   Set_Inertia_Orientation_Bind : Runtime.Method_Cache;

   procedure Set_Inertia_Orientation
     (Self                : Godot.GLTFPhysicsBody.GLTFPhysicsBody;
      Inertia_Orientation : Godot.Quaternion) is
      Inertia_Orientation_Argument : aliased constant Godot.Quaternion := Inertia_Orientation;
   begin
      Runtime.Call (Set_Inertia_Orientation_Bind, "GLTFPhysicsBody", "set_inertia_orientation", 1727505552,
         Runtime.Not_Null (Godot.Handle (Self)), [Inertia_Orientation_Argument'Address], System.Null_Address);
   end Set_Inertia_Orientation;

   Get_Inertia_Tensor_Bind : Runtime.Method_Cache;

   function Get_Inertia_Tensor (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody) return Godot.Basis is
      Result : aliased Godot.Basis;
   begin
      Runtime.Call (Get_Inertia_Tensor_Bind, "GLTFPhysicsBody", "get_inertia_tensor", 2716978435,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Inertia_Tensor;

   Set_Inertia_Tensor_Bind : Runtime.Method_Cache;

   procedure Set_Inertia_Tensor (Self : Godot.GLTFPhysicsBody.GLTFPhysicsBody; Inertia_Tensor : Godot.Basis) is
      Inertia_Tensor_Argument : aliased constant Godot.Basis := Inertia_Tensor;
   begin
      Runtime.Call (Set_Inertia_Tensor_Bind, "GLTFPhysicsBody", "set_inertia_tensor", 1055510324,
         Runtime.Not_Null (Godot.Handle (Self)), [Inertia_Tensor_Argument'Address], System.Null_Address);
   end Set_Inertia_Tensor;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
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
      Runtime.Register_Class ("GLTFPhysicsBody", Godot.GLTFPhysicsBody.GLTFPhysicsBody'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.GLTFPhysicsBody;
