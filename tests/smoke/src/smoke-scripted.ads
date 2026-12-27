with Godot;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Properties;

--  An Ada class with methods, properties and a signal, driven by a GDScript (scripted.gd) that extends it: the
--  other side of the interop.
private package Smoke.Scripted is

   --  A class enum, with representation values that are not the positions.
   type Mode is (MODE_SLOW, MODE_FAST, MODE_TURBO);
   for Mode use (MODE_SLOW => 0, MODE_FAST => 1, MODE_TURBO => 5);

   type Boost_Table is array (Mode) of Long_Float;

   type Scripted is new Godot.Node.Node with record
      Speed   : Long_Float := 300.0;
      Health  : Long_Long_Integer := 10;
      Drag    : Long_Float := 0.25;  --  Through Scripted_Class.Floats.
      Bumps   : Natural := 0;
      Memory  : Godot.GString;
      Current : Mode := MODE_SLOW;
      Extra   : Godot.Variant;  --  The dynamic property extra.
      Boosts  : Boost_Table := [others => 0.0];  --  The indexed properties boost_mode_slow .. boost_mode_turbo.
   end record;

   --  The object callbacks of the class.
   function Image (Self : Scripted) return String;
   function Revert (Self : Scripted; Property : String; Value : out Godot.Variant) return Boolean;
   procedure Validate (Self : Scripted; Property : String; Usage : in out Godot.Global_Scope.PropertyUsageFlags);
   function Get_Extra (Self : Scripted; Property : String; Value : out Godot.Variant) return Boolean;
   function Set_Extra (Self : in out Scripted; Property : String; Value : Godot.Variant) return Boolean;
   function Extras (Self : Scripted) return Godot.Properties.Property_List;

   package Scripted_Class is new Godot.Node.Extension
     (Scripted, "AdaScripted",
      Image             => Image'Access,
      Revert_Property   => Revert'Access,
      Validate_Property => Validate'Access,
      Get_Property      => Get_Extra'Access,
      Set_Property      => Set_Extra'Access,
      Property_List     => Extras'Access);

   procedure Register;

   --  True once the GDScript has run all its checks and called script_done.
   Done : Boolean := False;

end Smoke.Scripted;
