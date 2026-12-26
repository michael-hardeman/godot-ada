--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CameraAttributes;

package Godot.CameraAttributesPractical is

   type CameraAttributesPractical is new Godot.CameraAttributes.CameraAttributes with null record;

   --  A new CameraAttributesPractical, like CameraAttributesPractical.new () in GDScript.
   function Create return CameraAttributesPractical'Class;

   procedure Set_Dof_Blur_Far_Enabled
     (Self    : Godot.CameraAttributesPractical.CameraAttributesPractical;
      Enabled : Boolean);

   function Is_Dof_Blur_Far_Enabled (Self : Godot.CameraAttributesPractical.CameraAttributesPractical) return Boolean;

   procedure Set_Dof_Blur_Far_Distance
     (Self     : Godot.CameraAttributesPractical.CameraAttributesPractical;
      Distance : Float);

   function Get_Dof_Blur_Far_Distance (Self : Godot.CameraAttributesPractical.CameraAttributesPractical) return Float;

   procedure Set_Dof_Blur_Far_Transition
     (Self     : Godot.CameraAttributesPractical.CameraAttributesPractical;
      Distance : Float);

   function Get_Dof_Blur_Far_Transition
     (Self : Godot.CameraAttributesPractical.CameraAttributesPractical) return Float;

   procedure Set_Dof_Blur_Near_Enabled
     (Self    : Godot.CameraAttributesPractical.CameraAttributesPractical;
      Enabled : Boolean);

   function Is_Dof_Blur_Near_Enabled
     (Self : Godot.CameraAttributesPractical.CameraAttributesPractical) return Boolean;

   procedure Set_Dof_Blur_Near_Distance
     (Self     : Godot.CameraAttributesPractical.CameraAttributesPractical;
      Distance : Float);

   function Get_Dof_Blur_Near_Distance
     (Self : Godot.CameraAttributesPractical.CameraAttributesPractical) return Float;

   procedure Set_Dof_Blur_Near_Transition
     (Self     : Godot.CameraAttributesPractical.CameraAttributesPractical;
      Distance : Float);

   function Get_Dof_Blur_Near_Transition
     (Self : Godot.CameraAttributesPractical.CameraAttributesPractical) return Float;

   procedure Set_Dof_Blur_Amount (Self : Godot.CameraAttributesPractical.CameraAttributesPractical; Amount : Float);

   function Get_Dof_Blur_Amount (Self : Godot.CameraAttributesPractical.CameraAttributesPractical) return Float;

   procedure Set_Auto_Exposure_Max_Sensitivity
     (Self            : Godot.CameraAttributesPractical.CameraAttributesPractical;
      Max_Sensitivity : Float);

   function Get_Auto_Exposure_Max_Sensitivity
     (Self : Godot.CameraAttributesPractical.CameraAttributesPractical) return Float;

   procedure Set_Auto_Exposure_Min_Sensitivity
     (Self            : Godot.CameraAttributesPractical.CameraAttributesPractical;
      Min_Sensitivity : Float);

   function Get_Auto_Exposure_Min_Sensitivity
     (Self : Godot.CameraAttributesPractical.CameraAttributesPractical) return Float;

   --  Make Extended, an Ada type derived from CameraAttributesPractical, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CameraAttributesPractical.CameraAttributesPractical with private;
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

end Godot.CameraAttributesPractical;
