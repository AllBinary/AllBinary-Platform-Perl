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

package org::allbinary::game::ag::layer::hud::basic::time::TimeHudWidget;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::graphics::hud::BasicHud';


sub _init_fields {
    my ($self) = @_;
    $self->{TIME_STRING} = "Time ";
    $self->{TIME_CHAR_ARRAY} = ["T", "i", "m", "e", " "];
    $self->{offset} = 0 unless exists $self->{offset};
    $self->{string} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveLongSingleton'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveLongSingleton'))->getInstance()->{ZERO};
    $self->{totalDigits} = 1;
    $self->{timer} = undef unless exists $self->{timer};
}


# throws Exception
sub getInstance {
    my ($class, $location, $direction, $basicColor, $timer) = @_;
        return 'org::allbinary::game::ag::layer::hud::basic::time::TimeHudWidget'->new($location, $direction, 2, $basicColor, $timer);
}


sub new {
    my ($class, $location, $direction, $bufferZone, $basicColor, $timer) = @_;
    @{$java::lang::Object::jpre{$class}}{'offset', 'totalDigits'} = (0, 0); my $self = $class->SUPER::new($location, $direction, $bufferZone, $basicColor);
    _init_fields($self);
        # super(...) made $self above
        $self->{timer} = $timer;
        $self->set();
        $self->{updateMaxHeight} = 14;
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        my $font = $graphics->getFont();
        $self->{updateMaxWidth} = (((($font->getSize() * 5) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{offset} = (((($font->stringWidth($self->{TIME_STRING}) + ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->defaultStringWidth($font, 3)) & 4294967295) ^ 2147483648) - 2147483648);
        $self->SUPER::updateMeasurement($graphics);
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        $self->{timer}->update();
        $self->set();
}


sub set {
    my ($self) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::set');
        $self->{string} = $self->{timer}->getTimeChars();
        $self->{totalDigits} = $self->{timer}->getCurrentTotalDigits();
}


sub getTimer {
    my ($self) = @_;
    return $self->SUPER::getTimer(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTimer');
        return $self->{timer};
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->SUPER::paintDX($graphics, $self->{TIME_CHAR_ARRAY}, 0, scalar(@{$self->{TIME_CHAR_ARRAY}}), $self->{string}, 0, $self->{totalDigits}, $self->{offset});
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::game::graphics::hud::BasicHud ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
# lazy: use org::allbinary::logic::math::PrimitiveLongSingleton ();

1;

