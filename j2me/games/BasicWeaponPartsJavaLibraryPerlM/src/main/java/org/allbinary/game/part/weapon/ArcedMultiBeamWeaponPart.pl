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

package org::allbinary::game::part::weapon::ArcedMultiBeamWeaponPart;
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
    $self->{TOTAL_ANGLE} = ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{TOTAL_ANGLE};
}


sub new {
    my ($class, $animationInterface, $sourceLayerInterface, $weaponLayerCircularStaticPool, $total, $weaponProperties, $scoreableInterface, $relativeRelationship) = @_;
    @{$java::lang::Object::jpre{$class}}{'total', 'TOTAL_ANGLE'} = (0, 0); my $self = $class->SUPER::new($animationInterface, $sourceLayerInterface, $weaponProperties, $scoreableInterface, $relativeRelationship);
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
        my $increment = ((int((((((int(((((($self->{total} - 1) & 4294967295) ^ 2147483648) - 2147483648)) / $self->{TOTAL_ANGLE})) & 4294967295) ^ 2147483648) - 2147483648))) + 32768) % 65536 - 32768);
        my $minAngle = ((int(((((($angle - (do { use integer; ((((($increment * $self->{total}) & 4294967295) ^ 2147483648) - 2147483648)) >> 1 })) & 4294967295) ^ 2147483648) - 2147483648))) + 32768) % 65536 - 32768);
        my $next = 0;
        my $weaponLayer = undef;
        for (my $index = 0; $index < $self->{total}; $index++) {
            $weaponLayer = $self->{weaponLayerCircularStaticPool}->getInstanceWeaponLayer($self->getOwnerLayerInterface(), $self->{relativeRelationship}->getX(), $self->{relativeRelationship}->getY(), 0, ((((($minAngle + $increment) & 4294967295) ^ 2147483648) - 2147483648)), $otherAngle, $weaponProperties, $scoreableInterface);
            $allbinaryLayerManager->append($weaponLayer);
            $next = (((($next + ($increment)) & 4294967295) ^ 2147483648) - 2147483648);
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::game::combat::weapon::WeaponProperties ();
# lazy: use org::allbinary::game::layer::weapon::WeaponLayer ();
# lazy: use org::allbinary::game::layer::weapon::WeaponLayerCircularPool ();
# lazy: use org::allbinary::game::score::ScoreableInterface ();
# lazy: use org::allbinary::graphics::RelativeRelationship ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::layer::AllBinaryLayerManager ();
# lazy: use org::allbinary::math::AngleFactory ();
use org::allbinary::game::part::weapon::BasicWeaponPart ();

1;

