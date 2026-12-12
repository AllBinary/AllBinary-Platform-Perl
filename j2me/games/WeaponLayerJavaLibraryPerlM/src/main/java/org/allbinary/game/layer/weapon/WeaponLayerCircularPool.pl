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

package org::allbinary::game::layer::weapon::WeaponLayerCircularPool;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::layer::AllBinaryLayerCircularPool';



sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


# throws Exception
sub getInstanceWeaponLayer {
    my ($self, $sourceLayerInterface, $x, $y, $z, $angle, $otherAngle, $weaponProperties, $scoreable) = @_;
    return $self->SUPER::getInstanceWeaponLayer(@_[1..$#_]) if (@_ != 9 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer')) || (defined($_[7]) && !UNIVERSAL::isa($_[7], 'org::allbinary::game::combat::weapon::WeaponProperties')) || (defined($_[8]) && !UNIVERSAL::isa($_[8], 'org::allbinary::game::score::ScoreableInterface'))) && __PACKAGE__->can('SUPER::getInstanceWeaponLayer');
        my $weaponLayer = $self->SUPER::getNextInstance();
        $weaponLayer->initXYZ($x, $y, $z);
        $weaponLayer->init($sourceLayerInterface, $angle, $otherAngle, $weaponProperties, $scoreable);
        return $weaponLayer;
}

use java::lang::Object ();
# lazy: use org::allbinary::game::combat::weapon::WeaponProperties ();
# lazy: use org::allbinary::game::score::ScoreableInterface ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
use org::allbinary::layer::AllBinaryLayerCircularPool ();

1;

