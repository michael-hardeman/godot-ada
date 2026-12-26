--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualInstance3D;
limited with Godot.InputEvent;
limited with Godot.Material;
limited with Godot.RenderingServer;

package Godot.FogVolume is

   type FogVolume is new Godot.VisualInstance3D.VisualInstance3D with null record;

   --  A new FogVolume, like FogVolume.new () in GDScript.
   function Create return FogVolume'Class;

   procedure Set_Size (Self : Godot.FogVolume.FogVolume; Size : Godot.Vector3);

   function Get_Size (Self : Godot.FogVolume.FogVolume) return Godot.Vector3;

   procedure Set_Shape (Self : Godot.FogVolume.FogVolume; Shape : Godot.RenderingServer.FogVolumeShape);

   function Get_Shape (Self : Godot.FogVolume.FogVolume) return Godot.RenderingServer.FogVolumeShape;

   procedure Set_Material (Self : Godot.FogVolume.FogVolume; Material_Value : Godot.Material.Material'Class);

   function Get_Material (Self : Godot.FogVolume.FogVolume) return Godot.Material.Material'Class;

   --  Make Extended, an Ada type derived from FogVolume, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.FogVolume.FogVolume with private;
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

end Godot.FogVolume;
