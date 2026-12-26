--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with System;
with Godot.Virtuals.OpenXRSpatialComponentData;

package body Godot.OpenXRSpatialComponentPlaneSemanticLabelList is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRSpatialComponentPlaneSemanticLabelList.OpenXRSpatialComponentPlaneSemanticLabelList do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRSpatialComponentPlaneSemanticLabelList'Class is
   begin
      return OpenXRSpatialComponentPlaneSemanticLabelList'Class (Runtime.Construct_Object
        ("OpenXRSpatialComponentPlaneSemanticLabelList", OpenXRSpatialComponentPlaneSemanticLabelList'Tag));
   end Create;

   Get_Plane_Semantic_Label_Bind : Runtime.Method_Cache;

   function Get_Plane_Semantic_Label
     (Self  : Godot.OpenXRSpatialComponentPlaneSemanticLabelList.OpenXRSpatialComponentPlaneSemanticLabelList;
      Index : Long_Long_Integer) return Godot.OpenXRSpatialComponentPlaneSemanticLabelList.PlaneSemanticLabel is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Plane_Semantic_Label_Bind, "OpenXRSpatialComponentPlaneSemanticLabelList",
         "get_plane_semantic_label", 1889332427, Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address],
         Result'Address);
      return Godot.OpenXRSpatialComponentPlaneSemanticLabelList.PlaneSemanticLabel'Enum_Val (Result);
   end Get_Plane_Semantic_Label;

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
      Runtime.Register_Class ("OpenXRSpatialComponentPlaneSemanticLabelList",
        Godot.OpenXRSpatialComponentPlaneSemanticLabelList.OpenXRSpatialComponentPlaneSemanticLabelList'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.OpenXRSpatialComponentPlaneSemanticLabelList;
