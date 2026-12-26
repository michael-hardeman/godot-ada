--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.NavigationPathQueryParameters3D;
limited with Godot.NavigationPathQueryResult3D;

package Godot.NavigationAgent3D is

   type NavigationAgent3D is new Godot.Node.Node with null record;

   --  A new NavigationAgent3D, like NavigationAgent3D.new () in GDScript.
   function Create return NavigationAgent3D'Class;

   function Get_Rid (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.RID;

   procedure Set_Avoidance_Enabled (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean);

   function Get_Avoidance_Enabled (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   procedure Set_Path_Desired_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Desired_Distance : Float);

   function Get_Path_Desired_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Target_Desired_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Desired_Distance : Float);

   function Get_Target_Desired_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Radius (Self : Godot.NavigationAgent3D.NavigationAgent3D; Radius : Float);

   function Get_Radius (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Height (Self : Godot.NavigationAgent3D.NavigationAgent3D; Height : Float);

   function Get_Height (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Path_Height_Offset (Self : Godot.NavigationAgent3D.NavigationAgent3D; Path_Height_Offset : Float);

   function Get_Path_Height_Offset (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Use_3d_Avoidance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean);

   function Get_Use_3d_Avoidance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   procedure Set_Keep_Y_Velocity (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean);

   function Get_Keep_Y_Velocity (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   procedure Set_Neighbor_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Neighbor_Distance : Float);

   function Get_Neighbor_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Max_Neighbors (Self : Godot.NavigationAgent3D.NavigationAgent3D; Max_Neighbors : Integer);

   function Get_Max_Neighbors (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Integer;

   procedure Set_Time_Horizon_Agents (Self : Godot.NavigationAgent3D.NavigationAgent3D; Time_Horizon : Float);

   function Get_Time_Horizon_Agents (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Time_Horizon_Obstacles (Self : Godot.NavigationAgent3D.NavigationAgent3D; Time_Horizon : Float);

   function Get_Time_Horizon_Obstacles (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Max_Speed (Self : Godot.NavigationAgent3D.NavigationAgent3D; Max_Speed : Float);

   function Get_Max_Speed (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Path_Max_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Max_Speed : Float);

   function Get_Path_Max_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Navigation_Layers
     (Self              : Godot.NavigationAgent3D.NavigationAgent3D;
      Navigation_Layers : Interfaces.Unsigned_32);

   function Get_Navigation_Layers (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Interfaces.Unsigned_32;

   procedure Set_Navigation_Layer_Value
     (Self         : Godot.NavigationAgent3D.NavigationAgent3D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Navigation_Layer_Value
     (Self         : Godot.NavigationAgent3D.NavigationAgent3D;
      Layer_Number : Integer) return Boolean;

   procedure Set_Pathfinding_Algorithm
     (Self                  : Godot.NavigationAgent3D.NavigationAgent3D;
      Pathfinding_Algorithm : Godot.NavigationPathQueryParameters3D.PathfindingAlgorithm);

   function Get_Pathfinding_Algorithm
     (Self : Godot.NavigationAgent3D.NavigationAgent3D)
     return Godot.NavigationPathQueryParameters3D.PathfindingAlgorithm;

   procedure Set_Path_Postprocessing
     (Self                : Godot.NavigationAgent3D.NavigationAgent3D;
      Path_Postprocessing : Godot.NavigationPathQueryParameters3D.PathPostProcessing);

   function Get_Path_Postprocessing
     (Self : Godot.NavigationAgent3D.NavigationAgent3D)
     return Godot.NavigationPathQueryParameters3D.PathPostProcessing;

   procedure Set_Path_Metadata_Flags
     (Self  : Godot.NavigationAgent3D.NavigationAgent3D;
      Flags : Godot.NavigationPathQueryParameters3D.PathMetadataFlags);

   function Get_Path_Metadata_Flags
     (Self : Godot.NavigationAgent3D.NavigationAgent3D)
     return Godot.NavigationPathQueryParameters3D.PathMetadataFlags;

   procedure Set_Navigation_Map (Self : Godot.NavigationAgent3D.NavigationAgent3D; Navigation_Map : Godot.RID);

   function Get_Navigation_Map (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.RID;

   procedure Set_Target_Position (Self : Godot.NavigationAgent3D.NavigationAgent3D; Position : Godot.Vector3);

   function Get_Target_Position (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.Vector3;

   procedure Set_Simplify_Path (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean);

   function Get_Simplify_Path (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   procedure Set_Simplify_Epsilon (Self : Godot.NavigationAgent3D.NavigationAgent3D; Epsilon : Float);

   function Get_Simplify_Epsilon (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Path_Return_Max_Length (Self : Godot.NavigationAgent3D.NavigationAgent3D; Length : Float);

   function Get_Path_Return_Max_Length (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Path_Return_Max_Radius (Self : Godot.NavigationAgent3D.NavigationAgent3D; Radius : Float);

   function Get_Path_Return_Max_Radius (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Path_Search_Max_Polygons (Self : Godot.NavigationAgent3D.NavigationAgent3D; Max_Polygons : Integer);

   function Get_Path_Search_Max_Polygons (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Integer;

   procedure Set_Path_Search_Max_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D; Distance : Float);

   function Get_Path_Search_Max_Distance (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   function Get_Path_Length (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   function Get_Next_Path_Position (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.Vector3;

   procedure Set_Velocity_Forced (Self : Godot.NavigationAgent3D.NavigationAgent3D; Velocity : Godot.Vector3);

   procedure Set_Velocity (Self : Godot.NavigationAgent3D.NavigationAgent3D; Velocity : Godot.Vector3);

   function Get_Velocity (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.Vector3;

   function Distance_To_Target (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   function Get_Current_Navigation_Result
     (Self : Godot.NavigationAgent3D.NavigationAgent3D)
     return Godot.NavigationPathQueryResult3D.NavigationPathQueryResult3D'Class;

   function Get_Current_Navigation_Path
     (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.PackedVector3Array;

   function Get_Current_Navigation_Path_Index (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Integer;

   function Is_Target_Reached (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   function Is_Target_Reachable (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   function Is_Navigation_Finished (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   function Get_Final_Position (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.Vector3;

   procedure Set_Avoidance_Layers (Self : Godot.NavigationAgent3D.NavigationAgent3D; Layers : Interfaces.Unsigned_32);

   function Get_Avoidance_Layers (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Interfaces.Unsigned_32;

   procedure Set_Avoidance_Mask (Self : Godot.NavigationAgent3D.NavigationAgent3D; Mask : Interfaces.Unsigned_32);

   function Get_Avoidance_Mask (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Interfaces.Unsigned_32;

   procedure Set_Avoidance_Layer_Value
     (Self         : Godot.NavigationAgent3D.NavigationAgent3D;
      Layer_Number : Integer;
      Value        : Boolean);

   function Get_Avoidance_Layer_Value
     (Self         : Godot.NavigationAgent3D.NavigationAgent3D;
      Layer_Number : Integer) return Boolean;

   procedure Set_Avoidance_Mask_Value
     (Self        : Godot.NavigationAgent3D.NavigationAgent3D;
      Mask_Number : Integer;
      Value       : Boolean);

   function Get_Avoidance_Mask_Value
     (Self        : Godot.NavigationAgent3D.NavigationAgent3D;
      Mask_Number : Integer) return Boolean;

   procedure Set_Avoidance_Priority (Self : Godot.NavigationAgent3D.NavigationAgent3D; Priority : Float);

   function Get_Avoidance_Priority (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   procedure Set_Debug_Enabled (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean);

   function Get_Debug_Enabled (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   procedure Set_Debug_Use_Custom (Self : Godot.NavigationAgent3D.NavigationAgent3D; Enabled : Boolean);

   function Get_Debug_Use_Custom (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Boolean;

   procedure Set_Debug_Path_Custom_Color
     (Self        : Godot.NavigationAgent3D.NavigationAgent3D;
      Color_Value : Godot.Color);

   function Get_Debug_Path_Custom_Color (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Godot.Color;

   procedure Set_Debug_Path_Custom_Point_Size (Self : Godot.NavigationAgent3D.NavigationAgent3D; Point_Size : Float);

   function Get_Debug_Path_Custom_Point_Size (Self : Godot.NavigationAgent3D.NavigationAgent3D) return Float;

   --  Make Extended, an Ada type derived from NavigationAgent3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NavigationAgent3D.NavigationAgent3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.NavigationAgent3D;
