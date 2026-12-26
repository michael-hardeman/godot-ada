--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
limited with Godot.CryptoKey;
limited with Godot.X509Certificate;

package Godot.TLSOptions is

   type TLSOptions is new Godot.RefCounted.RefCounted with null record;

   function Client
     (Trusted_Chain        : Godot.X509Certificate.X509Certificate'Class;
      Common_Name_Override : Godot.GString := +"") return Godot.TLSOptions.TLSOptions'Class;

   function Client_Unsafe
     (Trusted_Chain : Godot.X509Certificate.X509Certificate'Class) return Godot.TLSOptions.TLSOptions'Class;

   function Server
     (Key         : Godot.CryptoKey.CryptoKey'Class;
      Certificate : Godot.X509Certificate.X509Certificate'Class) return Godot.TLSOptions.TLSOptions'Class;

   function Is_Server (Self : Godot.TLSOptions.TLSOptions) return Boolean;

   function Is_Unsafe_Client (Self : Godot.TLSOptions.TLSOptions) return Boolean;

   function Get_Common_Name_Override (Self : Godot.TLSOptions.TLSOptions) return Godot.GString;

   function Get_Trusted_Ca_Chain
     (Self : Godot.TLSOptions.TLSOptions) return Godot.X509Certificate.X509Certificate'Class;

   function Get_Private_Key (Self : Godot.TLSOptions.TLSOptions) return Godot.CryptoKey.CryptoKey'Class;

   function Get_Own_Certificate
     (Self : Godot.TLSOptions.TLSOptions) return Godot.X509Certificate.X509Certificate'Class;

   --  Make Extended, an Ada type derived from TLSOptions, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TLSOptions.TLSOptions with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.TLSOptions;
