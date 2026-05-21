#!/usr/bin/env perl
# Translate a .sy file to a C file that gcc can compile.
# Handles:
#   - `const int NAME = VAL;`  → `#define NAME (VAL)` (only when value is a simple literal/expr)
#   - otherwise the .sy is legal C.
use strict;
use warnings;
my $in = $ARGV[0] or die "usage: sy2c.pl in.sy > out.c";
open my $fh, '<', $in or die $!;
my $src = do { local $/; <$fh> };

# Find `const int NAME = ...;` at file scope. Heuristic: only replace
# top-level (no leading whitespace before `const`) with literal/const-expr RHS.
my @defines;
$src =~ s{
    ^ [ \t]* const [ \t]+ (int|float) [ \t]+ (\w+) [ \t]* = [ \t]* ([^;]+) ;
}{
    my ($ty, $nm, $val) = ($1, $2, $3);
    push @defines, "#define $nm ($val)";
    "// const $ty $nm = $val;   // promoted to #define"
}mgex;

print "#include \"sylib.h\"\n";
print join("\n", @defines), "\n\n";
print $src;
