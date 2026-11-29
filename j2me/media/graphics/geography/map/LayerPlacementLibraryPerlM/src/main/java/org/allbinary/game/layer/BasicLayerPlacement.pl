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

package org::allbinary::game::layer::BasicLayerPlacement;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{layerType} = undef unless exists $self->{layerType};
    $self->{width} = undef unless exists $self->{width};
    $self->{height} = undef unless exists $self->{height};
}


sub new {
    my ($class, $layerType, $width, $height) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{layerType} = $layerType;
        $self->{width} = $width;
        $self->{height} = $height;
    return $self;
}


sub getWidth {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{width}) & 0xffffffff));
}


sub getHeight {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{height}) & 0xffffffff));
}


sub getLayerType {
    my ($self) = @_;
        return $self->{layerType};
}


sub setLayerType {
    my ($self, $layerType) = @_;
        $self->{layerType} = $layerType;
}

use java::lang::Object ();

1;

