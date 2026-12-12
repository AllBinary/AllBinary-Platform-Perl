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

package org::allbinary::game::part::weapon::BasicProjectileWeaponPart;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::part::weapon::BasicWeaponPart';


sub _init_fields {
    my ($self) = @_;
    $self->{weaponLayerCircularStaticPool} = undef unless exists $self->{weaponLayerCircularStaticPool};
}


sub createBasicProjectileWeaponPart {
    my ($class, $animationInterface, $weaponLayerCircularStaticPool) = @_;
        return 'org::allbinary::game::part::weapon::BasicProjectileWeaponPart'->new($animationInterface, ($org::allbinary::layer::AllBinaryLayer::NULL_ALLBINARY_LAYER // java::lang::Object::jstatic('org::allbinary::layer::AllBinaryLayer', 'NULL_ALLBINARY_LAYER')), $weaponLayerCircularStaticPool, ($org::allbinary::game::combat::weapon::WeaponProperties::NULL_WEAPON_PROPERTIES // java::lang::Object::jstatic('org::allbinary::game::combat::weapon::WeaponProperties', 'NULL_WEAPON_PROPERTIES')), ($java::lang::Object::jloaded{'org::allbinary::game::score::NoScoreable'} // java::lang::Object::jload('org::allbinary::game::score::NoScoreable'))->getInstance(), ($org::allbinary::graphics::RelativeRelationship::NULL_RELATIVE_RELATIONSHIP // java::lang::Object::jstatic('org::allbinary::graphics::RelativeRelationship', 'NULL_RELATIVE_RELATIONSHIP')));
}


sub new {
    my ($class, $animationInterface, $sourceLayerInterface, $weaponLayerCircularStaticPool, $weaponProperties, $scoreableInterface, $relativeRelationship) = @_;
    my $self = $class->SUPER::new($animationInterface, $sourceLayerInterface, $weaponProperties, $scoreableInterface, $relativeRelationship);
    _init_fields($self);
        # super(...) made $self above
        $self->{weaponLayerCircularStaticPool} = $weaponLayerCircularStaticPool;
    return $self;
}


# throws Exception
sub processScore {
    my ($self, $allbinaryLayerManager, $angle, $otherAngle, $weaponProperties, $scoreableInterface) = @_;
    return $self->SUPER::processScore(@_[1..$#_]) if (@_ != 6 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::game::combat::weapon::WeaponProperties')) || (defined($_[5]) && !UNIVERSAL::isa($_[5], 'org::allbinary::game::score::ScoreableInterface'))) && __PACKAGE__->can('SUPER::processScore');
        my $weaponLayer = $self->{weaponLayerCircularStaticPool}->getInstanceWeaponLayer($self->getOwnerLayerInterface(), $self->{relativeRelationship}->getX(), $self->{relativeRelationship}->getY(), $self->{relativeRelationship}->getZ(), $angle, $otherAngle, $weaponProperties, $scoreableInterface);
        $allbinaryLayerManager->append($weaponLayer);
}

use java::lang::Object ();
# lazy: use org::allbinary::animation::Animation ();
use org::allbinary::game::combat::weapon::WeaponProperties ();
# lazy: use org::allbinary::game::layer::weapon::WeaponLayer ();
# lazy: use org::allbinary::game::layer::weapon::WeaponLayerCircularPool ();
# lazy: use org::allbinary::game::score::NoScoreable ();
# lazy: use org::allbinary::game::score::ScoreableInterface ();
use org::allbinary::graphics::RelativeRelationship ();
use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
use org::allbinary::game::part::weapon::BasicWeaponPart ();

1;

