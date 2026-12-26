--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualShaderNodeResizableBase;

package Godot.VisualShaderNodeGroupBase is

   type VisualShaderNodeGroupBase is new Godot.VisualShaderNodeResizableBase.VisualShaderNodeResizableBase
     with null record;

   procedure Set_Inputs (Self : Godot.VisualShaderNodeGroupBase.VisualShaderNodeGroupBase; Inputs : Godot.GString);

   function Get_Inputs (Self : Godot.VisualShaderNodeGroupBase.VisualShaderNodeGroupBase) return Godot.GString;

   procedure Set_Outputs (Self : Godot.VisualShaderNodeGroupBase.VisualShaderNodeGroupBase; Outputs : Godot.GString);

   function Get_Outputs (Self : Godot.VisualShaderNodeGroupBase.VisualShaderNodeGroupBase) return Godot.GString;

   function Is_Valid_Port_Name
     (Self : Godot.VisualShaderNodeGroupBase.VisualShaderNodeGroupBase;
      Name : Godot.GString) return Boolean;

   procedure Add_Input_Port
     (Self       : Godot.VisualShaderNodeGroupBase.VisualShaderNodeGroupBase;
      Id         : Integer;
      Type_Value : Integer;
      Name       : Godot.GString);

   procedure Remove_Input_Port (Self : Godot.VisualShaderNodeGroupBase.VisualShaderNodeGroupBase; Id : Integer);

   function Get_Input_Port_Count (Self : Godot.VisualShaderNodeGroupBase.VisualShaderNodeGroupBase) return Integer;

   function Has_Input_Port
     (Self : Godot.VisualShaderNodeGroupBase.VisualShaderNodeGroupBase;
      Id   : Integer) return Boolean;

   procedure Clear_Input_Ports (Self : Godot.VisualShaderNodeGroupBase.VisualShaderNodeGroupBase);

   procedure Add_Output_Port
     (Self       : Godot.VisualShaderNodeGroupBase.VisualShaderNodeGroupBase;
      Id         : Integer;
      Type_Value : Integer;
      Name       : Godot.GString);

   procedure Remove_Output_Port (Self : Godot.VisualShaderNodeGroupBase.VisualShaderNodeGroupBase; Id : Integer);

   function Get_Output_Port_Count (Self : Godot.VisualShaderNodeGroupBase.VisualShaderNodeGroupBase) return Integer;

   function Has_Output_Port
     (Self : Godot.VisualShaderNodeGroupBase.VisualShaderNodeGroupBase;
      Id   : Integer) return Boolean;

   procedure Clear_Output_Ports (Self : Godot.VisualShaderNodeGroupBase.VisualShaderNodeGroupBase);

   procedure Set_Input_Port_Name
     (Self : Godot.VisualShaderNodeGroupBase.VisualShaderNodeGroupBase;
      Id   : Integer;
      Name : Godot.GString);

   procedure Set_Input_Port_Type
     (Self       : Godot.VisualShaderNodeGroupBase.VisualShaderNodeGroupBase;
      Id         : Integer;
      Type_Value : Integer);

   procedure Set_Output_Port_Name
     (Self : Godot.VisualShaderNodeGroupBase.VisualShaderNodeGroupBase;
      Id   : Integer;
      Name : Godot.GString);

   procedure Set_Output_Port_Type
     (Self       : Godot.VisualShaderNodeGroupBase.VisualShaderNodeGroupBase;
      Id         : Integer;
      Type_Value : Integer);

   function Get_Free_Input_Port_Id (Self : Godot.VisualShaderNodeGroupBase.VisualShaderNodeGroupBase) return Integer;

   function Get_Free_Output_Port_Id (Self : Godot.VisualShaderNodeGroupBase.VisualShaderNodeGroupBase) return Integer;

   --  Make Extended, an Ada type derived from VisualShaderNodeGroupBase, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeGroupBase.VisualShaderNodeGroupBase with private;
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

end Godot.VisualShaderNodeGroupBase;
