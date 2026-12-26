--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualShaderNodeParameter;

package Godot.VisualShaderNodeBooleanParameter is

   type VisualShaderNodeBooleanParameter is new Godot.VisualShaderNodeParameter.VisualShaderNodeParameter
     with null record;

   --  A new VisualShaderNodeBooleanParameter, like VisualShaderNodeBooleanParameter.new () in GDScript.
   function Create return VisualShaderNodeBooleanParameter'Class;

   procedure Set_Default_Value_Enabled
     (Self    : Godot.VisualShaderNodeBooleanParameter.VisualShaderNodeBooleanParameter;
      Enabled : Boolean);

   function Is_Default_Value_Enabled
     (Self : Godot.VisualShaderNodeBooleanParameter.VisualShaderNodeBooleanParameter) return Boolean;

   procedure Set_Default_Value
     (Self  : Godot.VisualShaderNodeBooleanParameter.VisualShaderNodeBooleanParameter;
      Value : Boolean);

   function Get_Default_Value
     (Self : Godot.VisualShaderNodeBooleanParameter.VisualShaderNodeBooleanParameter) return Boolean;

   --  Make Extended, an Ada type derived from VisualShaderNodeBooleanParameter, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeBooleanParameter.VisualShaderNodeBooleanParameter with private;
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

end Godot.VisualShaderNodeBooleanParameter;
