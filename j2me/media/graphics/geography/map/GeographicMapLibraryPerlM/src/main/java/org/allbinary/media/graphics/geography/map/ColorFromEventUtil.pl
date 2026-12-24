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

package org::allbinary::media::graphics::geography::map::ColorFromEventUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::graphics::geography::map::ColorFromEventUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{YELLOW} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{YELLOW};
    $self->{COLOR_INT} = int($self->{YELLOW} // java::lang::Object::jnpe());
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::graphics::geography::map::ColorFromEventUtil::instance;
}


sub getForegroundColor {
    my ($self, $gameCanvasInterface) = @_;
        my $color = $self->{YELLOW};
        my $geographicMapCompositeInterface = $gameCanvasInterface->getLayerManager();
        my $geographicMapInterface = $geographicMapCompositeInterface->getGeographicMapInterface()->[0];
        if (defined($geographicMapInterface)) {
            my $foregroundBasicColor = $geographicMapInterface->getForegroundBasicColor();
            $color = $foregroundBasicColor;
        }
        return $color;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::displayable::canvas::AllBinaryGameCanvas ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();

1;

