--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;

package Godot.Curve is

   type Curve is new Godot.Resource.Resource with null record;

   type TangentMode is
     (TANGENT_FREE,
      TANGENT_LINEAR,
      TANGENT_MODE_COUNT);
   for TangentMode use
     (TANGENT_FREE => 0,
      TANGENT_LINEAR => 1,
      TANGENT_MODE_COUNT => 2);
   for TangentMode'Size use 64;

   --  A new Curve, like Curve.new () in GDScript.
   function Create return Curve'Class;

   function Get_Point_Count (Self : Godot.Curve.Curve) return Integer;

   procedure Set_Point_Count (Self : Godot.Curve.Curve; Count : Integer);

   function Add_Point
     (Self          : Godot.Curve.Curve;
      Position      : Godot.Vector2;
      Left_Tangent  : Float := 0.0;
      Right_Tangent : Float := 0.0;
      Left_Mode     : Godot.Curve.TangentMode := Godot.Curve.TANGENT_FREE;
      Right_Mode    : Godot.Curve.TangentMode := Godot.Curve.TANGENT_FREE) return Integer;

   procedure Remove_Point (Self : Godot.Curve.Curve; Index : Integer);

   procedure Clear_Points (Self : Godot.Curve.Curve);

   function Get_Point_Position (Self : Godot.Curve.Curve; Index : Integer) return Godot.Vector2;

   procedure Set_Point_Value
     (Self  : Godot.Curve.Curve;
      Index : Integer;
      Y     : Float);

   function Set_Point_Offset
     (Self   : Godot.Curve.Curve;
      Index  : Integer;
      Offset : Float) return Integer;

   function Sample (Self : Godot.Curve.Curve; Offset : Float) return Float;

   function Sample_Baked (Self : Godot.Curve.Curve; Offset : Float) return Float;

   function Get_Point_Left_Tangent (Self : Godot.Curve.Curve; Index : Integer) return Float;

   function Get_Point_Right_Tangent (Self : Godot.Curve.Curve; Index : Integer) return Float;

   function Get_Point_Left_Mode (Self : Godot.Curve.Curve; Index : Integer) return Godot.Curve.TangentMode;

   function Get_Point_Right_Mode (Self : Godot.Curve.Curve; Index : Integer) return Godot.Curve.TangentMode;

   procedure Set_Point_Left_Tangent
     (Self    : Godot.Curve.Curve;
      Index   : Integer;
      Tangent : Float);

   procedure Set_Point_Right_Tangent
     (Self    : Godot.Curve.Curve;
      Index   : Integer;
      Tangent : Float);

   procedure Set_Point_Left_Mode
     (Self  : Godot.Curve.Curve;
      Index : Integer;
      Mode  : Godot.Curve.TangentMode);

   procedure Set_Point_Right_Mode
     (Self  : Godot.Curve.Curve;
      Index : Integer;
      Mode  : Godot.Curve.TangentMode);

   function Get_Min_Value (Self : Godot.Curve.Curve) return Float;

   procedure Set_Min_Value (Self : Godot.Curve.Curve; Min : Float);

   function Get_Max_Value (Self : Godot.Curve.Curve) return Float;

   procedure Set_Max_Value (Self : Godot.Curve.Curve; Max : Float);

   function Get_Value_Range (Self : Godot.Curve.Curve) return Float;

   function Get_Min_Domain (Self : Godot.Curve.Curve) return Float;

   procedure Set_Min_Domain (Self : Godot.Curve.Curve; Min : Float);

   function Get_Max_Domain (Self : Godot.Curve.Curve) return Float;

   procedure Set_Max_Domain (Self : Godot.Curve.Curve; Max : Float);

   function Get_Domain_Range (Self : Godot.Curve.Curve) return Float;

   procedure Clean_Dupes (Self : Godot.Curve.Curve);

   procedure Bake (Self : Godot.Curve.Curve);

   function Get_Bake_Resolution (Self : Godot.Curve.Curve) return Integer;

   procedure Set_Bake_Resolution (Self : Godot.Curve.Curve; Resolution : Integer);

   --  Make Extended, an Ada type derived from Curve, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Curve.Curve with private;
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

end Godot.Curve;
