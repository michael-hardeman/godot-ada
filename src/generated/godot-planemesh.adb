--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Material;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Mesh;
with Godot.Virtuals.PrimitiveMesh;
with Godot.Virtuals.Resource;

package body Godot.PlaneMesh is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PlaneMesh.PlaneMesh do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PlaneMesh'Class is
   begin
      return PlaneMesh'Class (Runtime.Construct_Object ("PlaneMesh", PlaneMesh'Tag));
   end Create;

   Set_Size_Bind : Runtime.Method_Cache;

   procedure Set_Size (Self : Godot.PlaneMesh.PlaneMesh; Size : Godot.Vector2) is
      Size_Argument : aliased constant Godot.Vector2 := Size;
   begin
      Runtime.Call (Set_Size_Bind, "PlaneMesh", "set_size", 743155724, Runtime.Not_Null (Godot.Handle (Self)),
         [Size_Argument'Address], System.Null_Address);
   end Set_Size;

   Get_Size_Bind : Runtime.Method_Cache;

   function Get_Size (Self : Godot.PlaneMesh.PlaneMesh) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Size_Bind, "PlaneMesh", "get_size", 3341600327, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Size;

   Set_Subdivide_Width_Bind : Runtime.Method_Cache;

   procedure Set_Subdivide_Width (Self : Godot.PlaneMesh.PlaneMesh; Subdivide : Integer) is
      Subdivide_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Subdivide);
   begin
      Runtime.Call (Set_Subdivide_Width_Bind, "PlaneMesh", "set_subdivide_width", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Subdivide_Argument'Address], System.Null_Address);
   end Set_Subdivide_Width;

   Get_Subdivide_Width_Bind : Runtime.Method_Cache;

   function Get_Subdivide_Width (Self : Godot.PlaneMesh.PlaneMesh) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Subdivide_Width_Bind, "PlaneMesh", "get_subdivide_width", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Subdivide_Width;

   Set_Subdivide_Depth_Bind : Runtime.Method_Cache;

   procedure Set_Subdivide_Depth (Self : Godot.PlaneMesh.PlaneMesh; Subdivide : Integer) is
      Subdivide_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Subdivide);
   begin
      Runtime.Call (Set_Subdivide_Depth_Bind, "PlaneMesh", "set_subdivide_depth", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Subdivide_Argument'Address], System.Null_Address);
   end Set_Subdivide_Depth;

   Get_Subdivide_Depth_Bind : Runtime.Method_Cache;

   function Get_Subdivide_Depth (Self : Godot.PlaneMesh.PlaneMesh) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Subdivide_Depth_Bind, "PlaneMesh", "get_subdivide_depth", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Subdivide_Depth;

   Set_Center_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Center_Offset (Self : Godot.PlaneMesh.PlaneMesh; Offset : Godot.Vector3) is
      Offset_Argument : aliased constant Godot.Vector3 := Offset;
   begin
      Runtime.Call (Set_Center_Offset_Bind, "PlaneMesh", "set_center_offset", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Offset_Argument'Address], System.Null_Address);
   end Set_Center_Offset;

   Get_Center_Offset_Bind : Runtime.Method_Cache;

   function Get_Center_Offset (Self : Godot.PlaneMesh.PlaneMesh) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Center_Offset_Bind, "PlaneMesh", "get_center_offset", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Center_Offset;

   Set_Orientation_Bind : Runtime.Method_Cache;

   procedure Set_Orientation (Self : Godot.PlaneMesh.PlaneMesh; Orientation_Value : Godot.PlaneMesh.Orientation) is
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.PlaneMesh.Orientation'Enum_Rep (Orientation_Value);
   begin
      Runtime.Call (Set_Orientation_Bind, "PlaneMesh", "set_orientation", 2751399687,
         Runtime.Not_Null (Godot.Handle (Self)), [Orientation_Value_Argument'Address], System.Null_Address);
   end Set_Orientation;

   Get_Orientation_Bind : Runtime.Method_Cache;

   function Get_Orientation (Self : Godot.PlaneMesh.PlaneMesh) return Godot.PlaneMesh.Orientation is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Orientation_Bind, "PlaneMesh", "get_orientation", 3227599250,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.PlaneMesh.Orientation'Enum_Val (Result);
   end Get_Orientation;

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
      Create_Mesh_Array_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Create_Mesh_Array;
      procedure Create_Mesh_Array_Thunk
        is new Godot.Virtuals.PrimitiveMesh.Create_Mesh_Array
          (Extended, Create_Mesh_Array_Callback);
      Get_Surface_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Surface_Count;
      procedure Get_Surface_Count_Thunk
        is new Godot.Virtuals.Mesh.Get_Surface_Count
          (Extended, Get_Surface_Count_Callback);
      Surface_Get_Array_Len_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := Surface_Get_Array_Len;
      procedure Surface_Get_Array_Len_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Array_Len
          (Extended, Surface_Get_Array_Len_Callback);
      Surface_Get_Array_Index_Len_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := Surface_Get_Array_Index_Len;
      procedure Surface_Get_Array_Index_Len_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Array_Index_Len
          (Extended, Surface_Get_Array_Index_Len_Callback);
      Surface_Get_Arrays_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GArray := Surface_Get_Arrays;
      procedure Surface_Get_Arrays_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Arrays
          (Extended, Surface_Get_Arrays_Callback);
      Surface_Get_Blend_Shape_Arrays_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GArray := Surface_Get_Blend_Shape_Arrays;
      procedure Surface_Get_Blend_Shape_Arrays_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Blend_Shape_Arrays
          (Extended, Surface_Get_Blend_Shape_Arrays_Callback);
      Surface_Get_Lods_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.Dictionary := Surface_Get_Lods;
      procedure Surface_Get_Lods_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Lods
          (Extended, Surface_Get_Lods_Callback);
      Surface_Get_Format_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_32 := Surface_Get_Format;
      procedure Surface_Get_Format_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Format
          (Extended, Surface_Get_Format_Callback);
      Surface_Get_Primitive_Type_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_32 := Surface_Get_Primitive_Type;
      procedure Surface_Get_Primitive_Type_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Primitive_Type
          (Extended, Surface_Get_Primitive_Type_Callback);
      Surface_Set_Material_Callback :
        access procedure
          (Self           : in out Extended;
           Index          : Integer;
           Material_Value : Godot.Material.Material'Class) := Surface_Set_Material;
      procedure Surface_Set_Material_Thunk
        is new Godot.Virtuals.Mesh.Surface_Set_Material
          (Extended, Surface_Set_Material_Callback);
      Surface_Get_Material_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.Material.Material'Class := Surface_Get_Material;
      procedure Surface_Get_Material_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Material
          (Extended, Surface_Get_Material_Callback);
      Get_Blend_Shape_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Blend_Shape_Count;
      procedure Get_Blend_Shape_Count_Thunk
        is new Godot.Virtuals.Mesh.Get_Blend_Shape_Count
          (Extended, Get_Blend_Shape_Count_Callback);
      Get_Blend_Shape_Name_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.StringName := Get_Blend_Shape_Name;
      procedure Get_Blend_Shape_Name_Thunk
        is new Godot.Virtuals.Mesh.Get_Blend_Shape_Name
          (Extended, Get_Blend_Shape_Name_Callback);
      Set_Blend_Shape_Name_Callback :
        access procedure
          (Self  : in out Extended;
           Index : Integer;
           Name  : Godot.StringName) := Set_Blend_Shape_Name;
      procedure Set_Blend_Shape_Name_Thunk
        is new Godot.Virtuals.Mesh.Set_Blend_Shape_Name
          (Extended, Set_Blend_Shape_Name_Callback);
      Get_Aabb_Callback :
        access function
          (Self : in out Extended)
          return Godot.AABB := Get_Aabb;
      procedure Get_Aabb_Thunk
        is new Godot.Virtuals.Mesh.Get_Aabb
          (Extended, Get_Aabb_Callback);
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
         Class := Registry.New_Class (Name, "PlaneMesh", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Create_Mesh_Array /= null then
            Registry.Add_Virtual (Class, "_create_mesh_array", Create_Mesh_Array_Thunk'Unrestricted_Access);
         end if;
         if Get_Surface_Count /= null then
            Registry.Add_Virtual (Class, "_get_surface_count", Get_Surface_Count_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Array_Len /= null then
            Registry.Add_Virtual (Class, "_surface_get_array_len", Surface_Get_Array_Len_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Array_Index_Len /= null then
            Registry.Add_Virtual (Class, "_surface_get_array_index_len",
              Surface_Get_Array_Index_Len_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Arrays /= null then
            Registry.Add_Virtual (Class, "_surface_get_arrays", Surface_Get_Arrays_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Blend_Shape_Arrays /= null then
            Registry.Add_Virtual (Class, "_surface_get_blend_shape_arrays",
              Surface_Get_Blend_Shape_Arrays_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Lods /= null then
            Registry.Add_Virtual (Class, "_surface_get_lods", Surface_Get_Lods_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Format /= null then
            Registry.Add_Virtual (Class, "_surface_get_format", Surface_Get_Format_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Primitive_Type /= null then
            Registry.Add_Virtual (Class, "_surface_get_primitive_type",
              Surface_Get_Primitive_Type_Thunk'Unrestricted_Access);
         end if;
         if Surface_Set_Material /= null then
            Registry.Add_Virtual (Class, "_surface_set_material", Surface_Set_Material_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Material /= null then
            Registry.Add_Virtual (Class, "_surface_get_material", Surface_Get_Material_Thunk'Unrestricted_Access);
         end if;
         if Get_Blend_Shape_Count /= null then
            Registry.Add_Virtual (Class, "_get_blend_shape_count", Get_Blend_Shape_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Blend_Shape_Name /= null then
            Registry.Add_Virtual (Class, "_get_blend_shape_name", Get_Blend_Shape_Name_Thunk'Unrestricted_Access);
         end if;
         if Set_Blend_Shape_Name /= null then
            Registry.Add_Virtual (Class, "_set_blend_shape_name", Set_Blend_Shape_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Aabb /= null then
            Registry.Add_Virtual (Class, "_get_aabb", Get_Aabb_Thunk'Unrestricted_Access);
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
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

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

      package body Typed_Property is

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
         begin
            Add_Property
              (Property, Kind, Get_Thunk'Unrestricted_Access, Set_Thunk'Unrestricted_Access, Hint, Hint_String,
               Usage);
         end Add;

      end Typed_Property;

      package body Function_0 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Call (Self));
         end Thunk;

         procedure Add (Method_Name : Standard.String) is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS, Result => Result_Kind);
         end Add;

      end Function_0;

      package body Function_1 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Call (Self, From_Variant (Arguments (Arguments'First + 0))));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1)], Result => Result_Kind);
         end Add;

      end Function_1;

      package body Function_2 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1))));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1), (+Name_2, Kind_2)],
              Result => Result_Kind);
         end Add;

      end Function_2;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add (Method_Name : Standard.String) is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add;

      end Procedure_0;

      package body Procedure_1 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1)]);
         end Add;

      end Procedure_1;

      package body Procedure_2 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1), (+Name_2, Kind_2)]);
         end Add;

      end Procedure_2;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PlaneMesh", Godot.PlaneMesh.PlaneMesh'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.PlaneMesh;
