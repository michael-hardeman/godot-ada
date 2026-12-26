--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Mesh;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.NavigationMeshSourceGeometryData3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return NavigationMeshSourceGeometryData3D'Class is
   begin
      return NavigationMeshSourceGeometryData3D'Class (Runtime.Construct_Object ("NavigationMeshSourceGeometryData3D",
        NavigationMeshSourceGeometryData3D'Tag));
   end Create;

   Set_Vertices_Bind : Runtime.Method_Cache;

   procedure Set_Vertices
     (Self     : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Vertices : Godot.PackedFloat32Array) is
   begin
      Runtime.Call (Set_Vertices_Bind, "NavigationMeshSourceGeometryData3D", "set_vertices", 2899603908,
         Runtime.Not_Null (Godot.Handle (Self)), [Vertices.Value.Native'Address], System.Null_Address);
   end Set_Vertices;

   Get_Vertices_Bind : Runtime.Method_Cache;

   function Get_Vertices
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D)
     return Godot.PackedFloat32Array is
      Result : aliased Godot.PackedFloat32Array;
   begin
      Runtime.Call (Get_Vertices_Bind, "NavigationMeshSourceGeometryData3D", "get_vertices", 675695659,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Vertices;

   Set_Indices_Bind : Runtime.Method_Cache;

   procedure Set_Indices
     (Self    : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Indices : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Indices_Bind, "NavigationMeshSourceGeometryData3D", "set_indices", 3614634198,
         Runtime.Not_Null (Godot.Handle (Self)), [Indices.Value.Native'Address], System.Null_Address);
   end Set_Indices;

   Get_Indices_Bind : Runtime.Method_Cache;

   function Get_Indices
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D)
     return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Indices_Bind, "NavigationMeshSourceGeometryData3D", "get_indices", 1930428628,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Indices;

   Append_Arrays_Bind : Runtime.Method_Cache;

   procedure Append_Arrays
     (Self     : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Vertices : Godot.PackedFloat32Array;
      Indices  : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Append_Arrays_Bind, "NavigationMeshSourceGeometryData3D", "append_arrays", 3117535015,
         Runtime.Not_Null (Godot.Handle (Self)), [Vertices.Value.Native'Address, Indices.Value.Native'Address],
         System.Null_Address);
   end Append_Arrays;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D) is
   begin
      Runtime.Call (Clear_Bind, "NavigationMeshSourceGeometryData3D", "clear", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Has_Data_Bind : Runtime.Method_Cache;

   function Has_Data
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Data_Bind, "NavigationMeshSourceGeometryData3D", "has_data", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Data;

   Add_Mesh_Bind : Runtime.Method_Cache;

   procedure Add_Mesh
     (Self       : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Mesh_Value : Godot.Mesh.Mesh'Class;
      Xform      : Godot.Transform3D) is
      Mesh_Value_Argument : aliased constant System.Address := Godot.Handle (Mesh_Value);
      Xform_Argument : aliased constant Godot.Transform3D := Xform;
   begin
      Runtime.Call (Add_Mesh_Bind, "NavigationMeshSourceGeometryData3D", "add_mesh", 975462459,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Value_Argument'Address, Xform_Argument'Address],
         System.Null_Address);
   end Add_Mesh;

   Add_Mesh_Array_Bind : Runtime.Method_Cache;

   procedure Add_Mesh_Array
     (Self       : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Mesh_Array : Godot.GArray;
      Xform      : Godot.Transform3D) is
      Xform_Argument : aliased constant Godot.Transform3D := Xform;
   begin
      Runtime.Call (Add_Mesh_Array_Bind, "NavigationMeshSourceGeometryData3D", "add_mesh_array", 4235710913,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Array.Value.Native'Address, Xform_Argument'Address],
         System.Null_Address);
   end Add_Mesh_Array;

   Add_Faces_Bind : Runtime.Method_Cache;

   procedure Add_Faces
     (Self  : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Faces : Godot.PackedVector3Array;
      Xform : Godot.Transform3D) is
      Xform_Argument : aliased constant Godot.Transform3D := Xform;
   begin
      Runtime.Call (Add_Faces_Bind, "NavigationMeshSourceGeometryData3D", "add_faces", 1440358797,
         Runtime.Not_Null (Godot.Handle (Self)), [Faces.Value.Native'Address, Xform_Argument'Address],
         System.Null_Address);
   end Add_Faces;

   Merge_Bind : Runtime.Method_Cache;

   procedure Merge
     (Self           : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Other_Geometry : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class) is
      Other_Geometry_Argument : aliased constant System.Address := Godot.Handle (Other_Geometry);
   begin
      Runtime.Call (Merge_Bind, "NavigationMeshSourceGeometryData3D", "merge", 655828145,
         Runtime.Not_Null (Godot.Handle (Self)), [Other_Geometry_Argument'Address], System.Null_Address);
   end Merge;

   Add_Projected_Obstruction_Bind : Runtime.Method_Cache;

   procedure Add_Projected_Obstruction
     (Self      : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Vertices  : Godot.PackedVector3Array;
      Elevation : Float;
      Height    : Float;
      Carve     : Boolean) is
      Elevation_Argument : aliased constant Long_Float := Long_Float (Elevation);
      Height_Argument : aliased constant Long_Float := Long_Float (Height);
      Carve_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Carve);
   begin
      Runtime.Call (Add_Projected_Obstruction_Bind, "NavigationMeshSourceGeometryData3D", "add_projected_obstruction",
         3351846707, Runtime.Not_Null (Godot.Handle (Self)), [Vertices.Value.Native'Address,
         Elevation_Argument'Address, Height_Argument'Address, Carve_Argument'Address], System.Null_Address);
   end Add_Projected_Obstruction;

   Clear_Projected_Obstructions_Bind : Runtime.Method_Cache;

   procedure Clear_Projected_Obstructions
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D) is
   begin
      Runtime.Call (Clear_Projected_Obstructions_Bind, "NavigationMeshSourceGeometryData3D",
         "clear_projected_obstructions", 3218959716, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Clear_Projected_Obstructions;

   Set_Projected_Obstructions_Bind : Runtime.Method_Cache;

   procedure Set_Projected_Obstructions
     (Self                   : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D;
      Projected_Obstructions : Godot.GArray) is
   begin
      Runtime.Call (Set_Projected_Obstructions_Bind, "NavigationMeshSourceGeometryData3D",
         "set_projected_obstructions", 381264803, Runtime.Not_Null (Godot.Handle (Self)),
         [Projected_Obstructions.Value.Native'Address], System.Null_Address);
   end Set_Projected_Obstructions;

   Get_Projected_Obstructions_Bind : Runtime.Method_Cache;

   function Get_Projected_Obstructions
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Projected_Obstructions_Bind, "NavigationMeshSourceGeometryData3D",
         "get_projected_obstructions", 3995934104, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Projected_Obstructions;

   Get_Bounds_Bind : Runtime.Method_Cache;

   function Get_Bounds
     (Self : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D) return Godot.AABB is
      Result : aliased Godot.AABB;
   begin
      Runtime.Call (Get_Bounds_Bind, "NavigationMeshSourceGeometryData3D", "get_bounds", 1021181044,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Bounds;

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
         Class := Registry.New_Class (Name, "NavigationMeshSourceGeometryData3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("NavigationMeshSourceGeometryData3D",
        Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.NavigationMeshSourceGeometryData3D;
