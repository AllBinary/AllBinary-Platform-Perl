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

package org::allbinary::game::part::weapon::StraightMultiProjectileWeaponPart;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::game::part::weapon::BasicWeaponPart';


sub _init_fields {
    my ($self) = @_;
    $self->{weaponLayerCircularStaticPool} = undef unless exists $self->{weaponLayerCircularStaticPool};
    $self->{total} = 0 unless exists $self->{total};
    $self->{noDecimalTrigTable} = ($java::lang::Object::jloaded{'org::allbinary::math::NoDecimalTrigTable'} // java::lang::Object::jload('org::allbinary::math::NoDecimalTrigTable'))->getInstance();
}


sub createStraightMultiProjectileWeaponPart {
    my ($class, $animationInterface, $weaponLayerCircularStaticPool) = @_;
        return 'org::allbinary::game::part::weapon::StraightMultiProjectileWeaponPart'->new($animationInterface, ($org::allbinary::layer::AllBinaryLayer::NULL_ALLBINARY_LAYER // java::lang::Object::jstatic('org::allbinary::layer::AllBinaryLayer', 'NULL_ALLBINARY_LAYER')), $weaponLayerCircularStaticPool, 2, ($org::allbinary::game::combat::weapon::WeaponProperties::NULL_WEAPON_PROPERTIES // java::lang::Object::jstatic('org::allbinary::game::combat::weapon::WeaponProperties', 'NULL_WEAPON_PROPERTIES')), ($java::lang::Object::jloaded{'org::allbinary::game::score::NoScoreable'} // java::lang::Object::jload('org::allbinary::game::score::NoScoreable'))->getInstance(), ($org::allbinary::graphics::RelativeRelationship::NULL_RELATIVE_RELATIONSHIP // java::lang::Object::jstatic('org::allbinary::graphics::RelativeRelationship', 'NULL_RELATIVE_RELATIONSHIP')));
}


sub new {
    my ($class, $animationInterface, $sourceLayerInterface, $weaponLayerCircularStaticPool, $total, $weaponProperties, $scoreableInterface, $relativeRelationship) = @_;
    @{$java::lang::Object::jpre{$class}}{'total'} = (0); my $self = $class->SUPER::new($animationInterface, $sourceLayerInterface, $weaponProperties, $scoreableInterface, $relativeRelationship);
    _init_fields($self);
        # super(...) made $self above
        $self->{total} = $total;
        $self->{weaponLayerCircularStaticPool} = $weaponLayerCircularStaticPool;
    return $self;
}


# throws Exception
sub processScore {
    my ($self, $allbinaryLayerManager, $angle, $otherAngle, $weaponProperties, $scoreableInterface) = @_;
    return $self->SUPER::processScore(@_[1..$#_]) if (@_ != 6 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayerManager')) || (defined($_[4]) && !UNIVERSAL::isa($_[4], 'org::allbinary::game::combat::weapon::WeaponProperties')) || (defined($_[5]) && !UNIVERSAL::isa($_[5], 'org::allbinary::game::score::ScoreableInterface'))) && __PACKAGE__->can('SUPER::processScore');
        my $sourceLayerInterface = $self->getOwnerLayerInterface();
        my $reducedWidth = (int((((($sourceLayerInterface->getWidth() * 8) & 4294967295) ^ 2147483648) - 2147483648) / 10));
        my $halfWidth = (do { use integer; $reducedWidth >> 1 });
        my $x = $self->{relativeRelationship}->getX();
        my $y = $self->{relativeRelationship}->getY();
        my $sine = 0;
        my $beamX = 0;
        my $cosine = 0;
        my $beamY = 0;
        my $weaponLayer = undef;
        my $increment = ((((int($reducedWidth / ((((($self->{total} - 1) & 4294967295) ^ 2147483648) - 2147483648)))) & 4294967295) ^ 2147483648) - 2147483648);
        my $next = ((((-($halfWidth)) & 4294967295) ^ 2147483648) - 2147483648);
        for (my $index = 0; $index < $self->{total}; $index++) {
            $sine = (do { use integer; $next * $self->{noDecimalTrigTable}->sin($angle) });
            $beamX = (((((do { use integer; $sine / $self->{noDecimalTrigTable}->{SCALE} })) & 4294967295) ^ 2147483648) - 2147483648);
            $cosine = (do { use integer; $next * $self->{noDecimalTrigTable}->cos($angle) });
            $beamY = ((((-((((((do { use integer; $cosine / $self->{noDecimalTrigTable}->{SCALE} })) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
            $weaponLayer = $self->{weaponLayerCircularStaticPool}->getInstanceWeaponLayer($sourceLayerInterface, (((($x + $beamX) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $beamY) & 4294967295) ^ 2147483648) - 2147483648), 0, $angle, $otherAngle, $weaponProperties, $scoreableInterface);
            $allbinaryLayerManager->append($weaponLayer);
            $next = (((($next + ($increment)) & 4294967295) ^ 2147483648) - 2147483648);
        }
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
# lazy: use org::allbinary::math::NoDecimalTrigTable ();
use org::allbinary::game::part::weapon::BasicWeaponPart ();

1;

