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

package org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::collision::CollidableBaseBehaviorFactory';

tie our $instanceC, 'java::lang::LazyStatic', sub { 'org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{instance} = ($java::lang::Object::jloaded{'org::allbinary::game::collision::CollidableNeverCollideBehavior'} // java::lang::Object::jload('org::allbinary::game::collision::CollidableNeverCollideBehavior'))->new(0);
}

sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::collision::CollidableNeverCollideBehaviorFactory::instanceC;
}


sub createBehavior {
    my ($self) = @_;
    return $self->SUPER::createBehavior(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createBehavior');
        return $self->{instance};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::game::collision::CollidableBaseBehaviorFactory ();
# lazy: use org::allbinary::game::collision::CollidableNeverCollideBehavior ();

1;

