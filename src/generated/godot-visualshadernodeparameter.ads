--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualShaderNode;

package Godot.VisualShaderNodeParameter is

   type VisualShaderNodeParameter is new Godot.VisualShaderNode.VisualShaderNode with null record;

   type Qualifier is
     (QUAL_NONE,
      QUAL_GLOBAL,
      QUAL_INSTANCE,
      QUAL_INSTANCE_INDEX,
      QUAL_MAX);
   for Qualifier use
     (QUAL_NONE => 0,
      QUAL_GLOBAL => 1,
      QUAL_INSTANCE => 2,
      QUAL_INSTANCE_INDEX => 3,
      QUAL_MAX => 4);
   for Qualifier'Size use 64;

   procedure Set_Parameter_Name
     (Self : Godot.VisualShaderNodeParameter.VisualShaderNodeParameter;
      Name : Godot.GString);

   function Get_Parameter_Name
     (Self : Godot.VisualShaderNodeParameter.VisualShaderNodeParameter) return Godot.GString;

   procedure Set_Qualifier
     (Self            : Godot.VisualShaderNodeParameter.VisualShaderNodeParameter;
      Qualifier_Value : Godot.VisualShaderNodeParameter.Qualifier);

   function Get_Qualifier
     (Self : Godot.VisualShaderNodeParameter.VisualShaderNodeParameter)
     return Godot.VisualShaderNodeParameter.Qualifier;

   procedure Set_Instance_Index
     (Self           : Godot.VisualShaderNodeParameter.VisualShaderNodeParameter;
      Instance_Index : Integer);

   function Get_Instance_Index (Self : Godot.VisualShaderNodeParameter.VisualShaderNodeParameter) return Integer;

   --  Make Extended, an Ada type derived from VisualShaderNodeParameter, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeParameter.VisualShaderNodeParameter with private;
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

end Godot.VisualShaderNodeParameter;
