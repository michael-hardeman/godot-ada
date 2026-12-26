--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.XRInterface;

package Godot.MobileVRInterface is

   type MobileVRInterface is new Godot.XRInterface.XRInterface with null record;

   --  A new MobileVRInterface, like MobileVRInterface.new () in GDScript.
   function Create return MobileVRInterface'Class;

   procedure Set_Eye_Height (Self : Godot.MobileVRInterface.MobileVRInterface; Eye_Height : Long_Float);

   function Get_Eye_Height (Self : Godot.MobileVRInterface.MobileVRInterface) return Long_Float;

   procedure Set_Iod (Self : Godot.MobileVRInterface.MobileVRInterface; Iod : Long_Float);

   function Get_Iod (Self : Godot.MobileVRInterface.MobileVRInterface) return Long_Float;

   procedure Set_Display_Width (Self : Godot.MobileVRInterface.MobileVRInterface; Display_Width : Long_Float);

   function Get_Display_Width (Self : Godot.MobileVRInterface.MobileVRInterface) return Long_Float;

   procedure Set_Display_To_Lens (Self : Godot.MobileVRInterface.MobileVRInterface; Display_To_Lens : Long_Float);

   function Get_Display_To_Lens (Self : Godot.MobileVRInterface.MobileVRInterface) return Long_Float;

   procedure Set_Offset_Rect (Self : Godot.MobileVRInterface.MobileVRInterface; Offset_Rect : Godot.Rect2);

   function Get_Offset_Rect (Self : Godot.MobileVRInterface.MobileVRInterface) return Godot.Rect2;

   procedure Set_Oversample (Self : Godot.MobileVRInterface.MobileVRInterface; Oversample : Long_Float);

   function Get_Oversample (Self : Godot.MobileVRInterface.MobileVRInterface) return Long_Float;

   procedure Set_K_1 (Self : Godot.MobileVRInterface.MobileVRInterface; K : Long_Float);

   function Get_K_1 (Self : Godot.MobileVRInterface.MobileVRInterface) return Long_Float;

   procedure Set_K_2 (Self : Godot.MobileVRInterface.MobileVRInterface; K : Long_Float);

   function Get_K_2 (Self : Godot.MobileVRInterface.MobileVRInterface) return Long_Float;

   function Get_Vrs_Min_Radius (Self : Godot.MobileVRInterface.MobileVRInterface) return Float;

   procedure Set_Vrs_Min_Radius (Self : Godot.MobileVRInterface.MobileVRInterface; Radius : Float);

   function Get_Vrs_Strength (Self : Godot.MobileVRInterface.MobileVRInterface) return Float;

   procedure Set_Vrs_Strength (Self : Godot.MobileVRInterface.MobileVRInterface; Strength : Float);

   --  Make Extended, an Ada type derived from MobileVRInterface, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MobileVRInterface.MobileVRInterface with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.MobileVRInterface;
