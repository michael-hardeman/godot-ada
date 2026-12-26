--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;

package Godot.Shape2D is

   type Shape2D is new Godot.Resource.Resource with null record;

   procedure Set_Custom_Solver_Bias (Self : Godot.Shape2D.Shape2D; Bias : Float);

   function Get_Custom_Solver_Bias (Self : Godot.Shape2D.Shape2D) return Float;

   function Collide
     (Self        : Godot.Shape2D.Shape2D;
      Local_Xform : Godot.Transform2D;
      With_Shape  : Godot.Shape2D.Shape2D'Class;
      Shape_Xform : Godot.Transform2D) return Boolean;

   function Collide_With_Motion
     (Self         : Godot.Shape2D.Shape2D;
      Local_Xform  : Godot.Transform2D;
      Local_Motion : Godot.Vector2;
      With_Shape   : Godot.Shape2D.Shape2D'Class;
      Shape_Xform  : Godot.Transform2D;
      Shape_Motion : Godot.Vector2) return Boolean;

   function Collide_And_Get_Contacts
     (Self        : Godot.Shape2D.Shape2D;
      Local_Xform : Godot.Transform2D;
      With_Shape  : Godot.Shape2D.Shape2D'Class;
      Shape_Xform : Godot.Transform2D) return Godot.PackedVector2Array;

   function Collide_With_Motion_And_Get_Contacts
     (Self         : Godot.Shape2D.Shape2D;
      Local_Xform  : Godot.Transform2D;
      Local_Motion : Godot.Vector2;
      With_Shape   : Godot.Shape2D.Shape2D'Class;
      Shape_Xform  : Godot.Transform2D;
      Shape_Motion : Godot.Vector2) return Godot.PackedVector2Array;

   procedure Draw
     (Self        : Godot.Shape2D.Shape2D;
      Canvas_Item : Godot.RID;
      Color_Value : Godot.Color);

   function Get_Rect (Self : Godot.Shape2D.Shape2D) return Godot.Rect2;

   --  Make Extended, an Ada type derived from Shape2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Shape2D.Shape2D with private;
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

end Godot.Shape2D;
