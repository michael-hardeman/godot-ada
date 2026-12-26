--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node2D;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.NavigationPolygon;

package Godot.NavigationRegion2D is

   type NavigationRegion2D is new Godot.Node2D.Node2D with null record;

   --  A new NavigationRegion2D, like NavigationRegion2D.new () in GDScript.
   function Create return NavigationRegion2D'Class;

   function Get_Rid (Self : Godot.NavigationRegion2D.NavigationRegion2D) return Godot.RID;

   procedure Set_Navigation_Polygon
     (Self               : Godot.NavigationRegion2D.NavigationRegion2D;
      Navigation_Polygon : Godot.NavigationPolygon.NavigationPolygon'Class);

   function Get_Navigation_Polygon
     (Self : Godot.NavigationRegion2D.NavigationRegion2D) return Godot.NavigationPolygon.NavigationPolygon'Class;

   procedure Set_Enabled (Self : Godot.NavigationRegion2D.NavigationRegion2D; Enabled : Boolean);

   function Is_Enabled (Self : Godot.NavigationRegion2D.NavigationRegion2D) return Boolean;

   procedure Set_Navigation_Map (Self : Godot.NavigationRegion2D.NavigationRegion2D; Navigation_Map : Godot.RID);

   function Get_Navigation_Map (Self : Godot.NavigationRegion2D.NavigationRegion2D) return Godot.RID;

   procedure Set_Use_Edge_Connections (Self : Godot.NavigationRegion2D.NavigationRegion2D; Enabled : Boolean);

   function Get_Use_Edge_Connections (Self : Godot.NavigationRegion2D.NavigationRegion2D) return Boolean;

   procedure Set_Navigation_Layers
     (Self              : Godot.NavigationRegion2D.NavigationRegion2D;
      Navigation_Layers : Interfaces.Unsigned_32);

   function Get_Navigation_Layers (Self : Godot.NavigationRegion2D.NavigationRegion2D) return Interfaces.Unsigned_32;

   procedure Set_Navigation_Layer_Value
     (Self         : Godot.NavigationRegion2D.NavigationRegion2D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Navigation_Layer_Value
     (Self         : Godot.NavigationRegion2D.NavigationRegion2D;
      Layer_Number : Integer) return Boolean;

   function Get_Region_Rid (Self : Godot.NavigationRegion2D.NavigationRegion2D) return Godot.RID;

   procedure Set_Enter_Cost (Self : Godot.NavigationRegion2D.NavigationRegion2D; Enter_Cost : Float);

   function Get_Enter_Cost (Self : Godot.NavigationRegion2D.NavigationRegion2D) return Float;

   procedure Set_Travel_Cost (Self : Godot.NavigationRegion2D.NavigationRegion2D; Travel_Cost : Float);

   function Get_Travel_Cost (Self : Godot.NavigationRegion2D.NavigationRegion2D) return Float;

   procedure Bake_Navigation_Polygon
     (Self      : Godot.NavigationRegion2D.NavigationRegion2D;
      On_Thread : Boolean := True);

   function Is_Baking (Self : Godot.NavigationRegion2D.NavigationRegion2D) return Boolean;

   function Get_Bounds (Self : Godot.NavigationRegion2D.NavigationRegion2D) return Godot.Rect2;

   --  Make Extended, an Ada type derived from NavigationRegion2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NavigationRegion2D.NavigationRegion2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Draw :
        access procedure
          (Self : in out Extended) := null;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.NavigationRegion2D;
