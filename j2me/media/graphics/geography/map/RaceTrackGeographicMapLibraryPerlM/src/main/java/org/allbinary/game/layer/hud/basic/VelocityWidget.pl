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

package org::allbinary::game::layer::hud::basic::VelocityWidget;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::graphics::hud::BasicHud';


sub _init_fields {
    my ($self) = @_;
    $self->{KILOMETERS_PER_HOUR_STR} = [" ", "k", "m", "/", "h"];
    $self->{totalChars} = scalar(@{$self->{KILOMETERS_PER_HOUR_STR}});
    $self->{velocity} = 0 unless exists $self->{velocity};
    $self->{maxVelocity} = 0 unless exists $self->{maxVelocity};
    $self->{string} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveLongSingleton'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveLongSingleton'))->getInstance()->{ZERO};
    $self->{totalDigits} = 1;
    $self->{powerOfTenVelocity} = 0 unless exists $self->{powerOfTenVelocity};
    $self->{primitiveLongUtil} = undef unless exists $self->{primitiveLongUtil};
    $self->{offset} = 0;
    $self->{offset2} = 0;
}


sub new {
    my ($class, $powerOfTenVelocity, $location, $direction, $basicColor) = @_;
    @{$java::lang::Object::jpre{$class}}{'totalChars', 'velocity', 'maxVelocity', 'totalDigits', 'powerOfTenVelocity', 'offset', 'offset2'} = (0, 0, 0, 0, 0, 0, 0); my $self = $class->SUPER::new($location, $direction, 2, $basicColor);
    _init_fields($self);
        # super(...) made $self above
        $self->{powerOfTenVelocity} = $powerOfTenVelocity;
        $self->{maxVelocity} = $powerOfTenVelocity;
        $self->{velocity} = 0;
        $self->{primitiveLongUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveLongUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveLongUtil'))->createPowerOfTen($powerOfTenVelocity);
        $self->{updateMaxHeight} = 14;
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        my $font = $graphics->getFont();
        $self->{updateMaxWidth} = (((($font->getSize() * (((((5 + ($java::lang::Object::jloaded{'org::allbinary::logic::math::MathUtil'} // java::lang::Object::jload('org::allbinary::logic::math::MathUtil'))->getInstance()->getTotalDigits($self->{powerOfTenVelocity}) + 1) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
        $self->SUPER::updateMeasurement($graphics);
        $self->{offset} = ((((($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->defaultStringWidth($font, $self->{primitiveLongUtil}->getMaxDigits()) + ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->defaultStringWidth($font, 2)) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{offset2} = (((((0 + $self->{offset}) - ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->defaultStringWidth($font, $self->{totalDigits}) - ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->defaultStringWidth($font, 2)) & 4294967295) ^ 2147483648) - 2147483648);
}


sub get {
    my ($self) = @_;
    return $self->SUPER::get(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::get');
        return $self->{velocity};
}


sub add {
    my ($self, $value) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::add');
        $self->set((((($self->{velocity} + $value) & 4294967295) ^ 2147483648) - 2147483648));
}


sub set {
    my ($self, $value) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::set');
        my $lastVelocity = $self->{velocity};
        $self->{velocity} = $value;
        if ($self->{velocity} > $self->{maxVelocity}) {
            $self->{velocity} = 0;
        }
        if ($lastVelocity != $self->{velocity}) {
            $self->{string} = $self->{primitiveLongUtil}->getCharArray((((($self->{velocity} * 18) & 4294967295) ^ 2147483648) - 2147483648));
            if (($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureUtil'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureUtil'))->getInstance()->isAnyThreed()) {
                $self->{totalDigits} = (((($self->{primitiveLongUtil}->getCurrentTotalDigits() + 1) & 4294967295) ^ 2147483648) - 2147483648);
            } else {
                $self->{totalDigits} = $self->{primitiveLongUtil}->getCurrentTotalDigits();
            }
            $self->{myFontProcessor} = $self->{updateMyFontProcessor};
        }
}


sub reduce {
    my ($self, $value) = @_;
    return $self->SUPER::reduce(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::reduce');
        $self->set((((($self->{velocity} - $value) & 4294967295) ^ 2147483648) - 2147483648));
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->SUPER::paintDXY($graphics, $self->{string}, 0, $self->{totalDigits}, $self->{KILOMETERS_PER_HOUR_STR}, 0, $self->{totalChars}, $self->{offset2}, $self->{offset});
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureUtil ();
use org::allbinary::game::graphics::hud::BasicHud ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
# lazy: use org::allbinary::logic::math::MathUtil ();
# lazy: use org::allbinary::logic::math::PrimitiveLongSingleton ();
# lazy: use org::allbinary::logic::math::PrimitiveLongUtil ();

1;

