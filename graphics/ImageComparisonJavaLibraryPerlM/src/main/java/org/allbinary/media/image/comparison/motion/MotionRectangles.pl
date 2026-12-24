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

package org::allbinary::media::image::comparison::motion::MotionRectangles;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{name} = undef unless exists $self->{name};
    $self->{rectangleVector} = undef unless exists $self->{rectangleVector};
    $self->{imageComparisonResult} = undef unless exists $self->{imageComparisonResult};
    $self->{MAX_PIXEL_DISTANCE_THRESHOLD} = 2;
}


sub new {
    my ($class, $name, $imageComparisonResult) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{name} = $name;
        $self->setImageComparisonResult($imageComparisonResult);
        $self->setVector(($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new());
    return $self;
}


sub getVector {
    my ($self) = @_;
        return $self->{rectangleVector};
}


sub setVector {
    my ($self, $rectangleVector) = @_;
        $self->{rectangleVector} = $rectangleVector;
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub getImageComparisonResult {
    my ($self) = @_;
        return $self->{imageComparisonResult};
}


sub setImageComparisonResult {
    my ($self, $imageComparisonResult) = @_;
        $self->{imageComparisonResult} = $imageComparisonResult;
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::media::image::comparison::ImageComparisonResult ();

1;

