#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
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

package org::allbinary::logic::string::StringValidationJSEUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';



sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub isBlank {
    my ($class, $string) = @_;
        my $len = length($string);
        for (my $i = 0; $i < $len; $i++) {
            my $c = (($i) >= 0 && ($i) < length($string) ? substr($string, $i, 1) : java::lang::Object::jsioobe($i, $string));
            if (($c =~ /^\s$/) == 0) {
                return 0;
            }
        }
        return 1;
}

use java::lang::Object ();

1;

