--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Signals;
with Godot.VisualShaderNode;
limited with Godot.Texture2D;

package Godot.VisualShaderNodeTexture is

   type VisualShaderNodeTexture is new Godot.VisualShaderNode.VisualShaderNode with null record;

   type Source is
     (SOURCE_TEXTURE,
      SOURCE_SCREEN,
      SOURCE_2D_TEXTURE,
      SOURCE_2D_NORMAL,
      SOURCE_DEPTH,
      SOURCE_PORT,
      SOURCE_3D_NORMAL,
      SOURCE_ROUGHNESS,
      SOURCE_MAX);
   for Source use
     (SOURCE_TEXTURE => 0,
      SOURCE_SCREEN => 1,
      SOURCE_2D_TEXTURE => 2,
      SOURCE_2D_NORMAL => 3,
      SOURCE_DEPTH => 4,
      SOURCE_PORT => 5,
      SOURCE_3D_NORMAL => 6,
      SOURCE_ROUGHNESS => 7,
      SOURCE_MAX => 8);
   for Source'Size use 64;

   type TextureType is
     (TYPE_DATA,
      TYPE_COLOR,
      TYPE_NORMAL_MAP,
      TYPE_MAX);
   for TextureType use
     (TYPE_DATA => 0,
      TYPE_COLOR => 1,
      TYPE_NORMAL_MAP => 2,
      TYPE_MAX => 3);
   for TextureType'Size use 64;

   --  A new VisualShaderNodeTexture, like VisualShaderNodeTexture.new () in GDScript.
   function Create return VisualShaderNodeTexture'Class;

   procedure Set_Source
     (Self  : Godot.VisualShaderNodeTexture.VisualShaderNodeTexture;
      Value : Godot.VisualShaderNodeTexture.Source);

   function Get_Source
     (Self : Godot.VisualShaderNodeTexture.VisualShaderNodeTexture) return Godot.VisualShaderNodeTexture.Source;

   procedure Set_Texture
     (Self  : Godot.VisualShaderNodeTexture.VisualShaderNodeTexture;
      Value : Godot.Texture2D.Texture2D'Class);

   function Get_Texture
     (Self : Godot.VisualShaderNodeTexture.VisualShaderNodeTexture) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Texture_Type
     (Self  : Godot.VisualShaderNodeTexture.VisualShaderNodeTexture;
      Value : Godot.VisualShaderNodeTexture.TextureType);

   function Get_Texture_Type
     (Self : Godot.VisualShaderNodeTexture.VisualShaderNodeTexture) return Godot.VisualShaderNodeTexture.TextureType;

   --  Make Extended, an Ada type derived from VisualShaderNodeTexture, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisualShaderNodeTexture.VisualShaderNodeTexture with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.VisualShaderNodeTexture;
