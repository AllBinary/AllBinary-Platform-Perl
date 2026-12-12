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

package org::allbinary::math::LayerDistanceUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::math::LayerDistanceUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{mathUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::MathUtil'} // java::lang::Object::jload('org::allbinary::logic::math::MathUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::math::LayerDistanceUtil::instance;
}


sub getDistance {
    my ($self, $layerInterface, $layerInterface2) = @_;
        my $dx = ($layerInterface->getXP() + $layerInterface->getHalfWidth()) - ($layerInterface2->getXP() + $layerInterface2->getHalfWidth());
        my $dy = ($layerInterface->getYP() + $layerInterface->getHalfHeight()) - ($layerInterface2->getYP() + $layerInterface2->getHalfHeight());
        return unpack('l', pack('L', (int($self->{mathUtil}->sqrt(($dx * $dx) + ($dy * $dy)))) & 0xffffffff));
}


sub getDistance3D {
    my ($self, $layerInterface, $layerInterface2) = @_;
        my $dx = ($layerInterface->getXP() + $layerInterface->getHalfWidth()) - ($layerInterface2->getXP() + $layerInterface2->getHalfWidth());
        my $dy = ($layerInterface->getYP() + $layerInterface->getHalfHeight()) - ($layerInterface2->getYP() + $layerInterface2->getHalfHeight());
        my $dz = ($layerInterface->getZP() + $layerInterface->getHalfDepth()) - ($layerInterface2->getZP() + $layerInterface2->getHalfDepth());
        return unpack('l', pack('L', (int($self->{mathUtil}->sqrt(($dx * $dx) + ($dy * $dy) + ($dz * $dz)))) & 0xffffffff));
}


sub getDistanceAt {
    my ($self, $layerInterface, $point) = @_;
        my $dx = $layerInterface->getXP() - $point->getX();
        my $dy = $layerInterface->getYP() - $point->getY();
        return unpack('l', pack('L', (int($self->{mathUtil}->sqrt(($dx * $dx) + ($dy * $dy)))) & 0xffffffff));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::logic::math::MathUtil ();

1;

