# Perl cryptography project

use Crypt::Blowfish;

print("Perl cryptography (encrypt) : \n");

print("Enter your key string (8 char) : ");
my $entred_key = <STDIN>;
chomp $entred_key;

if (length($entred_key) != 8) {
    print("Key is not 8 char!");
    return;
}

print("Enter your plain string (8 char) : ");
my $entred_plaintext = <STDIN>;
chomp $entred_plaintext;

if (length($entred_plaintext) != 8) {
    print("Plaintext is not 8 char!");
    return;
}

my $cipher = Crypt::Blowfish->new($entred_key); 
my $ciphertext = $cipher->encrypt($entred_plaintext);

print("Encrypted string : " , unpack("H*" , $ciphertext));
print ("\n");

