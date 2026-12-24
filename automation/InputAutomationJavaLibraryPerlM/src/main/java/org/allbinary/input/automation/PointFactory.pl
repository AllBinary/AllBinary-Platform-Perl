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

package org::allbinary::input::automation::PointFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $pointArray = [map { [(undef) x (3000)] } 1 .. (3000)];


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class, $x, $y) = @_;
        my $point = $org::allbinary::input::automation::PointFactory::pointArray->[$x]->[$y];
        if (!defined($point)) {
            do { my $ja = $org::allbinary::input::automation::PointFactory::pointArray->[$x]; my $ji = $y; $ja->[$ji] = 'java::awt::Point'->new($x, $y) };
            $point = $org::allbinary::input::automation::PointFactory::pointArray->[$x]->[$y];
        }
        return $point;
}

use java::lang::Object ();
# use java::awt::Point ();

1;

