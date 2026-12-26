--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualShaderNodeParameter;

package Godot.VisualShaderNodeFloatParameter is

   type VisualShaderNodeFloatParameter is new Godot.VisualShaderNodeParameter.VisualShaderNodeParameter
     with null record;

   type Hint is
     (HINT_NONE,
      HINT_RANGE,
      HINT_RANGE_STEP,
      HINT_MAX);
   for Hint use
     (HINT_NONE => 0,
      HINT_RANGE => 1,
      HINT_RANGE_STEP => 2,
      HINT_MAX => 3);
   for Hint'Size use 64;

   --  A new VisualShaderNodeFloatParameter, like VisualShaderNodeFloatParameter.new () in GDScript.
   function Create return VisualShaderNodeFloatParameter'Class;

   procedure Set_Hint
     (Self       : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter;
      Hint_Value : Godot.VisualShaderNodeFloatParameter.Hint);

   function Get_Hint
     (Self : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter)
     return Godot.VisualShaderNodeFloatParameter.Hint;

   procedure Set_Min (Self : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter; Value : Float);

   function Get_Min (Self : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter) return Float;

   procedure Set_Max (Self : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter; Value : Float);

   function Get_Max (Self : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter) return Float;

   procedure Set_Step (Self : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter; Value : Float);

   function Get_Step (Self : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter) return Float;

   procedure Set_Default_Value_Enabled
     (Self    : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter;
      Enabled : Boolean);

   function Is_Default_Value_Enabled
     (Self : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter) return Boolean;

   procedure Set_Default_Value
     (Self  : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter;
      Value : Float);

   function Get_Default_Value
     (Self : Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter) return Float;

   --  Make Extended, an Ada type derived from VisualShaderNodeFloatParameter, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeFloatParameter.VisualShaderNodeFloatParameter with private;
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

end Godot.VisualShaderNodeFloatParameter;
