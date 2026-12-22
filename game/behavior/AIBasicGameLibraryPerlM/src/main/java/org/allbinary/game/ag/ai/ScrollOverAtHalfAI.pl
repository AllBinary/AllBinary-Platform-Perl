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

package org::allbinary::game::ag::ai::ScrollOverAtHalfAI;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::ai::BasicAI';



sub new {
    my ($class, $ownerLayerInterface, $gameInput) = @_;
    my $self = $class->SUPER::new($ownerLayerInterface, $gameInput);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub processAI {
    my ($self, $allBinaryLayerManager) = @_;
    return $self->SUPER::processAI(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager'))) && __PACKAGE__->can('SUPER::processAI');
        my $ownerLayerInterface = $self->getOwnerLayerInterface();
        my $x = $ownerLayerInterface->getXP();
        my $y = $ownerLayerInterface->getYP();
        my $halfWidth = $ownerLayerInterface->getHalfWidth();
        my $halfHeight = $ownerLayerInterface->getHalfHeight();
        my $displayInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
        if ($x > (((($displayInfo->getLastWidth() - $halfWidth) & 4294967295) ^ 2147483648) - 2147483648)) {
            $ownerLayerInterface->setPosition((((($halfWidth + 1) & 4294967295) ^ 2147483648) - 2147483648), $y, $ownerLayerInterface->getZP());
        }
        if ($y > (((($displayInfo->getLastHeight() - $halfHeight) & 4294967295) ^ 2147483648) - 2147483648)) {
            $ownerLayerInterface->setPosition($x, (((($halfHeight + 1) & 4294967295) ^ 2147483648) - 2147483648), $ownerLayerInterface->getZP());
        }
        if ($x < ((((-($halfWidth)) & 4294967295) ^ 2147483648) - 2147483648)) {
            $ownerLayerInterface->setPosition((((($displayInfo->getLastWidth() - $halfWidth) & 4294967295) ^ 2147483648) - 2147483648), $y, $ownerLayerInterface->getZP());
        }
        if ($y < ((((-($halfHeight)) & 4294967295) ^ 2147483648) - 2147483648)) {
            $ownerLayerInterface->setPosition($x, (((($displayInfo->getLastHeight() - $halfHeight) & 4294967295) ^ 2147483648) - 2147483648), $ownerLayerInterface->getZP());
        }
}

use java::lang::Object ();
use org::allbinary::game::ai::BasicAI ();
# lazy: use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();

1;

