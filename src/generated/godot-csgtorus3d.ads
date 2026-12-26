--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CSGPrimitive3D;
limited with Godot.InputEvent;
limited with Godot.Material;

package Godot.CSGTorus3D is

   type CSGTorus3D is new Godot.CSGPrimitive3D.CSGPrimitive3D with null record;

   --  A new CSGTorus3D, like CSGTorus3D.new () in GDScript.
   function Create return CSGTorus3D'Class;

   procedure Set_Inner_Radius (Self : Godot.CSGTorus3D.CSGTorus3D; Radius : Float);

   function Get_Inner_Radius (Self : Godot.CSGTorus3D.CSGTorus3D) return Float;

   procedure Set_Outer_Radius (Self : Godot.CSGTorus3D.CSGTorus3D; Radius : Float);

   function Get_Outer_Radius (Self : Godot.CSGTorus3D.CSGTorus3D) return Float;

   procedure Set_Sides (Self : Godot.CSGTorus3D.CSGTorus3D; Sides : Integer);

   function Get_Sides (Self : Godot.CSGTorus3D.CSGTorus3D) return Integer;

   procedure Set_Ring_Sides (Self : Godot.CSGTorus3D.CSGTorus3D; Sides : Integer);

   function Get_Ring_Sides (Self : Godot.CSGTorus3D.CSGTorus3D) return Integer;

   procedure Set_Material (Self : Godot.CSGTorus3D.CSGTorus3D; Material_Value : Godot.Material.Material'Class);

   function Get_Material (Self : Godot.CSGTorus3D.CSGTorus3D) return Godot.Material.Material'Class;

   procedure Set_Smooth_Faces (Self : Godot.CSGTorus3D.CSGTorus3D; Smooth_Faces : Boolean);

   function Get_Smooth_Faces (Self : Godot.CSGTorus3D.CSGTorus3D) return Boolean;

   --  Make Extended, an Ada type derived from CSGTorus3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CSGTorus3D.CSGTorus3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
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

end Godot.CSGTorus3D;
