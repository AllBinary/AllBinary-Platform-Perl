# Generated Code Do Not Modify

package org::allbinary::game::collision::CollisionThreedProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::collision::CollisionProcessor';


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub isCollision {
    my ($self, $myLayer, $myLayer2) = @_;
    return $self->SUPER::isCollision(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::layer::AllBinaryLayer')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::layer::AllBinaryLayer'))) && __PACKAGE__->can('SUPER::isCollision');
        if ($myLayer2->getXP() >= $myLayer->getX2() || $myLayer2->getYP() >= $myLayer->getY2() || $myLayer2->getX2() <= $myLayer->getXP() || $myLayer2->getY2() <= $myLayer->getYP() || $myLayer2->getZP() < $myLayer->getZ2() || $myLayer2->getZ2() > $myLayer->getZP()) {
            return 0;
        } else {
            return 1;
        }
}

use java::lang::Object ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
use org::allbinary::game::collision::CollisionProcessor ();

1;

