--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AnimationNode;
with Godot.AnimationRootNode;

package Godot.AnimationNodeBlendSpace2D is

   type AnimationNodeBlendSpace2D is new Godot.AnimationRootNode.AnimationRootNode with null record;

   type BlendMode is
     (BLEND_MODE_INTERPOLATED,
      BLEND_MODE_DISCRETE,
      BLEND_MODE_DISCRETE_CARRY);
   for BlendMode use
     (BLEND_MODE_INTERPOLATED => 0,
      BLEND_MODE_DISCRETE => 1,
      BLEND_MODE_DISCRETE_CARRY => 2);
   for BlendMode'Size use 64;

   type SyncMode is
     (SYNC_MODE_NONE,
      SYNC_MODE_INDEPENDENT,
      SYNC_MODE_CYCLIC_MUTABLE,
      SYNC_MODE_CYCLIC_CONSTANT);
   for SyncMode use
     (SYNC_MODE_NONE => 0,
      SYNC_MODE_INDEPENDENT => 1,
      SYNC_MODE_CYCLIC_MUTABLE => 2,
      SYNC_MODE_CYCLIC_CONSTANT => 3);
   for SyncMode'Size use 64;

   --  A new AnimationNodeBlendSpace2D, like AnimationNodeBlendSpace2D.new () in GDScript.
   function Create return AnimationNodeBlendSpace2D'Class;

   procedure Add_Blend_Point
     (Self     : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Node     : Godot.AnimationRootNode.AnimationRootNode'Class;
      Pos      : Godot.Vector2;
      At_Index : Integer := -1;
      Name     : Godot.StringName := +"");

   procedure Set_Blend_Point_Position
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer;
      Pos   : Godot.Vector2);

   function Get_Blend_Point_Position
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer) return Godot.Vector2;

   procedure Set_Blend_Point_Node
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer;
      Node  : Godot.AnimationRootNode.AnimationRootNode'Class);

   function Get_Blend_Point_Node
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer) return Godot.AnimationRootNode.AnimationRootNode'Class;

   procedure Set_Blend_Point_Name
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer;
      Name  : Godot.StringName);

   function Get_Blend_Point_Name
     (Self  : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Point : Integer) return Godot.StringName;

   function Find_Blend_Point_By_Name
     (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Name : Godot.StringName) return Integer;

   procedure Remove_Blend_Point (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Point : Integer);

   function Get_Blend_Point_Count (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Integer;

   procedure Reorder_Blend_Point
     (Self       : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      From_Index : Integer;
      To_Index   : Integer);

   procedure Add_Triangle
     (Self     : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      X        : Integer;
      Y        : Integer;
      Z        : Integer;
      At_Index : Integer := -1);

   function Get_Triangle_Point
     (Self     : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Triangle : Integer;
      Point    : Integer) return Integer;

   procedure Remove_Triangle (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Triangle : Integer);

   function Get_Triangle_Count (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Integer;

   procedure Set_Min_Space
     (Self      : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Min_Space : Godot.Vector2);

   function Get_Min_Space (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Godot.Vector2;

   procedure Set_Max_Space
     (Self      : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Max_Space : Godot.Vector2);

   function Get_Max_Space (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Godot.Vector2;

   procedure Set_Snap (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Snap : Godot.Vector2);

   function Get_Snap (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Godot.Vector2;

   procedure Set_X_Label (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Text : Godot.GString);

   function Get_X_Label (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Godot.GString;

   procedure Set_Y_Label (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Text : Godot.GString);

   function Get_Y_Label (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Godot.GString;

   procedure Set_Auto_Triangles (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Enable : Boolean);

   function Get_Auto_Triangles (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Boolean;

   procedure Set_Blend_Mode
     (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Mode : Godot.AnimationNodeBlendSpace2D.BlendMode);

   function Get_Blend_Mode
     (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D)
     return Godot.AnimationNodeBlendSpace2D.BlendMode;

   procedure Set_Use_Sync (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D; Enable : Boolean);

   function Is_Using_Sync (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Boolean;

   procedure Set_Sync_Mode
     (Self      : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Sync_Mode : Godot.AnimationNodeBlendSpace2D.SyncMode);

   function Get_Sync_Mode
     (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D)
     return Godot.AnimationNodeBlendSpace2D.SyncMode;

   procedure Set_Cyclic_Length
     (Self   : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D;
      Length : Long_Float);

   function Get_Cyclic_Length (Self : Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D) return Long_Float;

   --  Make Extended, an Ada type derived from AnimationNodeBlendSpace2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimationNodeBlendSpace2D.AnimationNodeBlendSpace2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Child_Nodes :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      Get_Parameter_List :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Get_Child_By_Name :
        access function
          (Self : in out Extended;
           Name : Godot.StringName)
          return Godot.AnimationNode.AnimationNode'Class := null;
      Get_Parameter_Default_Value :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Godot.Variant := null;
      Is_Parameter_Read_Only :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Boolean := null;
      Process :
        access function
          (Self                : in out Extended;
           Time                : Long_Float;
           Seek                : Boolean;
           Is_External_Seeking : Boolean;
           Test_Only           : Boolean)
          return Long_Float := null;
      Get_Caption :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Has_Filter :
        access function
          (Self : in out Extended)
          return Boolean := null;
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

end Godot.AnimationNodeBlendSpace2D;
