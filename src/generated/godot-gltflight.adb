--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Light3D;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.GLTFLight is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GLTFLight.GLTFLight do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GLTFLight'Class is
   begin
      return GLTFLight'Class (Runtime.Construct_Object ("GLTFLight", GLTFLight'Tag, Counted => True));
   end Create;

   From_Node_Bind : Runtime.Method_Cache;

   function From_Node (Light_Node : Godot.Light3D.Light3D'Class) return Godot.GLTFLight.GLTFLight'Class is
      Light_Node_Argument : aliased constant System.Address := Godot.Handle (Light_Node);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (From_Node_Bind, "GLTFLight", "from_node", 3907677874, System.Null_Address,
         [Light_Node_Argument'Address], Result'Address);
      return Godot.GLTFLight.GLTFLight'Class (Runtime.Wrap (Result, Godot.GLTFLight.GLTFLight'Tag, Counted => True,
         Owned => True));
   end From_Node;

   To_Node_Bind : Runtime.Method_Cache;

   function To_Node (Self : Godot.GLTFLight.GLTFLight) return Godot.Light3D.Light3D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (To_Node_Bind, "GLTFLight", "to_node", 2040811672, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Godot.Light3D.Light3D'Class (Runtime.Wrap (Result, Godot.Light3D.Light3D'Tag, Counted => False,
         Owned => True));
   end To_Node;

   From_Dictionary_Bind : Runtime.Method_Cache;

   function From_Dictionary (Dictionary_Value : Godot.Dictionary) return Godot.GLTFLight.GLTFLight'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (From_Dictionary_Bind, "GLTFLight", "from_dictionary", 4057087208, System.Null_Address,
         [Dictionary_Value.Value.Native'Address], Result'Address);
      return Godot.GLTFLight.GLTFLight'Class (Runtime.Wrap (Result, Godot.GLTFLight.GLTFLight'Tag, Counted => True,
         Owned => True));
   end From_Dictionary;

   To_Dictionary_Bind : Runtime.Method_Cache;

   function To_Dictionary (Self : Godot.GLTFLight.GLTFLight) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (To_Dictionary_Bind, "GLTFLight", "to_dictionary", 3102165223, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end To_Dictionary;

   Get_Color_Bind : Runtime.Method_Cache;

   function Get_Color (Self : Godot.GLTFLight.GLTFLight) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Color_Bind, "GLTFLight", "get_color", 3200896285, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result;
   end Get_Color;

   Set_Color_Bind : Runtime.Method_Cache;

   procedure Set_Color (Self : Godot.GLTFLight.GLTFLight; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Color_Bind, "GLTFLight", "set_color", 2920490490, Godot.Handle (Self),
         [Color_Value_Argument'Address], System.Null_Address);
   end Set_Color;

   Get_Intensity_Bind : Runtime.Method_Cache;

   function Get_Intensity (Self : Godot.GLTFLight.GLTFLight) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Intensity_Bind, "GLTFLight", "get_intensity", 191475506, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Intensity;

   Set_Intensity_Bind : Runtime.Method_Cache;

   procedure Set_Intensity (Self : Godot.GLTFLight.GLTFLight; Intensity : Float) is
      Intensity_Argument : aliased constant Long_Float := Long_Float (Intensity);
   begin
      Runtime.Call (Set_Intensity_Bind, "GLTFLight", "set_intensity", 373806689, Godot.Handle (Self),
         [Intensity_Argument'Address], System.Null_Address);
   end Set_Intensity;

   Get_Light_Type_Bind : Runtime.Method_Cache;

   function Get_Light_Type (Self : Godot.GLTFLight.GLTFLight) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Light_Type_Bind, "GLTFLight", "get_light_type", 2841200299, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Light_Type;

   Set_Light_Type_Bind : Runtime.Method_Cache;

   procedure Set_Light_Type (Self : Godot.GLTFLight.GLTFLight; Light_Type : Godot.GString) is
   begin
      Runtime.Call (Set_Light_Type_Bind, "GLTFLight", "set_light_type", 83702148, Godot.Handle (Self),
         [Light_Type.Value.Native'Address], System.Null_Address);
   end Set_Light_Type;

   Get_Range_Bind : Runtime.Method_Cache;

   function Get_Range (Self : Godot.GLTFLight.GLTFLight) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Range_Bind, "GLTFLight", "get_range", 191475506, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Float (Result);
   end Get_Range;

   Set_Range_Bind : Runtime.Method_Cache;

   procedure Set_Range (Self : Godot.GLTFLight.GLTFLight; Range_Value : Float) is
      Range_Value_Argument : aliased constant Long_Float := Long_Float (Range_Value);
   begin
      Runtime.Call (Set_Range_Bind, "GLTFLight", "set_range", 373806689, Godot.Handle (Self),
         [Range_Value_Argument'Address], System.Null_Address);
   end Set_Range;

   Get_Inner_Cone_Angle_Bind : Runtime.Method_Cache;

   function Get_Inner_Cone_Angle (Self : Godot.GLTFLight.GLTFLight) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Inner_Cone_Angle_Bind, "GLTFLight", "get_inner_cone_angle", 191475506, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Inner_Cone_Angle;

   Set_Inner_Cone_Angle_Bind : Runtime.Method_Cache;

   procedure Set_Inner_Cone_Angle (Self : Godot.GLTFLight.GLTFLight; Inner_Cone_Angle : Float) is
      Inner_Cone_Angle_Argument : aliased constant Long_Float := Long_Float (Inner_Cone_Angle);
   begin
      Runtime.Call (Set_Inner_Cone_Angle_Bind, "GLTFLight", "set_inner_cone_angle", 373806689, Godot.Handle (Self),
         [Inner_Cone_Angle_Argument'Address], System.Null_Address);
   end Set_Inner_Cone_Angle;

   Get_Outer_Cone_Angle_Bind : Runtime.Method_Cache;

   function Get_Outer_Cone_Angle (Self : Godot.GLTFLight.GLTFLight) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Outer_Cone_Angle_Bind, "GLTFLight", "get_outer_cone_angle", 191475506, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Outer_Cone_Angle;

   Set_Outer_Cone_Angle_Bind : Runtime.Method_Cache;

   procedure Set_Outer_Cone_Angle (Self : Godot.GLTFLight.GLTFLight; Outer_Cone_Angle : Float) is
      Outer_Cone_Angle_Argument : aliased constant Long_Float := Long_Float (Outer_Cone_Angle);
   begin
      Runtime.Call (Set_Outer_Cone_Angle_Bind, "GLTFLight", "set_outer_cone_angle", 373806689, Godot.Handle (Self),
         [Outer_Cone_Angle_Argument'Address], System.Null_Address);
   end Set_Outer_Cone_Angle;

   Get_Additional_Data_Bind : Runtime.Method_Cache;

   function Get_Additional_Data
     (Self           : Godot.GLTFLight.GLTFLight;
      Extension_Name : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Additional_Data_Bind, "GLTFLight", "get_additional_data", 2138907829, Godot.Handle (Self),
         [Extension_Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Additional_Data;

   Set_Additional_Data_Bind : Runtime.Method_Cache;

   procedure Set_Additional_Data
     (Self            : Godot.GLTFLight.GLTFLight;
      Extension_Name  : Godot.StringName;
      Additional_Data : Godot.Variant) is
   begin
      Runtime.Call (Set_Additional_Data_Bind, "GLTFLight", "set_additional_data", 3776071444, Godot.Handle (Self),
         [Extension_Name.Value.Native'Address, Additional_Data.Value.Native'Address], System.Null_Address);
   end Set_Additional_Data;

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
         Class := Registry.New_Class (Name, "GLTFLight", New_Instance'Unrestricted_Access,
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
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("GLTFLight", Godot.GLTFLight.GLTFLight'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.GLTFLight;
