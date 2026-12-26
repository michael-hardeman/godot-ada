--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.Light3D;

package Godot.GLTFLight is

   type GLTFLight is new Godot.Resource.Resource with null record;

   --  A new GLTFLight, like GLTFLight.new () in GDScript.
   function Create return GLTFLight'Class;

   function From_Node (Light_Node : Godot.Light3D.Light3D'Class) return Godot.GLTFLight.GLTFLight'Class;

   function To_Node (Self : Godot.GLTFLight.GLTFLight) return Godot.Light3D.Light3D'Class;

   function From_Dictionary (Dictionary_Value : Godot.Dictionary) return Godot.GLTFLight.GLTFLight'Class;

   function To_Dictionary (Self : Godot.GLTFLight.GLTFLight) return Godot.Dictionary;

   function Get_Color (Self : Godot.GLTFLight.GLTFLight) return Godot.Color;

   procedure Set_Color (Self : Godot.GLTFLight.GLTFLight; Color_Value : Godot.Color);

   function Get_Intensity (Self : Godot.GLTFLight.GLTFLight) return Float;

   procedure Set_Intensity (Self : Godot.GLTFLight.GLTFLight; Intensity : Float);

   function Get_Light_Type (Self : Godot.GLTFLight.GLTFLight) return Godot.GString;

   procedure Set_Light_Type (Self : Godot.GLTFLight.GLTFLight; Light_Type : Godot.GString);

   function Get_Range (Self : Godot.GLTFLight.GLTFLight) return Float;

   procedure Set_Range (Self : Godot.GLTFLight.GLTFLight; Range_Value : Float);

   function Get_Inner_Cone_Angle (Self : Godot.GLTFLight.GLTFLight) return Float;

   procedure Set_Inner_Cone_Angle (Self : Godot.GLTFLight.GLTFLight; Inner_Cone_Angle : Float);

   function Get_Outer_Cone_Angle (Self : Godot.GLTFLight.GLTFLight) return Float;

   procedure Set_Outer_Cone_Angle (Self : Godot.GLTFLight.GLTFLight; Outer_Cone_Angle : Float);

   function Get_Additional_Data
     (Self           : Godot.GLTFLight.GLTFLight;
      Extension_Name : Godot.StringName) return Godot.Variant;

   procedure Set_Additional_Data
     (Self            : Godot.GLTFLight.GLTFLight;
      Extension_Name  : Godot.StringName;
      Additional_Data : Godot.Variant);

   --  Make Extended, an Ada type derived from GLTFLight, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFLight.GLTFLight with private;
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

end Godot.GLTFLight;
