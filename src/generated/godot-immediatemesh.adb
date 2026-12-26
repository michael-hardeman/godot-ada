--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Material;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Mesh;
with Godot.Virtuals.Resource;

package body Godot.ImmediateMesh is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ImmediateMesh.ImmediateMesh do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ImmediateMesh'Class is
   begin
      return ImmediateMesh'Class (Runtime.Construct_Object ("ImmediateMesh", ImmediateMesh'Tag));
   end Create;

   Surface_Begin_Bind : Runtime.Method_Cache;

   procedure Surface_Begin
     (Self           : Godot.ImmediateMesh.ImmediateMesh;
      Primitive      : Godot.Mesh.PrimitiveType;
      Material_Value : Godot.Material.Material'Class) is
      Primitive_Argument : aliased constant Interfaces.Integer_64 := Godot.Mesh.PrimitiveType'Enum_Rep (Primitive);
      Material_Value_Argument : aliased constant System.Address := Godot.Handle (Material_Value);
   begin
      Runtime.Call (Surface_Begin_Bind, "ImmediateMesh", "surface_begin", 2794442543,
         Runtime.Not_Null (Godot.Handle (Self)), [Primitive_Argument'Address, Material_Value_Argument'Address],
         System.Null_Address);
   end Surface_Begin;

   procedure Surface_Begin (Self : Godot.ImmediateMesh.ImmediateMesh; Primitive : Godot.Mesh.PrimitiveType) is
      Primitive_Argument : aliased constant Interfaces.Integer_64 := Godot.Mesh.PrimitiveType'Enum_Rep (Primitive);
      Material_Value_Argument : aliased constant System.Address := System.Null_Address;
   begin
      Runtime.Call (Surface_Begin_Bind, "ImmediateMesh", "surface_begin", 2794442543,
         Runtime.Not_Null (Godot.Handle (Self)), [Primitive_Argument'Address, Material_Value_Argument'Address],
         System.Null_Address);
   end Surface_Begin;

   Surface_Set_Color_Bind : Runtime.Method_Cache;

   procedure Surface_Set_Color (Self : Godot.ImmediateMesh.ImmediateMesh; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Surface_Set_Color_Bind, "ImmediateMesh", "surface_set_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Surface_Set_Color;

   Surface_Set_Normal_Bind : Runtime.Method_Cache;

   procedure Surface_Set_Normal (Self : Godot.ImmediateMesh.ImmediateMesh; Normal : Godot.Vector3) is
      Normal_Argument : aliased constant Godot.Vector3 := Normal;
   begin
      Runtime.Call (Surface_Set_Normal_Bind, "ImmediateMesh", "surface_set_normal", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Normal_Argument'Address], System.Null_Address);
   end Surface_Set_Normal;

   Surface_Set_Tangent_Bind : Runtime.Method_Cache;

   procedure Surface_Set_Tangent (Self : Godot.ImmediateMesh.ImmediateMesh; Tangent : Godot.Plane) is
      Tangent_Argument : aliased constant Godot.Plane := Tangent;
   begin
      Runtime.Call (Surface_Set_Tangent_Bind, "ImmediateMesh", "surface_set_tangent", 3505987427,
         Runtime.Not_Null (Godot.Handle (Self)), [Tangent_Argument'Address], System.Null_Address);
   end Surface_Set_Tangent;

   Surface_Set_Uv_Bind : Runtime.Method_Cache;

   procedure Surface_Set_Uv (Self : Godot.ImmediateMesh.ImmediateMesh; Uv : Godot.Vector2) is
      Uv_Argument : aliased constant Godot.Vector2 := Uv;
   begin
      Runtime.Call (Surface_Set_Uv_Bind, "ImmediateMesh", "surface_set_uv", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Uv_Argument'Address], System.Null_Address);
   end Surface_Set_Uv;

   Surface_Set_Uv_2_Bind : Runtime.Method_Cache;

   procedure Surface_Set_Uv_2 (Self : Godot.ImmediateMesh.ImmediateMesh; Uv_2 : Godot.Vector2) is
      Uv_2_Argument : aliased constant Godot.Vector2 := Uv_2;
   begin
      Runtime.Call (Surface_Set_Uv_2_Bind, "ImmediateMesh", "surface_set_uv2", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Uv_2_Argument'Address], System.Null_Address);
   end Surface_Set_Uv_2;

   Surface_Add_Vertex_Bind : Runtime.Method_Cache;

   procedure Surface_Add_Vertex (Self : Godot.ImmediateMesh.ImmediateMesh; Vertex : Godot.Vector3) is
      Vertex_Argument : aliased constant Godot.Vector3 := Vertex;
   begin
      Runtime.Call (Surface_Add_Vertex_Bind, "ImmediateMesh", "surface_add_vertex", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Vertex_Argument'Address], System.Null_Address);
   end Surface_Add_Vertex;

   Surface_Add_Vertex_2d_Bind : Runtime.Method_Cache;

   procedure Surface_Add_Vertex_2d (Self : Godot.ImmediateMesh.ImmediateMesh; Vertex : Godot.Vector2) is
      Vertex_Argument : aliased constant Godot.Vector2 := Vertex;
   begin
      Runtime.Call (Surface_Add_Vertex_2d_Bind, "ImmediateMesh", "surface_add_vertex_2d", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Vertex_Argument'Address], System.Null_Address);
   end Surface_Add_Vertex_2d;

   Surface_End_Bind : Runtime.Method_Cache;

   procedure Surface_End (Self : Godot.ImmediateMesh.ImmediateMesh) is
   begin
      Runtime.Call (Surface_End_Bind, "ImmediateMesh", "surface_end", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Surface_End;

   Clear_Surfaces_Bind : Runtime.Method_Cache;

   procedure Clear_Surfaces (Self : Godot.ImmediateMesh.ImmediateMesh) is
   begin
      Runtime.Call (Clear_Surfaces_Bind, "ImmediateMesh", "clear_surfaces", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Surfaces;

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
         Class := Registry.New_Class (Name, "ImmediateMesh", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("ImmediateMesh", Godot.ImmediateMesh.ImmediateMesh'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.ImmediateMesh;
