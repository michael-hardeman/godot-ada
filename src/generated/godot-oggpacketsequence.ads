--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;

package Godot.OggPacketSequence is

   type OggPacketSequence is new Godot.Resource.Resource with null record;

   --  A new OggPacketSequence, like OggPacketSequence.new () in GDScript.
   function Create return OggPacketSequence'Class;

   procedure Set_Packet_Data (Self : Godot.OggPacketSequence.OggPacketSequence; Packet_Data : Godot.GArray);

   function Get_Packet_Data (Self : Godot.OggPacketSequence.OggPacketSequence) return Godot.GArray;

   procedure Set_Packet_Granule_Positions
     (Self              : Godot.OggPacketSequence.OggPacketSequence;
      Granule_Positions : Godot.PackedInt64Array);

   function Get_Packet_Granule_Positions
     (Self : Godot.OggPacketSequence.OggPacketSequence) return Godot.PackedInt64Array;

   procedure Set_Sampling_Rate (Self : Godot.OggPacketSequence.OggPacketSequence; Sampling_Rate : Float);

   function Get_Sampling_Rate (Self : Godot.OggPacketSequence.OggPacketSequence) return Float;

   function Get_Length (Self : Godot.OggPacketSequence.OggPacketSequence) return Float;

   --  Make Extended, an Ada type derived from OggPacketSequence, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OggPacketSequence.OggPacketSequence with private;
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

end Godot.OggPacketSequence;
