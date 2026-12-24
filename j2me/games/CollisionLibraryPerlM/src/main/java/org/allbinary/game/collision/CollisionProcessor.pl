# Generated Code Do Not Modify

package org::allbinary::game::collision::CollisionProcessor;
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


sub isCollision {
    my ($self, $myLayer, $myLayer2) = @_;
        return 0;
}

use java::lang::Object ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();

1;

