--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;

package Godot.Curve2D is

   type Curve2D is new Godot.Resource.Resource with null record;

   --  A new Curve2D, like Curve2D.new () in GDScript.
   function Create return Curve2D'Class;

   function Get_Point_Count (Self : Godot.Curve2D.Curve2D) return Integer;

   procedure Set_Point_Count (Self : Godot.Curve2D.Curve2D; Count : Integer);

   procedure Add_Point
     (Self      : Godot.Curve2D.Curve2D;
      Position  : Godot.Vector2;
      In_Value  : Godot.Vector2 := Godot.Vector2'(0.0, 0.0);
      Out_Value : Godot.Vector2 := Godot.Vector2'(0.0, 0.0);
      Index     : Integer := -1);

   procedure Set_Point_Position
     (Self     : Godot.Curve2D.Curve2D;
      Idx      : Integer;
      Position : Godot.Vector2);

   function Get_Point_Position (Self : Godot.Curve2D.Curve2D; Idx : Integer) return Godot.Vector2;

   procedure Set_Point_In
     (Self     : Godot.Curve2D.Curve2D;
      Idx      : Integer;
      Position : Godot.Vector2);

   function Get_Point_In (Self : Godot.Curve2D.Curve2D; Idx : Integer) return Godot.Vector2;

   procedure Set_Point_Out
     (Self     : Godot.Curve2D.Curve2D;
      Idx      : Integer;
      Position : Godot.Vector2);

   function Get_Point_Out (Self : Godot.Curve2D.Curve2D; Idx : Integer) return Godot.Vector2;

   procedure Remove_Point (Self : Godot.Curve2D.Curve2D; Idx : Integer);

   procedure Clear_Points (Self : Godot.Curve2D.Curve2D);

   function Sample
     (Self : Godot.Curve2D.Curve2D;
      Idx  : Integer;
      T    : Float) return Godot.Vector2;

   function Samplef (Self : Godot.Curve2D.Curve2D; Fofs : Float) return Godot.Vector2;

   procedure Set_Bake_Interval (Self : Godot.Curve2D.Curve2D; Distance : Float);

   function Get_Bake_Interval (Self : Godot.Curve2D.Curve2D) return Float;

   function Get_Baked_Length (Self : Godot.Curve2D.Curve2D) return Float;

   function Sample_Baked
     (Self   : Godot.Curve2D.Curve2D;
      Offset : Float := 0.0;
      Cubic  : Boolean := False) return Godot.Vector2;

   function Sample_Baked_With_Rotation
     (Self   : Godot.Curve2D.Curve2D;
      Offset : Float := 0.0;
      Cubic  : Boolean := False) return Godot.Transform2D;

   function Get_Baked_Points (Self : Godot.Curve2D.Curve2D) return Godot.PackedVector2Array;

   function Get_Closest_Point (Self : Godot.Curve2D.Curve2D; To_Point : Godot.Vector2) return Godot.Vector2;

   function Get_Closest_Offset (Self : Godot.Curve2D.Curve2D; To_Point : Godot.Vector2) return Float;

   function Tessellate
     (Self              : Godot.Curve2D.Curve2D;
      Max_Stages        : Integer := 5;
      Tolerance_Degrees : Float := 4.0) return Godot.PackedVector2Array;

   function Tessellate_Even_Length
     (Self             : Godot.Curve2D.Curve2D;
      Max_Stages       : Integer := 5;
      Tolerance_Length : Float := 20.0) return Godot.PackedVector2Array;

   --  Make Extended, an Ada type derived from Curve2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Curve2D.Curve2D with private;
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

end Godot.Curve2D;
