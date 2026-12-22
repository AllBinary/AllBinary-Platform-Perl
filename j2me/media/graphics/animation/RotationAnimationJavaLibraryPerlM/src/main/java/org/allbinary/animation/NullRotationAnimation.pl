# Generated Code Do Not Modify

package org::allbinary::animation::NullRotationAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::RotationAnimation';



sub createTotalAngle {
    my ($class, $angleInfo, $totalAngle, $animationBehavior) = @_;
        return 'org::allbinary::animation::NullRotationAnimation'->new($angleInfo, ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance(((((int($totalAngle / $angleInfo->getAngleIncrementInfo()->getAngleIncrement())) & 4294967295) ^ 2147483648) - 2147483648)), $animationBehavior);
}


sub createQuarter {
    my ($class, $animationBehavior) = @_;
        return 'org::allbinary::animation::NullRotationAnimation'->new(($java::lang::Object::jloaded{'org::allbinary::math::AngleInfo'} // java::lang::Object::jload('org::allbinary::math::AngleInfo'))->getInstance(($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance()->{QUARTER_TOTAL_ANGLE}), ($java::lang::Object::jloaded{'org::allbinary::util::CircularIndexUtil'} // java::lang::Object::jload('org::allbinary::util::CircularIndexUtil'))->createInstance(4), $animationBehavior);
}


sub new {
    my ($class, $angleInfo, $circularIndexUtil, $animationBehavior) = @_;
    my $self = $class->SUPER::new($angleInfo, $circularIndexUtil, $animationBehavior);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub getAnimationSize {
    my ($self) = @_;
    return $self->SUPER::getAnimationSize(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAnimationSize');
        return 0;
}

use java::lang::Object ();
# lazy: use org::allbinary::math::AngleFactory ();
# lazy: use org::allbinary::math::AngleInfo ();
# lazy: use org::allbinary::util::CircularIndexUtil ();
use org::allbinary::animation::RotationAnimation ();

1;

