--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRSpatialEntityTracker;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Godot.Virtuals.OpenXRSpatialComponentData;

package body Godot.OpenXRSpatialQueryResultData is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRSpatialQueryResultData.OpenXRSpatialQueryResultData do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRSpatialQueryResultData'Class is
   begin
      return OpenXRSpatialQueryResultData'Class (Runtime.Construct_Object ("OpenXRSpatialQueryResultData",
        OpenXRSpatialQueryResultData'Tag));
   end Create;

   Get_Capacity_Bind : Runtime.Method_Cache;

   function Get_Capacity
     (Self : Godot.OpenXRSpatialQueryResultData.OpenXRSpatialQueryResultData) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Capacity_Bind, "OpenXRSpatialQueryResultData", "get_capacity", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Capacity;

   Get_Entity_Id_Bind : Runtime.Method_Cache;

   function Get_Entity_Id
     (Self  : Godot.OpenXRSpatialQueryResultData.OpenXRSpatialQueryResultData;
      Index : Long_Long_Integer) return Interfaces.Unsigned_64 is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Entity_Id_Bind, "OpenXRSpatialQueryResultData", "get_entity_id", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Entity_Id;

   Get_Entity_State_Bind : Runtime.Method_Cache;

   function Get_Entity_State
     (Self  : Godot.OpenXRSpatialQueryResultData.OpenXRSpatialQueryResultData;
      Index : Long_Long_Integer) return Godot.OpenXRSpatialEntityTracker.EntityTrackingState is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Entity_State_Bind, "OpenXRSpatialQueryResultData", "get_entity_state", 1411962015,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.OpenXRSpatialEntityTracker.EntityTrackingState'Enum_Val (Result);
   end Get_Entity_State;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Set_Capacity_Callback :
        access procedure
          (Self     : in out Extended;
           Capacity : Interfaces.Unsigned_32) := Set_Capacity;
      procedure Set_Capacity_Thunk
        is new Godot.Virtuals.OpenXRSpatialComponentData.Set_Capacity
          (Extended, Set_Capacity_Callback);
      Get_Component_Type_Callback :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_64 := Get_Component_Type;
      procedure Get_Component_Type_Thunk
        is new Godot.Virtuals.OpenXRSpatialComponentData.Get_Component_Type
          (Extended, Get_Component_Type_Callback);
      Get_Structure_Data_Callback :
        access function
          (Self : in out Extended;
           Next : Interfaces.Unsigned_64)
          return Interfaces.Unsigned_64 := Get_Structure_Data;
      procedure Get_Structure_Data_Thunk
        is new Godot.Virtuals.OpenXRSpatialComponentData.Get_Structure_Data
          (Extended, Get_Structure_Data_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Set_Capacity /= null then
            Shared.Add_Virtual ("_set_capacity", Set_Capacity_Thunk'Unrestricted_Access);
         end if;
         if Get_Component_Type /= null then
            Shared.Add_Virtual ("_get_component_type", Get_Component_Type_Thunk'Unrestricted_Access);
         end if;
         if Get_Structure_Data /= null then
            Shared.Add_Virtual ("_get_structure_data", Get_Structure_Data_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("OpenXRSpatialQueryResultData",
        Godot.OpenXRSpatialQueryResultData.OpenXRSpatialQueryResultData'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.OpenXRSpatialQueryResultData;
