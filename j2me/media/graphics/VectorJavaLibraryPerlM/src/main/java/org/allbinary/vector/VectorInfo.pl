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

package org::allbinary::vector::VectorInfo;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{width} = undef unless exists $self->{width};
    $self->{height} = undef unless exists $self->{height};
    $self->{points} = undef unless exists $self->{points};
    $self->{totalFrames} = undef unless exists $self->{totalFrames};
}


sub new {
    my ($class, $width, $height, $points, $totalFrames) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{width} = $width;
        $self->{height} = $height;
        $self->{points} = $points;
        $self->{totalFrames} = $totalFrames;
    return $self;
}


sub getWidth {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{width}) & 0xffffffff));
}


sub setWidth {
    my ($self, $width) = @_;
        $self->{width} = $width;
}


sub getHeight {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{height}) & 0xffffffff));
}


sub setHeight {
    my ($self, $height) = @_;
        $self->{height} = $height;
}


sub getPoints {
    my ($self) = @_;
        return $self->{points};
}


sub setPoints {
    my ($self, $points) = @_;
        $self->{points} = $points;
}


sub getTotalFrames {
    my ($self) = @_;
        return unpack('l', pack('L', ($self->{totalFrames}) & 0xffffffff));
}


sub setTotalFrames {
    my ($self, $totalFrames) = @_;
        $self->{totalFrames} = $totalFrames;
}

use java::lang::Object ();

1;

