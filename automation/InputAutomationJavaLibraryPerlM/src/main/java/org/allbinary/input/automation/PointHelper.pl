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

package org::allbinary::input::automation::PointHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $two = 2.0;


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getCenterPoint {
    my ($class, $rectangle) = @_;
        my $x = $rectangle->getX() + $rectangle->getWidth() / $org::allbinary::input::automation::PointHelper::two;
        my $y = $rectangle->getY() + $rectangle->getHeight() / $org::allbinary::input::automation::PointHelper::two;
        return ($java::lang::Object::jloaded{'org::allbinary::input::automation::PointFactory'} // java::lang::Object::jload('org::allbinary::input::automation::PointFactory'))->getInstance(java::lang::Object::jd2i($x), java::lang::Object::jd2i($y));
}

use java::lang::Object ();
# use java::awt::Point ();
# use java::awt::Rectangle ();
# lazy: use org::allbinary::input::automation::PointFactory ();

1;

