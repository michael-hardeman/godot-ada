--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualShaderNodeResizableBase;

package Godot.VisualShaderNodeFrame is

   type VisualShaderNodeFrame is new Godot.VisualShaderNodeResizableBase.VisualShaderNodeResizableBase with null record;

   --  A new VisualShaderNodeFrame, like VisualShaderNodeFrame.new () in GDScript.
   function Create return VisualShaderNodeFrame'Class;

   procedure Set_Title (Self : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame; Title : Godot.GString);

   function Get_Title (Self : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame) return Godot.GString;

   procedure Set_Tint_Color_Enabled (Self : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame; Enable : Boolean);

   function Is_Tint_Color_Enabled (Self : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame) return Boolean;

   procedure Set_Tint_Color (Self : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame; Color_Value : Godot.Color);

   function Get_Tint_Color (Self : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame) return Godot.Color;

   procedure Set_Autoshrink_Enabled (Self : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame; Enable : Boolean);

   function Is_Autoshrink_Enabled (Self : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame) return Boolean;

   procedure Add_Attached_Node (Self : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame; Node : Integer);

   procedure Remove_Attached_Node (Self : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame; Node : Integer);

   procedure Set_Attached_Nodes
     (Self           : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame;
      Attached_Nodes : Godot.PackedInt32Array);

   function Get_Attached_Nodes
     (Self : Godot.VisualShaderNodeFrame.VisualShaderNodeFrame) return Godot.PackedInt32Array;

   --  Make Extended, an Ada type derived from VisualShaderNodeFrame, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeFrame.VisualShaderNodeFrame with private;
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

end Godot.VisualShaderNodeFrame;
