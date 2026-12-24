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

package org::allbinary::game::ag::ai::TopUBoundBounceAIFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'java::lang::Object','org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface';


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


# throws Exception
sub getInstance {
    my ($self, $hashtable, $ownerLayerInterface, $gameInput) = @_;
        my $velocityInterfaceCompositeInterface = $ownerLayerInterface;
        my $velocityInterface = $velocityInterfaceCompositeInterface->getVelocityProperties();
        my $maxDistancePerTick = (do { use integer; $velocityInterface->getMaxForwardVelocity() >> (($velocityInterface->getVelocityXBasicDecimalP()->getScaledFactor()) & 31) });
        my $halfWidth = (((((((($ownerLayerInterface->getWidth() * 2) & 4294967295) ^ 2147483648) - 2147483648) + $maxDistancePerTick + 1) & 4294967295) ^ 2147483648) - 2147483648);
        my $halfHeight = (((((((($ownerLayerInterface->getHeight() * 2) & 4294967295) ^ 2147483648) - 2147483648) + $maxDistancePerTick + 1) & 4294967295) ^ 2147483648) - 2147483648);
        my $point = ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->createXY($halfWidth, (((($halfHeight + 60) & 4294967295) ^ 2147483648) - 2147483648));
        my $displayInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
        my $rectangle = ($java::lang::Object::jloaded{'org::allbinary::graphics::Rectangle'} // java::lang::Object::jload('org::allbinary::graphics::Rectangle'))->new($point, ((((($displayInfo->getLastWidth() - $halfWidth - $point->getX()) & 4294967295) ^ 2147483648) - 2147483648)), ((((($displayInfo->getLastHeight() - $halfHeight - $point->getY()) & 4294967295) ^ 2147483648) - 2147483648)));
        return ($java::lang::Object::jloaded{'org::allbinary::game::ag::ai::BoundBounceAI'} // java::lang::Object::jload('org::allbinary::game::ag::ai::BoundBounceAI'))->new($ownerLayerInterface, $gameInput, ($java::lang::Object::jloaded{'org::allbinary::bounds::TopULayerBounds'} // java::lang::Object::jload('org::allbinary::bounds::TopULayerBounds'))->new($rectangle), ($java::lang::Object::jloaded{'org::allbinary::game::ag::ai::ReverseVelocityBoundsVisitor'} // java::lang::Object::jload('org::allbinary::game::ag::ai::ReverseVelocityBoundsVisitor'))->new($ownerLayerInterface));
}

use java::lang::Object ();
# lazy: use org::allbinary::ai::ArtificialIntelligenceInterface ();
# lazy: use org::allbinary::bounds::TopULayerBounds ();
use org::allbinary::game::ai::ArtificialIntelligenceInterfaceFactoryInterface ();
# lazy: use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::game::physics::velocity::VelocityInterface ();
# lazy: use org::allbinary::game::physics::velocity::VelocityInterfaceCompositeInterface ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::game::ag::ai::BoundBounceAI ();
# lazy: use org::allbinary::game::ag::ai::ReverseVelocityBoundsVisitor ();

1;

