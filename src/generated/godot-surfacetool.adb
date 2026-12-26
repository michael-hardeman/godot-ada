--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.ArrayMesh;
with Godot.Material;
with Godot.Mesh;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.SurfaceTool is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SurfaceTool.SurfaceTool do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return SurfaceTool'Class is
   begin
      return SurfaceTool'Class (Runtime.Construct_Object ("SurfaceTool", SurfaceTool'Tag));
   end Create;

   Set_Skin_Weight_Count_Bind : Runtime.Method_Cache;

   procedure Set_Skin_Weight_Count (Self : Godot.SurfaceTool.SurfaceTool; Count : Godot.SurfaceTool.SkinWeightCount) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Godot.SurfaceTool.SkinWeightCount'Enum_Rep (Count);
   begin
      Runtime.Call (Set_Skin_Weight_Count_Bind, "SurfaceTool", "set_skin_weight_count", 618679515,
         Runtime.Not_Null (Godot.Handle (Self)), [Count_Argument'Address], System.Null_Address);
   end Set_Skin_Weight_Count;

   Get_Skin_Weight_Count_Bind : Runtime.Method_Cache;

   function Get_Skin_Weight_Count (Self : Godot.SurfaceTool.SurfaceTool) return Godot.SurfaceTool.SkinWeightCount is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Skin_Weight_Count_Bind, "SurfaceTool", "get_skin_weight_count", 1072401130,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.SurfaceTool.SkinWeightCount'Enum_Val (Result);
   end Get_Skin_Weight_Count;

   Set_Custom_Format_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Format
     (Self          : Godot.SurfaceTool.SurfaceTool;
      Channel_Index : Integer;
      Format        : Godot.SurfaceTool.CustomFormat) is
      Channel_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Channel_Index);
      Format_Argument : aliased constant Interfaces.Integer_64 := Godot.SurfaceTool.CustomFormat'Enum_Rep (Format);
   begin
      Runtime.Call (Set_Custom_Format_Bind, "SurfaceTool", "set_custom_format", 4087759856,
         Runtime.Not_Null (Godot.Handle (Self)), [Channel_Index_Argument'Address, Format_Argument'Address],
         System.Null_Address);
   end Set_Custom_Format;

   Get_Custom_Format_Bind : Runtime.Method_Cache;

   function Get_Custom_Format
     (Self          : Godot.SurfaceTool.SurfaceTool;
      Channel_Index : Integer) return Godot.SurfaceTool.CustomFormat is
      Channel_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Channel_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Custom_Format_Bind, "SurfaceTool", "get_custom_format", 839863283,
         Runtime.Not_Null (Godot.Handle (Self)), [Channel_Index_Argument'Address], Result'Address);
      return Godot.SurfaceTool.CustomFormat'Enum_Val (Result);
   end Get_Custom_Format;

   Begin_Value_Bind : Runtime.Method_Cache;

   procedure Begin_Value (Self : Godot.SurfaceTool.SurfaceTool; Primitive : Godot.Mesh.PrimitiveType) is
      Primitive_Argument : aliased constant Interfaces.Integer_64 := Godot.Mesh.PrimitiveType'Enum_Rep (Primitive);
   begin
      Runtime.Call (Begin_Value_Bind, "SurfaceTool", "begin", 2230304113, Runtime.Not_Null (Godot.Handle (Self)),
         [Primitive_Argument'Address], System.Null_Address);
   end Begin_Value;

   Add_Vertex_Bind : Runtime.Method_Cache;

   procedure Add_Vertex (Self : Godot.SurfaceTool.SurfaceTool; Vertex : Godot.Vector3) is
      Vertex_Argument : aliased constant Godot.Vector3 := Vertex;
   begin
      Runtime.Call (Add_Vertex_Bind, "SurfaceTool", "add_vertex", 3460891852, Runtime.Not_Null (Godot.Handle (Self)),
         [Vertex_Argument'Address], System.Null_Address);
   end Add_Vertex;

   Set_Color_Bind : Runtime.Method_Cache;

   procedure Set_Color (Self : Godot.SurfaceTool.SurfaceTool; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Color_Bind, "SurfaceTool", "set_color", 2920490490, Runtime.Not_Null (Godot.Handle (Self)),
         [Color_Value_Argument'Address], System.Null_Address);
   end Set_Color;

   Set_Normal_Bind : Runtime.Method_Cache;

   procedure Set_Normal (Self : Godot.SurfaceTool.SurfaceTool; Normal : Godot.Vector3) is
      Normal_Argument : aliased constant Godot.Vector3 := Normal;
   begin
      Runtime.Call (Set_Normal_Bind, "SurfaceTool", "set_normal", 3460891852, Runtime.Not_Null (Godot.Handle (Self)),
         [Normal_Argument'Address], System.Null_Address);
   end Set_Normal;

   Set_Tangent_Bind : Runtime.Method_Cache;

   procedure Set_Tangent (Self : Godot.SurfaceTool.SurfaceTool; Tangent : Godot.Plane) is
      Tangent_Argument : aliased constant Godot.Plane := Tangent;
   begin
      Runtime.Call (Set_Tangent_Bind, "SurfaceTool", "set_tangent", 3505987427,
         Runtime.Not_Null (Godot.Handle (Self)), [Tangent_Argument'Address], System.Null_Address);
   end Set_Tangent;

   Set_Uv_Bind : Runtime.Method_Cache;

   procedure Set_Uv (Self : Godot.SurfaceTool.SurfaceTool; Uv : Godot.Vector2) is
      Uv_Argument : aliased constant Godot.Vector2 := Uv;
   begin
      Runtime.Call (Set_Uv_Bind, "SurfaceTool", "set_uv", 743155724, Runtime.Not_Null (Godot.Handle (Self)),
         [Uv_Argument'Address], System.Null_Address);
   end Set_Uv;

   Set_Uv_2_Bind : Runtime.Method_Cache;

   procedure Set_Uv_2 (Self : Godot.SurfaceTool.SurfaceTool; Uv_2 : Godot.Vector2) is
      Uv_2_Argument : aliased constant Godot.Vector2 := Uv_2;
   begin
      Runtime.Call (Set_Uv_2_Bind, "SurfaceTool", "set_uv2", 743155724, Runtime.Not_Null (Godot.Handle (Self)),
         [Uv_2_Argument'Address], System.Null_Address);
   end Set_Uv_2;

   Set_Bones_Bind : Runtime.Method_Cache;

   procedure Set_Bones (Self : Godot.SurfaceTool.SurfaceTool; Bones : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Bones_Bind, "SurfaceTool", "set_bones", 3614634198, Runtime.Not_Null (Godot.Handle (Self)),
         [Bones.Value.Native'Address], System.Null_Address);
   end Set_Bones;

   Set_Weights_Bind : Runtime.Method_Cache;

   procedure Set_Weights (Self : Godot.SurfaceTool.SurfaceTool; Weights : Godot.PackedFloat32Array) is
   begin
      Runtime.Call (Set_Weights_Bind, "SurfaceTool", "set_weights", 2899603908,
         Runtime.Not_Null (Godot.Handle (Self)), [Weights.Value.Native'Address], System.Null_Address);
   end Set_Weights;

   Set_Custom_Bind : Runtime.Method_Cache;

   procedure Set_Custom
     (Self          : Godot.SurfaceTool.SurfaceTool;
      Channel_Index : Integer;
      Custom_Color  : Godot.Color) is
      Channel_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Channel_Index);
      Custom_Color_Argument : aliased constant Godot.Color := Custom_Color;
   begin
      Runtime.Call (Set_Custom_Bind, "SurfaceTool", "set_custom", 2878471219, Runtime.Not_Null (Godot.Handle (Self)),
         [Channel_Index_Argument'Address, Custom_Color_Argument'Address], System.Null_Address);
   end Set_Custom;

   Set_Smooth_Group_Bind : Runtime.Method_Cache;

   procedure Set_Smooth_Group (Self : Godot.SurfaceTool.SurfaceTool; Index : Interfaces.Unsigned_32) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Smooth_Group_Bind, "SurfaceTool", "set_smooth_group", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], System.Null_Address);
   end Set_Smooth_Group;

   Add_Triangle_Fan_Bind : Runtime.Method_Cache;

   procedure Add_Triangle_Fan
     (Self     : Godot.SurfaceTool.SurfaceTool;
      Vertices : Godot.PackedVector3Array;
      Uvs      : Godot.PackedVector2Array := Godot.Empty;
      Colors   : Godot.PackedColorArray := Godot.Empty;
      Uv_2s    : Godot.PackedVector2Array := Godot.Empty;
      Normals  : Godot.PackedVector3Array := Godot.Empty;
      Tangents : Godot.GArray := Godot.Empty) is
   begin
      Runtime.Call (Add_Triangle_Fan_Bind, "SurfaceTool", "add_triangle_fan", 2235017613,
         Runtime.Not_Null (Godot.Handle (Self)), [Vertices.Value.Native'Address, Uvs.Value.Native'Address,
         Colors.Value.Native'Address, Uv_2s.Value.Native'Address, Normals.Value.Native'Address,
         Tangents.Value.Native'Address], System.Null_Address);
   end Add_Triangle_Fan;

   Add_Index_Bind : Runtime.Method_Cache;

   procedure Add_Index (Self : Godot.SurfaceTool.SurfaceTool; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Add_Index_Bind, "SurfaceTool", "add_index", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Index_Argument'Address], System.Null_Address);
   end Add_Index;

   Index_Bind : Runtime.Method_Cache;

   procedure Index (Self : Godot.SurfaceTool.SurfaceTool) is
   begin
      Runtime.Call (Index_Bind, "SurfaceTool", "index", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Index;

   Deindex_Bind : Runtime.Method_Cache;

   procedure Deindex (Self : Godot.SurfaceTool.SurfaceTool) is
   begin
      Runtime.Call (Deindex_Bind, "SurfaceTool", "deindex", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Deindex;

   Generate_Normals_Bind : Runtime.Method_Cache;

   procedure Generate_Normals (Self : Godot.SurfaceTool.SurfaceTool; Flip : Boolean := False) is
      Flip_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Flip);
   begin
      Runtime.Call (Generate_Normals_Bind, "SurfaceTool", "generate_normals", 107499316,
         Runtime.Not_Null (Godot.Handle (Self)), [Flip_Argument'Address], System.Null_Address);
   end Generate_Normals;

   Generate_Tangents_Bind : Runtime.Method_Cache;

   procedure Generate_Tangents (Self : Godot.SurfaceTool.SurfaceTool) is
   begin
      Runtime.Call (Generate_Tangents_Bind, "SurfaceTool", "generate_tangents", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Generate_Tangents;

   Optimize_Indices_For_Cache_Bind : Runtime.Method_Cache;

   procedure Optimize_Indices_For_Cache (Self : Godot.SurfaceTool.SurfaceTool) is
   begin
      Runtime.Call (Optimize_Indices_For_Cache_Bind, "SurfaceTool", "optimize_indices_for_cache", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Optimize_Indices_For_Cache;

   Get_Aabb_Bind : Runtime.Method_Cache;

   function Get_Aabb (Self : Godot.SurfaceTool.SurfaceTool) return Godot.AABB is
      Result : aliased Godot.AABB;
   begin
      Runtime.Call (Get_Aabb_Bind, "SurfaceTool", "get_aabb", 1068685055, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Aabb;

   Generate_Lod_Bind : Runtime.Method_Cache;

   function Generate_Lod
     (Self               : Godot.SurfaceTool.SurfaceTool;
      Nd_Threshold       : Float;
      Target_Index_Count : Integer := 3) return Godot.PackedInt32Array is
      Nd_Threshold_Argument : aliased constant Long_Float := Long_Float (Nd_Threshold);
      Target_Index_Count_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Target_Index_Count);
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Generate_Lod_Bind, "SurfaceTool", "generate_lod", 1938056459,
         Runtime.Not_Null (Godot.Handle (Self)), [Nd_Threshold_Argument'Address, Target_Index_Count_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Generate_Lod;

   Set_Material_Bind : Runtime.Method_Cache;

   procedure Set_Material (Self : Godot.SurfaceTool.SurfaceTool; Material_Value : Godot.Material.Material'Class) is
      Material_Value_Argument : aliased constant System.Address := Godot.Handle (Material_Value);
   begin
      Runtime.Call (Set_Material_Bind, "SurfaceTool", "set_material", 2757459619,
         Runtime.Not_Null (Godot.Handle (Self)), [Material_Value_Argument'Address], System.Null_Address);
   end Set_Material;

   Get_Primitive_Type_Bind : Runtime.Method_Cache;

   function Get_Primitive_Type (Self : Godot.SurfaceTool.SurfaceTool) return Godot.Mesh.PrimitiveType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Primitive_Type_Bind, "SurfaceTool", "get_primitive_type", 768822145,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Mesh.PrimitiveType'Enum_Val (Result);
   end Get_Primitive_Type;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.SurfaceTool.SurfaceTool) is
   begin
      Runtime.Call (Clear_Bind, "SurfaceTool", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Create_From_Bind : Runtime.Method_Cache;

   procedure Create_From
     (Self     : Godot.SurfaceTool.SurfaceTool;
      Existing : Godot.Mesh.Mesh'Class;
      Surface  : Integer) is
      Existing_Argument : aliased constant System.Address := Godot.Handle (Existing);
      Surface_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface);
   begin
      Runtime.Call (Create_From_Bind, "SurfaceTool", "create_from", 1767024570,
         Runtime.Not_Null (Godot.Handle (Self)), [Existing_Argument'Address, Surface_Argument'Address],
         System.Null_Address);
   end Create_From;

   Create_From_Arrays_Bind : Runtime.Method_Cache;

   procedure Create_From_Arrays
     (Self           : Godot.SurfaceTool.SurfaceTool;
      Arrays         : Godot.GArray;
      Primitive_Type : Godot.Mesh.PrimitiveType) is
      Primitive_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Mesh.PrimitiveType'Enum_Rep (Primitive_Type);
   begin
      Runtime.Call (Create_From_Arrays_Bind, "SurfaceTool", "create_from_arrays", 1894639680,
         Runtime.Not_Null (Godot.Handle (Self)), [Arrays.Value.Native'Address, Primitive_Type_Argument'Address],
         System.Null_Address);
   end Create_From_Arrays;

   procedure Create_From_Arrays (Self : Godot.SurfaceTool.SurfaceTool; Arrays : Godot.GArray) is
      Primitive_Type_Argument : aliased constant Interfaces.Integer_64 := 3;
   begin
      Runtime.Call (Create_From_Arrays_Bind, "SurfaceTool", "create_from_arrays", 1894639680,
         Runtime.Not_Null (Godot.Handle (Self)), [Arrays.Value.Native'Address, Primitive_Type_Argument'Address],
         System.Null_Address);
   end Create_From_Arrays;

   Create_From_Blend_Shape_Bind : Runtime.Method_Cache;

   procedure Create_From_Blend_Shape
     (Self        : Godot.SurfaceTool.SurfaceTool;
      Existing    : Godot.Mesh.Mesh'Class;
      Surface     : Integer;
      Blend_Shape : Godot.GString) is
      Existing_Argument : aliased constant System.Address := Godot.Handle (Existing);
      Surface_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface);
   begin
      Runtime.Call (Create_From_Blend_Shape_Bind, "SurfaceTool", "create_from_blend_shape", 1306185582,
         Runtime.Not_Null (Godot.Handle (Self)), [Existing_Argument'Address, Surface_Argument'Address,
         Blend_Shape.Value.Native'Address], System.Null_Address);
   end Create_From_Blend_Shape;

   Append_From_Bind : Runtime.Method_Cache;

   procedure Append_From
     (Self      : Godot.SurfaceTool.SurfaceTool;
      Existing  : Godot.Mesh.Mesh'Class;
      Surface   : Integer;
      Transform : Godot.Transform3D) is
      Existing_Argument : aliased constant System.Address := Godot.Handle (Existing);
      Surface_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface);
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
   begin
      Runtime.Call (Append_From_Bind, "SurfaceTool", "append_from", 2217967155,
         Runtime.Not_Null (Godot.Handle (Self)), [Existing_Argument'Address, Surface_Argument'Address,
         Transform_Argument'Address], System.Null_Address);
   end Append_From;

   Commit_Bind : Runtime.Method_Cache;

   function Commit
     (Self     : Godot.SurfaceTool.SurfaceTool;
      Existing : Godot.ArrayMesh.ArrayMesh'Class;
      Flags    : Interfaces.Unsigned_64 := 0) return Godot.ArrayMesh.ArrayMesh'Class is
      Existing_Argument : aliased constant System.Address := Godot.Handle (Existing);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Flags);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Commit_Bind, "SurfaceTool", "commit", 4107864055, Runtime.Not_Null (Godot.Handle (Self)),
         [Existing_Argument'Address, Flags_Argument'Address], Result'Address);
      return Godot.ArrayMesh.ArrayMesh'Class (Runtime.Wrap (Result, Godot.ArrayMesh.ArrayMesh'Tag, Owned => True));
   end Commit;

   function Commit
     (Self  : Godot.SurfaceTool.SurfaceTool;
      Flags : Interfaces.Unsigned_64 := 0) return Godot.ArrayMesh.ArrayMesh'Class is
      Existing_Argument : aliased constant System.Address := System.Null_Address;
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Flags);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Commit_Bind, "SurfaceTool", "commit", 4107864055, Runtime.Not_Null (Godot.Handle (Self)),
         [Existing_Argument'Address, Flags_Argument'Address], Result'Address);
      return Godot.ArrayMesh.ArrayMesh'Class (Runtime.Wrap (Result, Godot.ArrayMesh.ArrayMesh'Tag, Owned => True));
   end Commit;

   Commit_To_Arrays_Bind : Runtime.Method_Cache;

   function Commit_To_Arrays (Self : Godot.SurfaceTool.SurfaceTool) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Commit_To_Arrays_Bind, "SurfaceTool", "commit_to_arrays", 2915620761,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Commit_To_Arrays;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "SurfaceTool", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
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

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("SurfaceTool", Godot.SurfaceTool.SurfaceTool'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.SurfaceTool;
