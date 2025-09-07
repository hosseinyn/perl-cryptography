# Perl cryptography project

use Crypt::Blowfish;

print("Perl cryptography (decrypt) : \n");

print("Enter your key string (8 char) : ");
my $entred_key = <STDIN>;
chomp $entred_key;

if (length($entred_key) != 8) {
    print("Key is not 8 char!");
    return;
}

print("Enter your encrypted string : ");
my $entred_encrypted = <STDIN>;
chomp $entred_encrypted;


my $cipher = Crypt::Blowfish->new($entred_key); 
my $decryptedtext = $cipher->decrypt(pack("H*" , $entred_encrypted));

print("Decrypted string : $decryptedtext \n ");

