--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;

package Godot.XRVRS is

   type XRVRS is new Godot.Object.Object with null record;

   --  A new XRVRS, like XRVRS.new () in GDScript.
   function Create return XRVRS'Class;

   function Get_Vrs_Min_Radius (Self : Godot.XRVRS.XRVRS) return Float;

   procedure Set_Vrs_Min_Radius (Self : Godot.XRVRS.XRVRS; Radius : Float);

   function Get_Vrs_Strength (Self : Godot.XRVRS.XRVRS) return Float;

   procedure Set_Vrs_Strength (Self : Godot.XRVRS.XRVRS; Strength : Float);

   function Get_Vrs_Render_Region (Self : Godot.XRVRS.XRVRS) return Godot.Rect2i;

   procedure Set_Vrs_Render_Region (Self : Godot.XRVRS.XRVRS; Render_Region : Godot.Rect2i);

   function Make_Vrs_Texture
     (Self        : Godot.XRVRS.XRVRS;
      Target_Size : Godot.Vector2;
      Eye_Foci    : Godot.PackedVector2Array) return Godot.RID;

   --  Make Extended, an Ada type derived from XRVRS, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.XRVRS.XRVRS with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.XRVRS;
