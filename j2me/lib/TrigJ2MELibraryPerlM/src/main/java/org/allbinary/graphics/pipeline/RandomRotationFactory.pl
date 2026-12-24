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

package org::allbinary::graphics::pipeline::RandomRotationFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::pipeline::RandomRotationFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{myRandomFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::rand::MyRandomFactory'} // java::lang::Object::jload('org::allbinary::game::rand::MyRandomFactory'))->getInstance();
    $self->{angleFactory} = ($java::lang::Object::jloaded{'org::allbinary::math::AngleFactory'} // java::lang::Object::jload('org::allbinary::math::AngleFactory'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::graphics::pipeline::RandomRotationFactory::instance;
}


# throws Exception
sub getInstanceList {
    my ($self, $vector, $howMuch) = @_;
        my $graphicsPipe = ($java::lang::Object::jloaded{'org::allbinary::graphics::pipeline::BasicGraphicsPipeline'} // java::lang::Object::jload('org::allbinary::graphics::pipeline::BasicGraphicsPipeline'))->new($vector);
        $graphicsPipe->createMatrix();
        $graphicsPipe->rotateToAngle($self->{angleFactory}->getAt($self->getNextRandomAngle($howMuch)));
        return $graphicsPipe->getMatrix();
}


sub getNextRandomAngle {
    my ($self, $howMuch) = @_;
        return $self->{myRandomFactory}->getNextInt((((($howMuch * 10) & 4294967295) ^ 2147483648) - 2147483648));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::rand::MyRandomFactory ();
# lazy: use org::allbinary::math::AngleFactory ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::graphics::pipeline::BasicGraphicsPipeline ();

1;

