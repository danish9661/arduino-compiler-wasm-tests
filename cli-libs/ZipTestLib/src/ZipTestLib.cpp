#include "ZipTestLib.h"
int zip_test_magic(int x) { return (x * 3) + 7; }
int zip_test_checksum(int a, int b) { return zip_test_magic(a) + b; }
