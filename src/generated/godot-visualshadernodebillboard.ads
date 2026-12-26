--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualShaderNode;

package Godot.VisualShaderNodeBillboard is

   type VisualShaderNodeBillboard is new Godot.VisualShaderNode.VisualShaderNode with null record;

   type BillboardType is
     (BILLBOARD_TYPE_DISABLED,
      BILLBOARD_TYPE_ENABLED,
      BILLBOARD_TYPE_FIXED_Y,
      BILLBOARD_TYPE_PARTICLES,
      BILLBOARD_TYPE_MAX);
   for BillboardType use
     (BILLBOARD_TYPE_DISABLED => 0,
      BILLBOARD_TYPE_ENABLED => 1,
      BILLBOARD_TYPE_FIXED_Y => 2,
      BILLBOARD_TYPE_PARTICLES => 3,
      BILLBOARD_TYPE_MAX => 4);
   for BillboardType'Size use 64;

   --  A new VisualShaderNodeBillboard, like VisualShaderNodeBillboard.new () in GDScript.
   function Create return VisualShaderNodeBillboard'Class;

   procedure Set_Billboard_Type
     (Self           : Godot.VisualShaderNodeBillboard.VisualShaderNodeBillboard;
      Billboard_Type : Godot.VisualShaderNodeBillboard.BillboardType);

   function Get_Billboard_Type
     (Self : Godot.VisualShaderNodeBillboard.VisualShaderNodeBillboard)
     return Godot.VisualShaderNodeBillboard.BillboardType;

   procedure Set_Keep_Scale_Enabled
     (Self    : Godot.VisualShaderNodeBillboard.VisualShaderNodeBillboard;
      Enabled : Boolean);

   function Is_Keep_Scale_Enabled (Self : Godot.VisualShaderNodeBillboard.VisualShaderNodeBillboard) return Boolean;

   --  Make Extended, an Ada type derived from VisualShaderNodeBillboard, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeBillboard.VisualShaderNodeBillboard with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.VisualShaderNodeBillboard;
