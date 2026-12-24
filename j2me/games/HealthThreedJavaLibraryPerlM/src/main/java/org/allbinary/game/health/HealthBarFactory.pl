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

package org::allbinary::game::health::HealthBarFactory;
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


# throws Exception
sub getInstance {
    my ($self, $layerInterface, $healthInterface, $location, $direction) = @_;
        if (($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureUtil'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureUtil'))->getInstance()->isAnyThreed()) {
            my $featuredAnimationInterfaceFactoryInterfaceFactory = ($java::lang::Object::jloaded{'org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'} // java::lang::Object::jload('org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory'))->getInstance();
            my $healthBarAnimationInterfaceFactory = $featuredAnimationInterfaceFactoryInterfaceFactory->get(($org::allbinary::game::health::Health::NAME // java::lang::Object::jstatic('org::allbinary::game::health::Health', 'NAME')));
            return ($java::lang::Object::jloaded{'org::allbinary::game::health::HealthBar'} // java::lang::Object::jload('org::allbinary::game::health::HealthBar'))->new($layerInterface, $healthInterface, $healthBarAnimationInterfaceFactory->getInstanceByLocation($layerInterface, $location), $direction);
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::game::health::HealthBar'} // java::lang::Object::jload('org::allbinary::game::health::HealthBar'))->new($layerInterface, $healthInterface, ($java::lang::Object::jloaded{'org::allbinary::game::health::HealthBarTwodAnimation'} // java::lang::Object::jload('org::allbinary::game::health::HealthBarTwodAnimation'))->new($layerInterface, $location), $direction);
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureUtil ();
# lazy: use org::allbinary::animation::FeaturedAnimationInterfaceFactoryInterfaceFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::game::health::HealthBar ();
# lazy: use org::allbinary::game::health::HealthBarTwodAnimation ();
use org::allbinary::game::health::Health ();

1;

