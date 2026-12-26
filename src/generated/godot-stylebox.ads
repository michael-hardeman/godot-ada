--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Resource;
limited with Godot.CanvasItem;

package Godot.StyleBox is

   type StyleBox is new Godot.Resource.Resource with null record;

   --  A new StyleBox, like StyleBox.new () in GDScript.
   function Create return StyleBox'Class;

   function Get_Minimum_Size (Self : Godot.StyleBox.StyleBox) return Godot.Vector2;

   procedure Set_Content_Margin
     (Self   : Godot.StyleBox.StyleBox;
      Margin : Godot.Global_Scope.Side;
      Offset : Float);

   procedure Set_Content_Margin_All (Self : Godot.StyleBox.StyleBox; Offset : Float);

   function Get_Content_Margin (Self : Godot.StyleBox.StyleBox; Margin : Godot.Global_Scope.Side) return Float;

   function Get_Margin (Self : Godot.StyleBox.StyleBox; Margin : Godot.Global_Scope.Side) return Float;

   function Get_Offset (Self : Godot.StyleBox.StyleBox) return Godot.Vector2;

   procedure Draw
     (Self        : Godot.StyleBox.StyleBox;
      Canvas_Item : Godot.RID;
      Rect        : Godot.Rect2);

   function Get_Current_Item_Drawn (Self : Godot.StyleBox.StyleBox) return Godot.CanvasItem.CanvasItem'Class;

   function Test_Mask
     (Self  : Godot.StyleBox.StyleBox;
      Point : Godot.Vector2;
      Rect  : Godot.Rect2) return Boolean;

   --  Make Extended, an Ada type derived from StyleBox, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.StyleBox.StyleBox with private;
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

end Godot.StyleBox;
