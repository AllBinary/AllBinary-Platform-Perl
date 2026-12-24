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

package org::allbinary::game::ag::layer::hud::basic::NumberStringHud;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::graphics::hud::BasicHud','org::allbinary::graphics::paint::PaintableInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{primitiveLongUtil} = undef unless exists $self->{primitiveLongUtil};
    $self->{prependString} = undef unless exists $self->{prependString};
    $self->{PREPEND_STRING} = undef unless exists $self->{PREPEND_STRING};
    $self->{value} = 0 unless exists $self->{value};
    $self->{max} = 0 unless exists $self->{max};
    $self->{offset} = 0 unless exists $self->{offset};
    $self->{valueString} = undef unless exists $self->{valueString};
    $self->{valueTotalDigits} = 0 unless exists $self->{valueTotalDigits};
}


sub new {
    my ($class, $prependString, $max, $location, $direction, $bufferZone, $basicColor) = @_;
    @{$java::lang::Object::jpre{$class}}{'value', 'max', 'offset', 'valueTotalDigits'} = (0, 0, 0, 0); my $self = $class->SUPER::new($location, $direction, $bufferZone, $basicColor);
    _init_fields($self);
        # super(...) made $self above
        $self->{prependString} = $prependString;
        $self->{PREPEND_STRING} = [split(//, $prependString)];
        $self->{valueString} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveLongSingleton'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveLongSingleton'))->getInstance()->{NUMBER_CHAR_ARRAYS}->[0];
        $self->{primitiveLongUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveLongUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveLongUtil'))->createPowerOfTen((((($max + 1) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{max} = $max;
        $self->{value} = 0;
        if ($direction == 0) {
            die java::lang::Throwable::jnew('java::lang::RuntimeException', ($java::lang::Object::jloaded{'org::allbinary::game::graphics::hud::BasicHudFactory'} // java::lang::Object::jload('org::allbinary::game::graphics::hud::BasicHudFactory'))->getInstance()->{DIRECTION_EXCEPTION});
        }
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        my $font = $graphics->getFont();
        $self->{offset} = (((($font->stringWidth($self->{prependString}) + ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->defaultCharWidth($font)) & 4294967295) ^ 2147483648) - 2147483648);
        $self->SUPER::updateMeasurement($graphics);
}


sub get {
    my ($self) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::get');
        return $self->{value};
}


sub add {
    my ($self, $value) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::add');
        $self->set((((($self->{value} + $value) & 4294967295) ^ 2147483648) - 2147483648));
}


sub set {
    my ($self, $value) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::set');
        $self->{value} = $value;
        if ($self->{value} > $self->{max}) {
            $self->{value} = 0;
        }
        $self->{valueString} = $self->{primitiveLongUtil}->getCharArray($self->{value});
        $self->{valueTotalDigits} = $self->{primitiveLongUtil}->getCurrentTotalDigits();
}


sub reduce {
    my ($self, $value) = @_;
    return $self->SUPER::reduce(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::reduce');
        $self->set((((($self->{value} - $value) & 4294967295) ^ 2147483648) - 2147483648));
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->SUPER::paintDX($graphics, $self->{PREPEND_STRING}, 0, scalar(@{$self->{PREPEND_STRING}}), $self->{valueString}, 0, $self->{valueTotalDigits}, $self->{offset});
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->{myFontProcessor}->process($graphics);
        my $charArray = $self->{PREPEND_STRING};
        my $len = scalar(@{$self->{PREPEND_STRING}});
        my $charArray2 = $self->{valueString};
        my $len2 = $self->{valueTotalDigits};
        $self->{basicSetColorUtil}->setBasicColorP($graphics, $self->getBasicColorP());
        $graphics->drawChars($charArray, 0, $len, $x, $y, 0);
        $graphics->drawChars($charArray2, 0, $len2, (((($x - $self->{offset}) & 4294967295) ^ 2147483648) - 2147483648), $y, 0);
}


sub paintThreed {
    my ($self, $graphics) = @_;
    return $self->SUPER::paintThreed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paintThreed');
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::game::graphics::hud::BasicHud ();
# lazy: use org::allbinary::game::graphics::hud::BasicHudFactory ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
use org::allbinary::graphics::paint::PaintableInterface ();
# lazy: use org::allbinary::logic::math::PrimitiveLongSingleton ();
# lazy: use org::allbinary::logic::math::PrimitiveLongUtil ();

1;

