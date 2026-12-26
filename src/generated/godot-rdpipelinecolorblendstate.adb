--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderingDevice;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.RDPipelineColorBlendState is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDPipelineColorBlendState.RDPipelineColorBlendState do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDPipelineColorBlendState'Class is
   begin
      return RDPipelineColorBlendState'Class (Runtime.Construct_Object ("RDPipelineColorBlendState",
        RDPipelineColorBlendState'Tag, Counted => True));
   end Create;

   Set_Enable_Logic_Op_Bind : Runtime.Method_Cache;

   procedure Set_Enable_Logic_Op
     (Self     : Godot.RDPipelineColorBlendState.RDPipelineColorBlendState;
      P_Member : Boolean) is
      P_Member_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (P_Member);
   begin
      Runtime.Call (Set_Enable_Logic_Op_Bind, "RDPipelineColorBlendState", "set_enable_logic_op", 2586408642,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Enable_Logic_Op;

   Get_Enable_Logic_Op_Bind : Runtime.Method_Cache;

   function Get_Enable_Logic_Op (Self : Godot.RDPipelineColorBlendState.RDPipelineColorBlendState) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Enable_Logic_Op_Bind, "RDPipelineColorBlendState", "get_enable_logic_op", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Enable_Logic_Op;

   Set_Logic_Op_Bind : Runtime.Method_Cache;

   procedure Set_Logic_Op
     (Self     : Godot.RDPipelineColorBlendState.RDPipelineColorBlendState;
      P_Member : Godot.RenderingDevice.LogicOperation) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingDevice.LogicOperation'Enum_Rep (P_Member);
   begin
      Runtime.Call (Set_Logic_Op_Bind, "RDPipelineColorBlendState", "set_logic_op", 3610841058, Godot.Handle (Self),
         [P_Member_Argument'Address], System.Null_Address);
   end Set_Logic_Op;

   Get_Logic_Op_Bind : Runtime.Method_Cache;

   function Get_Logic_Op
     (Self : Godot.RDPipelineColorBlendState.RDPipelineColorBlendState) return Godot.RenderingDevice.LogicOperation is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Logic_Op_Bind, "RDPipelineColorBlendState", "get_logic_op", 988254690, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.LogicOperation'Enum_Val (Result);
   end Get_Logic_Op;

   Set_Blend_Constant_Bind : Runtime.Method_Cache;

   procedure Set_Blend_Constant
     (Self     : Godot.RDPipelineColorBlendState.RDPipelineColorBlendState;
      P_Member : Godot.Color) is
      P_Member_Argument : aliased constant Godot.Color := P_Member;
   begin
      Runtime.Call (Set_Blend_Constant_Bind, "RDPipelineColorBlendState", "set_blend_constant", 2920490490,
         Godot.Handle (Self), [P_Member_Argument'Address], System.Null_Address);
   end Set_Blend_Constant;

   Get_Blend_Constant_Bind : Runtime.Method_Cache;

   function Get_Blend_Constant (Self : Godot.RDPipelineColorBlendState.RDPipelineColorBlendState) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Blend_Constant_Bind, "RDPipelineColorBlendState", "get_blend_constant", 3444240500,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Blend_Constant;

   Set_Attachments_Bind : Runtime.Method_Cache;

   procedure Set_Attachments
     (Self        : Godot.RDPipelineColorBlendState.RDPipelineColorBlendState;
      Attachments : Godot.GArray) is
   begin
      Runtime.Call (Set_Attachments_Bind, "RDPipelineColorBlendState", "set_attachments", 381264803,
         Godot.Handle (Self), [Attachments.Value.Native'Address], System.Null_Address);
   end Set_Attachments;

   Get_Attachments_Bind : Runtime.Method_Cache;

   function Get_Attachments (Self : Godot.RDPipelineColorBlendState.RDPipelineColorBlendState) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Attachments_Bind, "RDPipelineColorBlendState", "get_attachments", 3995934104,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Attachments;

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
         Class := Registry.New_Class (Name, "RDPipelineColorBlendState", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RDPipelineColorBlendState",
        Godot.RDPipelineColorBlendState.RDPipelineColorBlendState'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.RDPipelineColorBlendState;
