--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.OpenXRAction;
limited with Godot.OpenXRActionBindingModifier;

package Godot.OpenXRIPBinding is

   type OpenXRIPBinding is new Godot.Resource.Resource with null record;

   --  A new OpenXRIPBinding, like OpenXRIPBinding.new () in GDScript.
   function Create return OpenXRIPBinding'Class;

   procedure Set_Action
     (Self   : Godot.OpenXRIPBinding.OpenXRIPBinding;
      Action : Godot.OpenXRAction.OpenXRAction'Class);

   function Get_Action (Self : Godot.OpenXRIPBinding.OpenXRIPBinding) return Godot.OpenXRAction.OpenXRAction'Class;

   procedure Set_Binding_Path (Self : Godot.OpenXRIPBinding.OpenXRIPBinding; Binding_Path : Godot.GString);

   function Get_Binding_Path (Self : Godot.OpenXRIPBinding.OpenXRIPBinding) return Godot.GString;

   function Get_Binding_Modifier_Count (Self : Godot.OpenXRIPBinding.OpenXRIPBinding) return Integer;

   function Get_Binding_Modifier
     (Self  : Godot.OpenXRIPBinding.OpenXRIPBinding;
      Index : Integer) return Godot.OpenXRActionBindingModifier.OpenXRActionBindingModifier'Class;

   procedure Set_Binding_Modifiers (Self : Godot.OpenXRIPBinding.OpenXRIPBinding; Binding_Modifiers : Godot.GArray);

   function Get_Binding_Modifiers (Self : Godot.OpenXRIPBinding.OpenXRIPBinding) return Godot.GArray;

   procedure Set_Paths (Self : Godot.OpenXRIPBinding.OpenXRIPBinding; Paths : Godot.PackedStringArray);

   function Get_Paths (Self : Godot.OpenXRIPBinding.OpenXRIPBinding) return Godot.PackedStringArray;

   function Get_Path_Count (Self : Godot.OpenXRIPBinding.OpenXRIPBinding) return Integer;

   function Has_Path (Self : Godot.OpenXRIPBinding.OpenXRIPBinding; Path : Godot.GString) return Boolean;

   procedure Add_Path (Self : Godot.OpenXRIPBinding.OpenXRIPBinding; Path : Godot.GString);

   procedure Remove_Path (Self : Godot.OpenXRIPBinding.OpenXRIPBinding; Path : Godot.GString);

   --  Make Extended, an Ada type derived from OpenXRIPBinding, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRIPBinding.OpenXRIPBinding with private;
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

end Godot.OpenXRIPBinding;
