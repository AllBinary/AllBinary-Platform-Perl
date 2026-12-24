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

package org::allbinary::game::displayable::canvas::StartIntermissionPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::graphics::paint::InitUpdatePaintable','org::allbinary::graphics::font::UpdateMyFontInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{fontDebugFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::FontDebugFactory'} // java::lang::Object::jload('org::allbinary::graphics::font::FontDebugFactory'))->getInstance();
    $self->{basicSetColorUtil} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorSetUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorSetUtil'))->getInstance();
    $self->{gameCanvas} = undef unless exists $self->{gameCanvas};
    $self->{stringArray} = undef unless exists $self->{stringArray};
    $self->{fontSize} = 0 unless exists $self->{fontSize};
    $self->{font} = undef unless exists $self->{font};
    $self->{lastWidth} = undef unless exists $self->{lastWidth};
    $self->{updateMyFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::UpdateMyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::UpdateMyFontProcessor'))->new($self);
    $self->{myFontProcessor} = $self->{updateMyFontProcessor};
    $self->{basicColor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{BLACK};
    $self->{color} = 0 unless exists $self->{color};
    $self->{lineYOffsetArray} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_INT_ARRAY};
    $self->{hasChanged} = 1;
    $self->{anchor} = ($org::allbinary::graphics::Anchor::TOP_LEFT // java::lang::Object::jstatic('org::allbinary::graphics::Anchor', 'TOP_LEFT'));
    $self->{fontHeightP} = 0 unless exists $self->{fontHeightP};
    $self->{BEGIN_LEVEL} = "Begin Level ";
    $self->{EMPTY_STRING} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


sub new {
    my ($class, $gameCanvas, $stringArray, $basicColor, $font) = @_;
    @{$java::lang::Object::jpre{$class}}{'fontSize', 'color', 'hasChanged', 'anchor', 'fontHeightP'} = (0, 0, 0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{gameCanvas} = $gameCanvas;
        $self->{stringArray} = $stringArray;
        $self->{lastWidth} = [(0) x (scalar(@{$self->{stringArray}}))];
        $self->setBasicColorP($basicColor);
        $self->{color} = int($basicColor // java::lang::Object::jnpe());
        $self->{fontSize} = $font->getSize();
        $self->{font} = $font;
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        my $font = $graphics->getFont();
        $self->{fontHeightP} = $font->getHeight();
        $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->getInstance();
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{myFontProcessor}->process($graphics);
        my $existingFont = $graphics->getFont();
        $self->{fontDebugFactory}->setFont($self->{font}, $graphics);
        my $displayInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
        $self->{basicSetColorUtil}->setBasicColorP3($graphics, $self->{basicColor}, $self->{color});
        my $beginWidth = 0;
        for (my $index = ((((scalar(@{$self->{lineYOffsetArray}}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            if ($self->{hasChanged}) {
                do { my $ja = $self->{lastWidth}; my $ji = $index; $ja->[$ji] = (do { use integer; $graphics->getFont()->stringWidth($self->{stringArray}->[$index]) >> 1 }) };
            }
            $beginWidth = $self->{lastWidth}->[$index];
            $graphics->drawString($self->{stringArray}->[$index], (((($displayInfo->getLastHalfWidth() - $beginWidth) & 4294967295) ^ 2147483648) - 2147483648), (((($displayInfo->getLastHalfHeight() - $self->{lineYOffsetArray}->[$index]) & 4294967295) ^ 2147483648) - 2147483648), $self->{anchor});
        }
        $self->{hasChanged} = 0;
        $self->{fontDebugFactory}->setFont($existingFont, $graphics);
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        my $level = $self->{gameCanvas}->getLayerManager()->getGameInfo()->getCurrentLevel();
        do { my $ja = $self->{stringArray}; my $ji = 0; $ja->[$ji] = java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{BEGIN_LEVEL})->appendint($level)) };
        for (my $index = ((((scalar(@{$self->{stringArray}}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 1; $index--) {
            $self->{stringArray}->[$index] = $self->{EMPTY_STRING};
        }
}


sub setBasicColorP {
    my ($self, $basicColor) = @_;
    return $self->SUPER::setBasicColorP(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::setBasicColorP');
        $self->{basicColor} = $basicColor;
}


sub getBasicColorP {
    my ($self) = @_;
    return $self->SUPER::getBasicColorP(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBasicColorP');
        return $self->{basicColor};
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::graphics::Anchor ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorSetUtil ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::font::FontDebugFactory ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
use org::allbinary::graphics::font::UpdateMyFontInterface ();
# lazy: use org::allbinary::graphics::font::UpdateMyFontProcessor ();
use org::allbinary::graphics::paint::InitUpdatePaintable ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();

1;

