--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.StyleBox;

package Godot.StyleBoxFlat is

   type StyleBoxFlat is new Godot.StyleBox.StyleBox with null record;

   --  A new StyleBoxFlat, like StyleBoxFlat.new () in GDScript.
   function Create return StyleBoxFlat'Class;

   procedure Set_Bg_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat; Color_Value : Godot.Color);

   function Get_Bg_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Godot.Color;

   procedure Set_Border_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat; Color_Value : Godot.Color);

   function Get_Border_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Godot.Color;

   procedure Set_Border_Width_All (Self : Godot.StyleBoxFlat.StyleBoxFlat; Width : Integer);

   function Get_Border_Width_Min (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Integer;

   procedure Set_Border_Width
     (Self   : Godot.StyleBoxFlat.StyleBoxFlat;
      Margin : Godot.Global_Scope.Side;
      Width  : Integer);

   function Get_Border_Width
     (Self   : Godot.StyleBoxFlat.StyleBoxFlat;
      Margin : Godot.Global_Scope.Side) return Integer;

   procedure Set_Border_Blend (Self : Godot.StyleBoxFlat.StyleBoxFlat; Blend : Boolean);

   function Get_Border_Blend (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Boolean;

   procedure Set_Corner_Radius_All (Self : Godot.StyleBoxFlat.StyleBoxFlat; Radius : Integer);

   procedure Set_Corner_Radius
     (Self         : Godot.StyleBoxFlat.StyleBoxFlat;
      Corner_Value : Godot.Global_Scope.Corner;
      Radius       : Integer);

   function Get_Corner_Radius
     (Self         : Godot.StyleBoxFlat.StyleBoxFlat;
      Corner_Value : Godot.Global_Scope.Corner) return Integer;

   procedure Set_Expand_Margin
     (Self   : Godot.StyleBoxFlat.StyleBoxFlat;
      Margin : Godot.Global_Scope.Side;
      Size   : Float);

   procedure Set_Expand_Margin_All (Self : Godot.StyleBoxFlat.StyleBoxFlat; Size : Float);

   function Get_Expand_Margin (Self : Godot.StyleBoxFlat.StyleBoxFlat; Margin : Godot.Global_Scope.Side) return Float;

   procedure Set_Draw_Center (Self : Godot.StyleBoxFlat.StyleBoxFlat; Draw_Center : Boolean);

   function Is_Draw_Center_Enabled (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Boolean;

   procedure Set_Skew (Self : Godot.StyleBoxFlat.StyleBoxFlat; Skew : Godot.Vector2);

   function Get_Skew (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Godot.Vector2;

   procedure Set_Shadow_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat; Color_Value : Godot.Color);

   function Get_Shadow_Color (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Godot.Color;

   procedure Set_Shadow_Size (Self : Godot.StyleBoxFlat.StyleBoxFlat; Size : Integer);

   function Get_Shadow_Size (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Integer;

   procedure Set_Shadow_Offset (Self : Godot.StyleBoxFlat.StyleBoxFlat; Offset : Godot.Vector2);

   function Get_Shadow_Offset (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Godot.Vector2;

   procedure Set_Anti_Aliased (Self : Godot.StyleBoxFlat.StyleBoxFlat; Anti_Aliased : Boolean);

   function Is_Anti_Aliased (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Boolean;

   procedure Set_Aa_Size (Self : Godot.StyleBoxFlat.StyleBoxFlat; Size : Float);

   function Get_Aa_Size (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Float;

   procedure Set_Corner_Detail (Self : Godot.StyleBoxFlat.StyleBoxFlat; Detail : Integer);

   function Get_Corner_Detail (Self : Godot.StyleBoxFlat.StyleBoxFlat) return Integer;

   --  Make Extended, an Ada type derived from StyleBoxFlat, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.StyleBoxFlat.StyleBoxFlat with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Draw :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2) := null;
      Get_Draw_Rect :
        access function
          (Self : in out Extended;
           Rect : Godot.Rect2)
          return Godot.Rect2 := null;
      Get_Minimum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      Test_Mask :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2;
           Rect  : Godot.Rect2)
          return Boolean := null;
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

end Godot.StyleBoxFlat;
