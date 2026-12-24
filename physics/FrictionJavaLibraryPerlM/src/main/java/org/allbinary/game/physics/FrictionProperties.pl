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

package org::allbinary::game::physics::FrictionProperties;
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


sub friction {
    my ($self, $velocityProperties, $nominator) = @_;
        ($org::allbinary::game::physics::velocity::DragVelocityBehavior::instance // java::lang::Object::jstatic('org::allbinary::game::physics::velocity::DragVelocityBehavior', 'instance'))->reduce($velocityProperties, $nominator, ($java::lang::Object::jloaded{'org::allbinary::game::physics::friction::FrictionData'} // java::lang::Object::jload('org::allbinary::game::physics::friction::FrictionData'))->getFrictionDenominator());
}

use java::lang::Object ();
# lazy: use org::allbinary::game::physics::friction::FrictionData ();
use org::allbinary::game::physics::velocity::DragVelocityBehavior ();
# lazy: use org::allbinary::game::physics::velocity::VelocityProperties ();

1;

