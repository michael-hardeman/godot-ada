--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;

package Godot.OccluderPolygon2D is

   type OccluderPolygon2D is new Godot.Resource.Resource with null record;

   type CullMode is
     (CULL_DISABLED,
      CULL_CLOCKWISE,
      CULL_COUNTER_CLOCKWISE);
   for CullMode use
     (CULL_DISABLED => 0,
      CULL_CLOCKWISE => 1,
      CULL_COUNTER_CLOCKWISE => 2);
   for CullMode'Size use 64;

   --  A new OccluderPolygon2D, like OccluderPolygon2D.new () in GDScript.
   function Create return OccluderPolygon2D'Class;

   procedure Set_Closed (Self : Godot.OccluderPolygon2D.OccluderPolygon2D; Closed : Boolean);

   function Is_Closed (Self : Godot.OccluderPolygon2D.OccluderPolygon2D) return Boolean;

   procedure Set_Cull_Mode
     (Self      : Godot.OccluderPolygon2D.OccluderPolygon2D;
      Cull_Mode : Godot.OccluderPolygon2D.CullMode);

   function Get_Cull_Mode (Self : Godot.OccluderPolygon2D.OccluderPolygon2D) return Godot.OccluderPolygon2D.CullMode;

   procedure Set_Polygon (Self : Godot.OccluderPolygon2D.OccluderPolygon2D; Polygon : Godot.PackedVector2Array);

   function Get_Polygon (Self : Godot.OccluderPolygon2D.OccluderPolygon2D) return Godot.PackedVector2Array;

   --  Make Extended, an Ada type derived from OccluderPolygon2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OccluderPolygon2D.OccluderPolygon2D with private;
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

end Godot.OccluderPolygon2D;
