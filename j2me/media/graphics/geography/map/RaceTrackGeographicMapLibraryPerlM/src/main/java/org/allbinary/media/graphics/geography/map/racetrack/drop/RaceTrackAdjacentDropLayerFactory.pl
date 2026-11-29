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

package org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropLayerFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $DROP_LAYER_FACTORY, 'java::lang::LazyStatic', sub { 'org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropLayerFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{list} = 'org::allbinary::util::BasicArrayListD'->new();
    $self->{basicArrayListUtil} = 'org::allbinary::util::BasicArrayListUtil'->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub clear {
    my ($self) = @_;
        $self->{list}->clear();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::graphics::geography::map::racetrack::drop::RaceTrackAdjacentDropLayerFactory::DROP_LAYER_FACTORY;
}


sub getSize {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{list}->size()) & 0xffffffff));
}


sub getRandomInstance {
    my ($self) = @_;
        return $self->{basicArrayListUtil}->getRandom($self->{list});
}


sub add {
    my ($self, $layerInterfaceFactoryInterface) = @_;
        $self->{list}->add($layerInterfaceFactoryInterface);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::util::BasicArrayListD ();
use org::allbinary::util::BasicArrayListUtil ();
use org::allbinary::layer::LayerInterfaceFactoryInterface ();

1;

