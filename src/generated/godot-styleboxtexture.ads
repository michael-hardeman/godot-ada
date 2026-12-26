--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.StyleBox;
limited with Godot.Texture2D;

package Godot.StyleBoxTexture is

   type StyleBoxTexture is new Godot.StyleBox.StyleBox with null record;

   type AxisStretchMode is
     (AXIS_STRETCH_MODE_STRETCH,
      AXIS_STRETCH_MODE_TILE,
      AXIS_STRETCH_MODE_TILE_FIT);
   for AxisStretchMode use
     (AXIS_STRETCH_MODE_STRETCH => 0,
      AXIS_STRETCH_MODE_TILE => 1,
      AXIS_STRETCH_MODE_TILE_FIT => 2);
   for AxisStretchMode'Size use 64;

   --  A new StyleBoxTexture, like StyleBoxTexture.new () in GDScript.
   function Create return StyleBoxTexture'Class;

   procedure Set_Texture (Self : Godot.StyleBoxTexture.StyleBoxTexture; Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Texture (Self : Godot.StyleBoxTexture.StyleBoxTexture) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Texture_Margin
     (Self   : Godot.StyleBoxTexture.StyleBoxTexture;
      Margin : Godot.Global_Scope.Side;
      Size   : Float);

   procedure Set_Texture_Margin_All (Self : Godot.StyleBoxTexture.StyleBoxTexture; Size : Float);

   function Get_Texture_Margin
     (Self   : Godot.StyleBoxTexture.StyleBoxTexture;
      Margin : Godot.Global_Scope.Side) return Float;

   procedure Set_Expand_Margin
     (Self   : Godot.StyleBoxTexture.StyleBoxTexture;
      Margin : Godot.Global_Scope.Side;
      Size   : Float);

   procedure Set_Expand_Margin_All (Self : Godot.StyleBoxTexture.StyleBoxTexture; Size : Float);

   function Get_Expand_Margin
     (Self   : Godot.StyleBoxTexture.StyleBoxTexture;
      Margin : Godot.Global_Scope.Side) return Float;

   procedure Set_Region_Rect (Self : Godot.StyleBoxTexture.StyleBoxTexture; Region : Godot.Rect2);

   function Get_Region_Rect (Self : Godot.StyleBoxTexture.StyleBoxTexture) return Godot.Rect2;

   procedure Set_Draw_Center (Self : Godot.StyleBoxTexture.StyleBoxTexture; Enable : Boolean);

   function Is_Draw_Center_Enabled (Self : Godot.StyleBoxTexture.StyleBoxTexture) return Boolean;

   procedure Set_Modulate (Self : Godot.StyleBoxTexture.StyleBoxTexture; Color_Value : Godot.Color);

   function Get_Modulate (Self : Godot.StyleBoxTexture.StyleBoxTexture) return Godot.Color;

   procedure Set_H_Axis_Stretch_Mode
     (Self : Godot.StyleBoxTexture.StyleBoxTexture;
      Mode : Godot.StyleBoxTexture.AxisStretchMode);

   function Get_H_Axis_Stretch_Mode
     (Self : Godot.StyleBoxTexture.StyleBoxTexture) return Godot.StyleBoxTexture.AxisStretchMode;

   procedure Set_V_Axis_Stretch_Mode
     (Self : Godot.StyleBoxTexture.StyleBoxTexture;
      Mode : Godot.StyleBoxTexture.AxisStretchMode);

   function Get_V_Axis_Stretch_Mode
     (Self : Godot.StyleBoxTexture.StyleBoxTexture) return Godot.StyleBoxTexture.AxisStretchMode;

   --  Make Extended, an Ada type derived from StyleBoxTexture, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.StyleBoxTexture.StyleBoxTexture with private;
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

end Godot.StyleBoxTexture;
