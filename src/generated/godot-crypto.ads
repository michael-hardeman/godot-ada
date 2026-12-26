--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
limited with Godot.CryptoKey;
limited with Godot.HashingContext;
limited with Godot.X509Certificate;

package Godot.Crypto is

   type Crypto is new Godot.RefCounted.RefCounted with null record;

   --  A new Crypto, like Crypto.new () in GDScript.
   function Create return Crypto'Class;

   function Generate_Random_Bytes (Self : Godot.Crypto.Crypto; Size : Integer) return Godot.PackedByteArray;

   function Generate_Rsa (Self : Godot.Crypto.Crypto; Size : Integer) return Godot.CryptoKey.CryptoKey'Class;

   function Generate_Self_Signed_Certificate
     (Self        : Godot.Crypto.Crypto;
      Key         : Godot.CryptoKey.CryptoKey'Class;
      Issuer_Name : Godot.GString := +"CN=myserver,O=myorganisation,C=IT";
      Not_Before  : Godot.GString := +"20140101000000";
      Not_After   : Godot.GString := +"20340101000000") return Godot.X509Certificate.X509Certificate'Class;

   function Sign
     (Self      : Godot.Crypto.Crypto;
      Hash_Type : Godot.HashingContext.HashType;
      Hash      : Godot.PackedByteArray;
      Key       : Godot.CryptoKey.CryptoKey'Class) return Godot.PackedByteArray;

   function Verify
     (Self      : Godot.Crypto.Crypto;
      Hash_Type : Godot.HashingContext.HashType;
      Hash      : Godot.PackedByteArray;
      Signature : Godot.PackedByteArray;
      Key       : Godot.CryptoKey.CryptoKey'Class) return Boolean;

   function Encrypt
     (Self      : Godot.Crypto.Crypto;
      Key       : Godot.CryptoKey.CryptoKey'Class;
      Plaintext : Godot.PackedByteArray) return Godot.PackedByteArray;

   function Decrypt
     (Self       : Godot.Crypto.Crypto;
      Key        : Godot.CryptoKey.CryptoKey'Class;
      Ciphertext : Godot.PackedByteArray) return Godot.PackedByteArray;

   function Hmac_Digest
     (Self      : Godot.Crypto.Crypto;
      Hash_Type : Godot.HashingContext.HashType;
      Key       : Godot.PackedByteArray;
      Msg       : Godot.PackedByteArray) return Godot.PackedByteArray;

   function Constant_Time_Compare
     (Self     : Godot.Crypto.Crypto;
      Trusted  : Godot.PackedByteArray;
      Received : Godot.PackedByteArray) return Boolean;

   --  Make Extended, an Ada type derived from Crypto, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Crypto.Crypto with private;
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

end Godot.Crypto;
