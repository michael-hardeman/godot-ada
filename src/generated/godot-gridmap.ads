--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node3D;
with Godot.Signals;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.MeshLibrary;
limited with Godot.PhysicsMaterial;
limited with Godot.Resource;

package Godot.GridMap is

   type GridMap is new Godot.Node3D.Node3D with null record;

   INVALID_CELL_ITEM : constant := -1;

   type DebugVisibilityMode is
     (DEBUG_VISIBILITY_MODE_DEFAULT,
      DEBUG_VISIBILITY_MODE_FORCE_SHOW,
      DEBUG_VISIBILITY_MODE_FORCE_HIDE);
   for DebugVisibilityMode use
     (DEBUG_VISIBILITY_MODE_DEFAULT => 0,
      DEBUG_VISIBILITY_MODE_FORCE_SHOW => 1,
      DEBUG_VISIBILITY_MODE_FORCE_HIDE => 2);
   for DebugVisibilityMode'Size use 64;

   --  A new GridMap, like GridMap.new () in GDScript.
   function Create return GridMap'Class;

   procedure Set_Collision_Layer (Self : Godot.GridMap.GridMap; Layer : Interfaces.Unsigned_32);

   function Get_Collision_Layer (Self : Godot.GridMap.GridMap) return Interfaces.Unsigned_32;

   procedure Set_Collision_Mask (Self : Godot.GridMap.GridMap; Mask : Interfaces.Unsigned_32);

   function Get_Collision_Mask (Self : Godot.GridMap.GridMap) return Interfaces.Unsigned_32;

   procedure Set_Collision_Mask_Value
     (Self         : Godot.GridMap.GridMap;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Collision_Mask_Value (Self : Godot.GridMap.GridMap; Layer_Number : Integer) return Boolean;

   procedure Set_Collision_Layer_Value
     (Self         : Godot.GridMap.GridMap;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Collision_Layer_Value (Self : Godot.GridMap.GridMap; Layer_Number : Integer) return Boolean;

   procedure Set_Collision_Priority (Self : Godot.GridMap.GridMap; Priority : Float);

   function Get_Collision_Priority (Self : Godot.GridMap.GridMap) return Float;

   procedure Set_Collision_Visibility_Mode
     (Self            : Godot.GridMap.GridMap;
      Visibility_Mode : Godot.GridMap.DebugVisibilityMode);

   function Get_Collision_Visibility_Mode (Self : Godot.GridMap.GridMap) return Godot.GridMap.DebugVisibilityMode;

   procedure Set_Physics_Material
     (Self     : Godot.GridMap.GridMap;
      Material : Godot.PhysicsMaterial.PhysicsMaterial'Class);

   function Get_Physics_Material (Self : Godot.GridMap.GridMap) return Godot.PhysicsMaterial.PhysicsMaterial'Class;

   procedure Set_Bake_Navigation (Self : Godot.GridMap.GridMap; Bake_Navigation : Boolean);

   function Is_Baking_Navigation (Self : Godot.GridMap.GridMap) return Boolean;

   procedure Set_Navigation_Map (Self : Godot.GridMap.GridMap; Navigation_Map : Godot.RID);

   function Get_Navigation_Map (Self : Godot.GridMap.GridMap) return Godot.RID;

   procedure Set_Mesh_Library (Self : Godot.GridMap.GridMap; Mesh_Library : Godot.MeshLibrary.MeshLibrary'Class);

   function Get_Mesh_Library (Self : Godot.GridMap.GridMap) return Godot.MeshLibrary.MeshLibrary'Class;

   procedure Set_Cell_Size (Self : Godot.GridMap.GridMap; Size : Godot.Vector3);

   function Get_Cell_Size (Self : Godot.GridMap.GridMap) return Godot.Vector3;

   procedure Set_Cell_Scale (Self : Godot.GridMap.GridMap; Scale : Float);

   function Get_Cell_Scale (Self : Godot.GridMap.GridMap) return Float;

   procedure Set_Octant_Size (Self : Godot.GridMap.GridMap; Size : Integer);

   function Get_Octant_Size (Self : Godot.GridMap.GridMap) return Integer;

   procedure Set_Cell_Item
     (Self        : Godot.GridMap.GridMap;
      Position    : Godot.Vector3i;
      Item        : Integer;
      Orientation : Integer := 0);

   function Get_Cell_Item (Self : Godot.GridMap.GridMap; Position : Godot.Vector3i) return Integer;

   function Get_Cell_Item_Orientation (Self : Godot.GridMap.GridMap; Position : Godot.Vector3i) return Integer;

   function Get_Cell_Item_Basis (Self : Godot.GridMap.GridMap; Position : Godot.Vector3i) return Godot.Basis;

   function Get_Basis_With_Orthogonal_Index (Self : Godot.GridMap.GridMap; Index : Integer) return Godot.Basis;

   function Get_Orthogonal_Index_From_Basis (Self : Godot.GridMap.GridMap; Basis_Value : Godot.Basis) return Integer;

   function Local_To_Map (Self : Godot.GridMap.GridMap; Local_Position : Godot.Vector3) return Godot.Vector3i;

   function Map_To_Local (Self : Godot.GridMap.GridMap; Map_Position : Godot.Vector3i) return Godot.Vector3;

   procedure Resource_Changed (Self : Godot.GridMap.GridMap; Resource_Value : Godot.Resource.Resource'Class);

   procedure Set_Center_X (Self : Godot.GridMap.GridMap; Enable : Boolean);

   function Get_Center_X (Self : Godot.GridMap.GridMap) return Boolean;

   procedure Set_Center_Y (Self : Godot.GridMap.GridMap; Enable : Boolean);

   function Get_Center_Y (Self : Godot.GridMap.GridMap) return Boolean;

   procedure Set_Center_Z (Self : Godot.GridMap.GridMap; Enable : Boolean);

   function Get_Center_Z (Self : Godot.GridMap.GridMap) return Boolean;

   procedure Clear (Self : Godot.GridMap.GridMap);

   --  Godot types: the result is Array[Vector3i].
   function Get_Used_Cells (Self : Godot.GridMap.GridMap) return Godot.GArray;

   --  Godot types: the result is Array[Vector3i].
   function Get_Used_Cells_By_Item (Self : Godot.GridMap.GridMap; Item : Integer) return Godot.GArray;

   --  Godot types: the result is Array[Vector3i].
   function Get_Used_Octants (Self : Godot.GridMap.GridMap) return Godot.GArray;

   --  Godot types: the result is Array[Vector3i].
   function Get_Used_Octants_By_Item (Self : Godot.GridMap.GridMap; Item : Integer) return Godot.GArray;

   --  Godot types: the result is Array[Vector3i].
   function Get_Used_Cells_In_Octant
     (Self          : Godot.GridMap.GridMap;
      Octant_Coords : Godot.Vector3i) return Godot.GArray;

   --  Godot types: the result is Array[Vector3i].
   function Get_Used_Cells_In_Octant_By_Item
     (Self          : Godot.GridMap.GridMap;
      Octant_Coords : Godot.Vector3i;
      Item          : Integer) return Godot.GArray;

   --  Godot types: the result is Array[Vector3i].
   function Get_Octants_In_Bounds (Self : Godot.GridMap.GridMap; Bounds : Godot.AABB) return Godot.GArray;

   --  Godot types: the result is Array[Vector3i].
   function Get_Used_Octants_In_Bounds (Self : Godot.GridMap.GridMap; Bounds : Godot.AABB) return Godot.GArray;

   function Get_Octant_Coords_From_Cell_Coords
     (Self        : Godot.GridMap.GridMap;
      Cell_Coords : Godot.Vector3i) return Godot.Vector3i;

   function Get_Meshes (Self : Godot.GridMap.GridMap) return Godot.GArray;

   function Get_Bake_Meshes (Self : Godot.GridMap.GridMap) return Godot.GArray;

   function Get_Bake_Mesh_Instance (Self : Godot.GridMap.GridMap; Idx : Integer) return Godot.RID;

   procedure Clear_Baked_Meshes (Self : Godot.GridMap.GridMap);

   procedure Make_Baked_Meshes
     (Self                   : Godot.GridMap.GridMap;
      Gen_Lightmap_Uv        : Boolean := False;
      Lightmap_Uv_Texel_Size : Float := 0.1);

   procedure Set_Debug_Show_Octants (Self : Godot.GridMap.GridMap; Enable : Boolean);

   function Get_Debug_Show_Octants (Self : Godot.GridMap.GridMap) return Boolean;

   procedure Set_Debug_Octant_Color (Self : Godot.GridMap.GridMap; Color_Value : Godot.Color);

   function Get_Debug_Octant_Color (Self : Godot.GridMap.GridMap) return Godot.Color;

   --  Make Extended, an Ada type derived from GridMap, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GridMap.GridMap with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "GridMap", Runs_In_Editor, Notification);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.GridMap;
