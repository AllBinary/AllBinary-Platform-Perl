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

package org::allbinary::graphics::j2me::workarea::tools::PointsUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::j2me::workarea::tools::PointsUtil'->new() };

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::j2me::workarea::tools::PointsUtil::instance;
}


# throws Exception
sub doTransforms {
    my ($self, $pointVector, $angle, $fulcrumPoint) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::animation::VectorRotationGenerator'} // java::lang::Object::jload('org::allbinary::animation::VectorRotationGenerator'))->getInstance()->getListAtAngle($fulcrumPoint->getX(), $fulcrumPoint->getY(), $pointVector, ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->getAt(int($angle // java::lang::Object::jnpe())));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::animation::VectorRotationGenerator ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::math::AngleFactory ();
# lazy: use org::allbinary::util::BasicArrayList ();

1;

