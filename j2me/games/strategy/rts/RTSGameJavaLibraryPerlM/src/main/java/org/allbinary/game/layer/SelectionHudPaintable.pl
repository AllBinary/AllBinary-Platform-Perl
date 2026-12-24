# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

package org::allbinary::game::layer::SelectionHudPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::paint::InitUpdatePaintable','org::allbinary::graphics::font::UpdateMyFontInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{y} = ((((($java::lang::Object::jloaded{'org::allbinary::input::motion::button::CommonButtons'} // java::lang::Object::jload('org::allbinary::input::motion::button::CommonButtons'))->getInstance()->{STANDARD_BUTTON_SIZE} + 17) & 4294967295) ^ 2147483648) - 2147483648);
    $self->{primitiveLongUtil} = undef unless exists $self->{primitiveLongUtil};
    $self->{updateMyFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::UpdateMyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::UpdateMyFontProcessor'))->new($self);
    $self->{myFontProcessor} = $self->{updateMyFontProcessor};
    $self->{x} = 0 unless exists $self->{x};
    $self->{textX} = 0 unless exists $self->{textX};
    $self->{imageX} = 0 unless exists $self->{imageX};
    $self->{basicColor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{BLACK};
    $self->{color} = 0 unless exists $self->{color};
    $self->{width} = 0 unless exists $self->{width};
    $self->{height} = 0 unless exists $self->{height};
    $self->{name} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{animationInterface} = ($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))->getFactoryInstance()->getInstance(0);
    $self->{backgroundColor} = int(($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{GREY} // java::lang::Object::jnpe());
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'y', 'x', 'textX', 'imageX', 'color', 'width', 'height', 'backgroundColor'} = (0, 0, 0, 0, 0, 0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->update();
        $self->{primitiveLongUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveLongUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveLongUtil'))->createPowerOfTen(10000);
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        my $commonButtons = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::CommonButtons'} // java::lang::Object::jload('org::allbinary::input::motion::button::CommonButtons'))->getInstance();
        my $font = $graphics->getFont();
        $self->setHeight((((($commonButtons->{STANDARD_BUTTON_SIZE} + $font->getHeight()) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->getInstance();
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        my $commonButtons = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::CommonButtons'} // java::lang::Object::jload('org::allbinary::input::motion::button::CommonButtons'))->getInstance();
        my $touchButtonLocationHelper = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonLocationHelper'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonLocationHelper'))->new();
        my $displayInfoSingleton = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
        $self->{x} = (((($commonButtons->{STANDARD_BUTTON_SIZE} + $touchButtonLocationHelper->getColumnsRemainderHalf()) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{textX} = (((($self->getX() + 4) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{width} = (((($displayInfoSingleton->getLastWidth() - (((($self->getX() * 2) & 4294967295) ^ 2147483648) - 2147483648)) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{imageX} = (((($self->getWidth() + $touchButtonLocationHelper->getColumnsRemainderHalf() - 10) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{myFontProcessor} = $self->{updateMyFontProcessor};
}


sub updateSelectionInfo {
    my ($self) = @_;
    return $self->SUPER::updateSelectionInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateSelectionInfo');
}


sub updateInfo {
    my ($self) = @_;
    return $self->SUPER::updateInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::updateInfo');
}


sub getPrimitiveLongUtil {
    my ($self) = @_;
    return $self->SUPER::getPrimitiveLongUtil(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPrimitiveLongUtil');
        return $self->{primitiveLongUtil};
}


sub setAnimationInterface {
    my ($self, $animationInterface) = @_;
    return $self->SUPER::setAnimationInterface(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::animation::Animation'))) && __PACKAGE__->can('SUPER::setAnimationInterface');
        $self->{animationInterface} = $animationInterface;
}


sub getAnimationInterface {
    my ($self) = @_;
    return $self->SUPER::getAnimationInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAnimationInterface');
        return $self->{animationInterface};
}


sub setName {
    my ($self, $name) = @_;
    return $self->SUPER::setName(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setName');
        $self->{name} = $name;
}


sub getName {
    my ($self) = @_;
    return $self->SUPER::getName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getName');
        return $self->{name};
}


sub setBasicColorP {
    my ($self, $basicColor) = @_;
    return $self->SUPER::setBasicColorP(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::setBasicColorP');
        $self->{basicColor} = $basicColor;
        $self->setColor(int($basicColor // java::lang::Object::jnpe()));
}


sub getBasicColorP {
    my ($self) = @_;
    return $self->SUPER::getBasicColorP(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBasicColorP');
        return $self->{basicColor};
}


sub setColor {
    my ($self, $color) = @_;
    return $self->SUPER::setColor(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setColor');
        $self->{color} = $color;
}


sub getColor {
    my ($self) = @_;
    return $self->SUPER::getColor(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getColor');
        return $self->{color};
}


sub getWidth {
    my ($self) = @_;
    return $self->SUPER::getWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWidth');
        return $self->{width};
}


sub setHeight {
    my ($self, $height) = @_;
    return $self->SUPER::setHeight(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setHeight');
        $self->{height} = $height;
}


sub getHeight {
    my ($self) = @_;
    return $self->SUPER::getHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHeight');
        return $self->{height};
}


sub getX {
    my ($self) = @_;
    return $self->SUPER::getX(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getX');
        return $self->{x};
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{myFontProcessor}->process($graphics);
        $graphics->setColor($self->{backgroundColor});
        $graphics->drawRect($self->getX(), $self->{y}, $self->getWidth(), $self->getHeight());
        $graphics->setColor($self->getColor());
        $graphics->drawString($self->getName(), $self->{textX}, $self->{y}, 0);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::NullAnimationFactory ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
use org::allbinary::graphics::font::UpdateMyFontInterface ();
# lazy: use org::allbinary::graphics::font::UpdateMyFontProcessor ();
use org::allbinary::graphics::paint::InitUpdatePaintable ();
# lazy: use org::allbinary::input::motion::button::CommonButtons ();
# lazy: use org::allbinary::input::motion::button::TouchButtonLocationHelper ();
# lazy: use org::allbinary::logic::math::PrimitiveLongUtil ();

1;

