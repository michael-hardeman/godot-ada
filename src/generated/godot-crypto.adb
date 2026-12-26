--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CryptoKey;
with Godot.HashingContext;
with Godot.Runtime;
with Godot.X509Certificate;
with Interfaces;
with System;

package body Godot.Crypto is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Crypto.Crypto do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Crypto'Class is
   begin
      return Crypto'Class (Runtime.Construct_Object ("Crypto", Crypto'Tag));
   end Create;

   Generate_Random_Bytes_Bind : Runtime.Method_Cache;

   function Generate_Random_Bytes (Self : Godot.Crypto.Crypto; Size : Integer) return Godot.PackedByteArray is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Generate_Random_Bytes_Bind, "Crypto", "generate_random_bytes", 47165747,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Generate_Random_Bytes;

   Generate_Rsa_Bind : Runtime.Method_Cache;

   function Generate_Rsa (Self : Godot.Crypto.Crypto; Size : Integer) return Godot.CryptoKey.CryptoKey'Class is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Generate_Rsa_Bind, "Crypto", "generate_rsa", 1237515462, Runtime.Not_Null (Godot.Handle (Self)),
         [Size_Argument'Address], Result'Address);
      return Godot.CryptoKey.CryptoKey'Class (Runtime.Wrap (Result, Godot.CryptoKey.CryptoKey'Tag, Owned => True));
   end Generate_Rsa;

   Generate_Self_Signed_Certificate_Bind : Runtime.Method_Cache;

   function Generate_Self_Signed_Certificate
     (Self        : Godot.Crypto.Crypto;
      Key         : Godot.CryptoKey.CryptoKey'Class;
      Issuer_Name : Godot.GString := "CN=myserver,O=myorganisation,C=IT";
      Not_Before  : Godot.GString := "20140101000000";
      Not_After   : Godot.GString := "20340101000000") return Godot.X509Certificate.X509Certificate'Class is
      Key_Argument : aliased constant System.Address := Godot.Handle (Key);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Generate_Self_Signed_Certificate_Bind, "Crypto", "generate_self_signed_certificate", 492266173,
         Runtime.Not_Null (Godot.Handle (Self)), [Key_Argument'Address, Issuer_Name.Value.Native'Address,
         Not_Before.Value.Native'Address, Not_After.Value.Native'Address], Result'Address);
      return Godot.X509Certificate.X509Certificate'Class (Runtime.Wrap (Result,
         Godot.X509Certificate.X509Certificate'Tag, Owned => True));
   end Generate_Self_Signed_Certificate;

   Sign_Bind : Runtime.Method_Cache;

   function Sign
     (Self      : Godot.Crypto.Crypto;
      Hash_Type : Godot.HashingContext.HashType;
      Hash      : Godot.PackedByteArray;
      Key       : Godot.CryptoKey.CryptoKey'Class) return Godot.PackedByteArray is
      Hash_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.HashingContext.HashType'Enum_Rep (Hash_Type);
      Key_Argument : aliased constant System.Address := Godot.Handle (Key);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Sign_Bind, "Crypto", "sign", 1673662703, Runtime.Not_Null (Godot.Handle (Self)),
         [Hash_Type_Argument'Address, Hash.Value.Native'Address, Key_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Sign;

   Verify_Bind : Runtime.Method_Cache;

   function Verify
     (Self      : Godot.Crypto.Crypto;
      Hash_Type : Godot.HashingContext.HashType;
      Hash      : Godot.PackedByteArray;
      Signature : Godot.PackedByteArray;
      Key       : Godot.CryptoKey.CryptoKey'Class) return Boolean is
      Hash_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.HashingContext.HashType'Enum_Rep (Hash_Type);
      Key_Argument : aliased constant System.Address := Godot.Handle (Key);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Verify_Bind, "Crypto", "verify", 2805902225, Runtime.Not_Null (Godot.Handle (Self)),
         [Hash_Type_Argument'Address, Hash.Value.Native'Address, Signature.Value.Native'Address,
         Key_Argument'Address], Result'Address);
      return Result /= 0;
   end Verify;

   Encrypt_Bind : Runtime.Method_Cache;

   function Encrypt
     (Self      : Godot.Crypto.Crypto;
      Key       : Godot.CryptoKey.CryptoKey'Class;
      Plaintext : Godot.PackedByteArray) return Godot.PackedByteArray is
      Key_Argument : aliased constant System.Address := Godot.Handle (Key);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Encrypt_Bind, "Crypto", "encrypt", 2361793670, Runtime.Not_Null (Godot.Handle (Self)),
         [Key_Argument'Address, Plaintext.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Encrypt;

   Decrypt_Bind : Runtime.Method_Cache;

   function Decrypt
     (Self       : Godot.Crypto.Crypto;
      Key        : Godot.CryptoKey.CryptoKey'Class;
      Ciphertext : Godot.PackedByteArray) return Godot.PackedByteArray is
      Key_Argument : aliased constant System.Address := Godot.Handle (Key);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Decrypt_Bind, "Crypto", "decrypt", 2361793670, Runtime.Not_Null (Godot.Handle (Self)),
         [Key_Argument'Address, Ciphertext.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Decrypt;

   Hmac_Digest_Bind : Runtime.Method_Cache;

   function Hmac_Digest
     (Self      : Godot.Crypto.Crypto;
      Hash_Type : Godot.HashingContext.HashType;
      Key       : Godot.PackedByteArray;
      Msg       : Godot.PackedByteArray) return Godot.PackedByteArray is
      Hash_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.HashingContext.HashType'Enum_Rep (Hash_Type);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Hmac_Digest_Bind, "Crypto", "hmac_digest", 2368951203, Runtime.Not_Null (Godot.Handle (Self)),
         [Hash_Type_Argument'Address, Key.Value.Native'Address, Msg.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Hmac_Digest;

   Constant_Time_Compare_Bind : Runtime.Method_Cache;

   function Constant_Time_Compare
     (Self     : Godot.Crypto.Crypto;
      Trusted  : Godot.PackedByteArray;
      Received : Godot.PackedByteArray) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Constant_Time_Compare_Bind, "Crypto", "constant_time_compare", 1024142237,
         Runtime.Not_Null (Godot.Handle (Self)), [Trusted.Value.Native'Address, Received.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Constant_Time_Compare;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Crypto", Godot.Crypto.Crypto'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Crypto;
