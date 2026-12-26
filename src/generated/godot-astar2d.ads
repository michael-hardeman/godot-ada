--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.AStar2D is

   type AStar2D is new Godot.RefCounted.RefCounted with null record;

   --  A new AStar2D, like AStar2D.new () in GDScript.
   function Create return AStar2D'Class;

   function Get_Available_Point_Id (Self : Godot.AStar2D.AStar2D) return Long_Long_Integer;

   procedure Add_Point
     (Self         : Godot.AStar2D.AStar2D;
      Id           : Long_Long_Integer;
      Position     : Godot.Vector2;
      Weight_Scale : Float := 1.0);

   function Get_Point_Position (Self : Godot.AStar2D.AStar2D; Id : Long_Long_Integer) return Godot.Vector2;

   procedure Set_Point_Position
     (Self     : Godot.AStar2D.AStar2D;
      Id       : Long_Long_Integer;
      Position : Godot.Vector2);

   function Get_Point_Weight_Scale (Self : Godot.AStar2D.AStar2D; Id : Long_Long_Integer) return Float;

   procedure Set_Point_Weight_Scale
     (Self         : Godot.AStar2D.AStar2D;
      Id           : Long_Long_Integer;
      Weight_Scale : Float);

   procedure Remove_Point (Self : Godot.AStar2D.AStar2D; Id : Long_Long_Integer);

   function Has_Point (Self : Godot.AStar2D.AStar2D; Id : Long_Long_Integer) return Boolean;

   function Get_Point_Connections
     (Self : Godot.AStar2D.AStar2D;
      Id   : Long_Long_Integer) return Godot.PackedInt64Array;

   function Get_Point_Ids (Self : Godot.AStar2D.AStar2D) return Godot.PackedInt64Array;

   procedure Set_Neighbor_Filter_Enabled (Self : Godot.AStar2D.AStar2D; Enabled : Boolean);

   function Is_Neighbor_Filter_Enabled (Self : Godot.AStar2D.AStar2D) return Boolean;

   procedure Set_Point_Disabled
     (Self     : Godot.AStar2D.AStar2D;
      Id       : Long_Long_Integer;
      Disabled : Boolean := True);

   function Is_Point_Disabled (Self : Godot.AStar2D.AStar2D; Id : Long_Long_Integer) return Boolean;

   procedure Connect_Points
     (Self          : Godot.AStar2D.AStar2D;
      Id            : Long_Long_Integer;
      To_Id         : Long_Long_Integer;
      Bidirectional : Boolean := True);

   procedure Disconnect_Points
     (Self          : Godot.AStar2D.AStar2D;
      Id            : Long_Long_Integer;
      To_Id         : Long_Long_Integer;
      Bidirectional : Boolean := True);

   function Are_Points_Connected
     (Self          : Godot.AStar2D.AStar2D;
      Id            : Long_Long_Integer;
      To_Id         : Long_Long_Integer;
      Bidirectional : Boolean := True) return Boolean;

   function Get_Point_Count (Self : Godot.AStar2D.AStar2D) return Long_Long_Integer;

   function Get_Point_Capacity (Self : Godot.AStar2D.AStar2D) return Long_Long_Integer;

   procedure Reserve_Space (Self : Godot.AStar2D.AStar2D; Num_Nodes : Long_Long_Integer);

   procedure Clear (Self : Godot.AStar2D.AStar2D);

   function Get_Closest_Point
     (Self             : Godot.AStar2D.AStar2D;
      To_Position      : Godot.Vector2;
      Include_Disabled : Boolean := False) return Long_Long_Integer;

   function Get_Closest_Position_In_Segment
     (Self        : Godot.AStar2D.AStar2D;
      To_Position : Godot.Vector2) return Godot.Vector2;

   function Get_Point_Path
     (Self               : Godot.AStar2D.AStar2D;
      From_Id            : Long_Long_Integer;
      To_Id              : Long_Long_Integer;
      Allow_Partial_Path : Boolean := False) return Godot.PackedVector2Array;

   function Get_Id_Path
     (Self               : Godot.AStar2D.AStar2D;
      From_Id            : Long_Long_Integer;
      To_Id              : Long_Long_Integer;
      Allow_Partial_Path : Boolean := False) return Godot.PackedInt64Array;

   --  Make Extended, an Ada type derived from AStar2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AStar2D.AStar2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Filter_Neighbor :
        access function
          (Self        : in out Extended;
           From_Id     : Long_Long_Integer;
           Neighbor_Id : Long_Long_Integer)
          return Boolean := null;
      Estimate_Cost :
        access function
          (Self    : in out Extended;
           From_Id : Long_Long_Integer;
           End_Id  : Long_Long_Integer)
          return Float := null;
      Compute_Cost :
        access function
          (Self    : in out Extended;
           From_Id : Long_Long_Integer;
           To_Id   : Long_Long_Integer)
          return Float := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.AStar2D;
