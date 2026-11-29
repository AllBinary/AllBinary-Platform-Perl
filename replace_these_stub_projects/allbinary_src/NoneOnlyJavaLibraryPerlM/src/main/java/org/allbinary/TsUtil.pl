# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
#  
# By agreeing to this license you and any business entity you represent are 
# legally bound to the AllBinary Open License Version 1 legal agreement. 
#  
# You may obtain the AllBinary Open License Version 1 legal agreement from 
# AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
#  
# Created By: Travis Berthelot 
#   
# Generated Code Do Not Modify

#None - Do not use
package org::allbinary::TsUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::TsUtil'->new() };

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::TsUtil::instance;
}


sub hashCode {
    my ($self, $anyType) = @_;
        return unpack('l', pack('L', (java::lang::Object::jhash($anyType)) & 0xffffffff));
}


# throws InterruptedException
sub waitFor {
    my ($self, $any, $timeoutMillis) = @_;
        my $anyType = $any;
        java::lang::Object::wait($anyType, $timeoutMillis);
}


sub getRecord {
    my ($self, $anyType, $recordId) = @_;
        return [(0) x (0)];
}


sub compareTo {
    my ($self, $a, $b) = @_;
        return unpack('l', pack('L', (($a cmp $b)) & 0xffffffff));
}


sub equalIgnoreCase {
    my ($self, $a, $b) = @_;
        return (lc($a) eq lc($b));
}


sub equalsNotstring {
    my ($self, $anyType, $object2) = @_;
        return java::lang::Object::jequals($anyType, $object2);
}


sub toNumberFromChar {
    my ($self, $value) = @_;
        return unpack('l', pack('L', (ord($value)) & 0xffffffff));
}


sub toNumber {
    my ($self, $value) = @_;
        return unpack('l', pack('L', ($value) & 0xffffffff));
}


sub getByteArray {
    my ($self, $string) = @_;
        return [unpack("C*", $string)];
}


sub isItemListener {
    my ($self, $owner) = @_;
        return 0;
}


sub printAvailableMethods {
    my ($self, $anyType) = @_;
}


sub gc {
    my ($self) = @_;
        1;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::lang::System ();

1;

