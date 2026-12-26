--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderingDevice;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.RDPipelineMultisampleState is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDPipelineMultisampleState'Class is
   begin
      return RDPipelineMultisampleState'Class (Runtime.Construct_Object ("RDPipelineMultisampleState",
        RDPipelineMultisampleState'Tag, Counted => True));
   end Create;

   Set_Sample_Count_Bind : Runtime.Method_Cache;

   procedure Set_Sample_Count
     (Self     : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState;
      P_Member : Godot.RenderingDevice.TextureSamples) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.TextureSamples'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Sample_Count_Bind, "RDPipelineMultisampleState", "set_sample_count", 3774171498,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Sample_Count;

   Get_Sample_Count_Bind : Runtime.Method_Cache;

   function Get_Sample_Count
     (Self : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState) return Godot.RenderingDevice.TextureSamples is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sample_Count_Bind, "RDPipelineMultisampleState", "get_sample_count", 407791724,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.TextureSamples'Enum_Val (Result);
   end Get_Sample_Count;

   Set_Enable_Sample_Shading_Bind : Runtime.Method_Cache;

   procedure Set_Enable_Sample_Shading
     (Self     : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState;
      P_Member : Boolean) is
      P_Member_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (P_Member);
   begin
      Runtime.Call (Set_Enable_Sample_Shading_Bind, "RDPipelineMultisampleState", "set_enable_sample_shading",
         2586408642, Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Enable_Sample_Shading;

   Get_Enable_Sample_Shading_Bind : Runtime.Method_Cache;

   function Get_Enable_Sample_Shading
     (Self : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Enable_Sample_Shading_Bind, "RDPipelineMultisampleState", "get_enable_sample_shading",
         36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Enable_Sample_Shading;

   Set_Min_Sample_Shading_Bind : Runtime.Method_Cache;

   procedure Set_Min_Sample_Shading
     (Self     : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState;
      P_Member : Float) is
      P_Member_Argument : aliased constant Long_Float := Long_Float (P_Member);
   begin
      Runtime.Call (Set_Min_Sample_Shading_Bind, "RDPipelineMultisampleState", "set_min_sample_shading", 373806689,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Min_Sample_Shading;

   Get_Min_Sample_Shading_Bind : Runtime.Method_Cache;

   function Get_Min_Sample_Shading (Self : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Min_Sample_Shading_Bind, "RDPipelineMultisampleState", "get_min_sample_shading", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Min_Sample_Shading;

   Set_Enable_Alpha_To_Coverage_Bind : Runtime.Method_Cache;

   procedure Set_Enable_Alpha_To_Coverage
     (Self     : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState;
      P_Member : Boolean) is
      P_Member_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (P_Member);
   begin
      Runtime.Call (Set_Enable_Alpha_To_Coverage_Bind, "RDPipelineMultisampleState", "set_enable_alpha_to_coverage",
         2586408642, Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Enable_Alpha_To_Coverage;

   Get_Enable_Alpha_To_Coverage_Bind : Runtime.Method_Cache;

   function Get_Enable_Alpha_To_Coverage
     (Self : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Enable_Alpha_To_Coverage_Bind, "RDPipelineMultisampleState", "get_enable_alpha_to_coverage",
         36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Enable_Alpha_To_Coverage;

   Set_Enable_Alpha_To_One_Bind : Runtime.Method_Cache;

   procedure Set_Enable_Alpha_To_One
     (Self     : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState;
      P_Member : Boolean) is
      P_Member_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (P_Member);
   begin
      Runtime.Call (Set_Enable_Alpha_To_One_Bind, "RDPipelineMultisampleState", "set_enable_alpha_to_one", 2586408642,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Enable_Alpha_To_One;

   Get_Enable_Alpha_To_One_Bind : Runtime.Method_Cache;

   function Get_Enable_Alpha_To_One
     (Self : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Enable_Alpha_To_One_Bind, "RDPipelineMultisampleState", "get_enable_alpha_to_one", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Enable_Alpha_To_One;

   Set_Sample_Masks_Bind : Runtime.Method_Cache;

   procedure Set_Sample_Masks
     (Self  : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState;
      Masks : Godot.GArray) is
   begin
      Runtime.Call (Set_Sample_Masks_Bind, "RDPipelineMultisampleState", "set_sample_masks", 381264803,
         Godot.Handle (Self), [Masks.Value.Native'Address], System.Null_Address);
   end Set_Sample_Masks;

   Get_Sample_Masks_Bind : Runtime.Method_Cache;

   function Get_Sample_Masks (Self : Godot.RDPipelineMultisampleState.RDPipelineMultisampleState) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Sample_Masks_Bind, "RDPipelineMultisampleState", "get_sample_masks", 3995934104,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Sample_Masks;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "RDPipelineMultisampleState", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDPipelineMultisampleState",
        Godot.RDPipelineMultisampleState.RDPipelineMultisampleState'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.RDPipelineMultisampleState;
