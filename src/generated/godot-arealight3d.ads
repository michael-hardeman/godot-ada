--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Light3D;
limited with Godot.InputEvent;
limited with Godot.Texture2D;

package Godot.AreaLight3D is

   type AreaLight3D is new Godot.Light3D.Light3D with null record;

   --  A new AreaLight3D, like AreaLight3D.new () in GDScript.
   function Create return AreaLight3D'Class;

   procedure Set_Area_Texture (Self : Godot.AreaLight3D.AreaLight3D; Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Area_Texture (Self : Godot.AreaLight3D.AreaLight3D) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Area_Size (Self : Godot.AreaLight3D.AreaLight3D; Area_Size : Godot.Vector2);

   function Get_Area_Size (Self : Godot.AreaLight3D.AreaLight3D) return Godot.Vector2;

   procedure Set_Area_Normalize_Energy (Self : Godot.AreaLight3D.AreaLight3D; Enable : Boolean);

   function Is_Area_Normalizing_Energy (Self : Godot.AreaLight3D.AreaLight3D) return Boolean;

   --  Make Extended, an Ada type derived from AreaLight3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AreaLight3D.AreaLight3D with private;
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

end Godot.AreaLight3D;
