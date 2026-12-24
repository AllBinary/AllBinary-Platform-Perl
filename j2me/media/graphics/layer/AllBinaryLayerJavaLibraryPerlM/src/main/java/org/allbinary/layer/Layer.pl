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

package org::allbinary::layer::Layer;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $ID, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::math::SmallIntegerSingletonFactory'} // java::lang::Object::jload('org::allbinary::logic::math::SmallIntegerSingletonFactory'))->getInstance()->getAt(0) };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{x} = 0 unless exists $self->{x};
    $self->{y} = 0 unless exists $self->{y};
    $self->{z} = 3;
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
    $self->{visible} = 1;
}


sub new {
    my ($class, $width, $height) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setLayerWidth($width);
        $self->setLayerHeight($height);
    return $self;
}


sub setPosition {
    my ($self, $x, $y, $z) = @_;
        $self->{x} = $x;
        $self->{y} = $y;
        $self->{z} = $z;
}


sub moveDXY {
    my ($self, $dx, $dy) = @_;
        $self->{x} = (((($self->{x} + ($dx)) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{y} = (((($self->{y} + ($dy)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub moveDXYZ {
    my ($self, $dx, $dy, $dz) = @_;
        $self->{x} = (((($self->{x} + ($dx)) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{y} = (((($self->{y} + ($dy)) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{z} = (((($self->{z} + ($dz)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub getXP {
    my ($self) = @_;
        return $self->{x};
}


sub getYP {
    my ($self) = @_;
        return $self->{y};
}


sub getZP {
    my ($self) = @_;
        return $self->{z};
}


sub getWidth {
    my ($self) = @_;
        return $self->{width};
}


sub getHeight {
    my ($self) = @_;
        return $self->{height};
}


sub getDepth {
    my ($self) = @_;
        return 0;
}


sub setVisible {
    my ($self, $visible) = @_;
        $self->{visible} = $visible;
}


sub isVisible {
    my ($self) = @_;
        return $self->{visible};
}


sub paint {
    my ($self, $graphics) = @_;
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        my $canvasStrings = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::CanvasStrings'} // java::lang::Object::jload('org::allbinary::graphics::displayable::CanvasStrings'))->getInstance();
        $self->{logUtil}->putF($commonStrings->{NOT_IMPLEMENTED}, $self, $canvasStrings->{PAINT});
}


sub setLayerWidth {
    my ($self, $width) = @_;
        if ($width < 0) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException');
        }
        $self->{width} = $width;
}


sub setLayerHeight {
    my ($self, $height) = @_;
        if ($height < 0) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException');
        }
        $self->{height} = $height;
}


sub toStringAppend {
    my ($self, $stringBuffer) = @_;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::graphics::displayable::CanvasStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::math::SmallIntegerSingletonFactory ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

