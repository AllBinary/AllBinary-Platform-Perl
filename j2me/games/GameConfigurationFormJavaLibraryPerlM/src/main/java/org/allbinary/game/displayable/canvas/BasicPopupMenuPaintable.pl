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

package org::allbinary::game::displayable::canvas::BasicPopupMenuPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::graphics::paint::Paintable','org::allbinary::graphics::font::UpdateMyFontInterface';

our $NAME = "MENU";

sub _init_fields {
    my ($self) = @_;
    $self->{basicSetColorUtil} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorSetUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorSetUtil'))->getInstance();
    $self->{drawStringUtil} = ($java::lang::Object::jloaded{'org::allbinary::graphics::draw::DrawVerticalStringUtil'} // java::lang::Object::jload('org::allbinary::graphics::draw::DrawVerticalStringUtil'))->getInstance();
    $self->{label} = undef unless exists $self->{label};
    $self->{foregroundBasicColor} = undef unless exists $self->{foregroundBasicColor};
    $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::UpdateMyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::UpdateMyFontProcessor'))->new($self);
    $self->{rectangle} = undef unless exists $self->{rectangle};
    $self->{BORDER} = 0 unless exists $self->{BORDER};
    $self->{heightOffset} = 0 unless exists $self->{heightOffset};
    $self->{offset} = 0 unless exists $self->{offset};
    $self->{animationInterface} = undef unless exists $self->{animationInterface};
}


sub new {
    my ($class, $rectangle, $backgroundBasicColor, $foregroundBasicColor) = @_;
    @{$java::lang::Object::jpre{$class}}{'BORDER', 'heightOffset', 'offset'} = (0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{foregroundBasicColor} = $foregroundBasicColor;
        $self->{label} = $org::allbinary::game::displayable::canvas::BasicPopupMenuPaintable::NAME;
        $self->{rectangle} = $rectangle;
        if (($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isJ2ME() || ($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML()) {
            $self->{animationInterface} = ($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))->getFactoryInstance()->getInstance(0);
        } else {
            $self->{animationInterface} = ($java::lang::Object::jloaded{'org::allbinary::animation::vector::RectangleFilledAnimation'} // java::lang::Object::jload('org::allbinary::animation::vector::RectangleFilledAnimation'))->new($self->{rectangle}->getWidth(), $self->{rectangle}->getHeight(), ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{TRANSPARENT_GREY});
        }
        $self->init($rectangle);
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        my $font = $graphics->getFont();
        my $features = ($java::lang::Object::jloaded{'org::allbinary::game::configuration::feature::Features'} // java::lang::Object::jload('org::allbinary::game::configuration::feature::Features'))->getInstance();
        my $isOpenGL = $features->isDefault(($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureFactory'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureFactory'))->getInstance()->{OPENGL});
        $self->{drawStringUtil}->updateMeasurement($graphics, $self->{label});
        my $BORDER = 0;
        if (($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML() || $isOpenGL) {
            $BORDER = int(($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->defaultCharWidth($font) / 2);
        } elsif (($java::lang::Object::jloaded{'org::allbinary::AndroidUtil'} // java::lang::Object::jload('org::allbinary::AndroidUtil'))->isAndroid() || ($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isJ2SE() || ($org::allbinary::game::layer::SWTUtil::isSWT // java::lang::Object::jstatic('org::allbinary::game::layer::SWTUtil', 'isSWT'))) {
            $BORDER = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->defaultCharWidth($font);
        } else {
            $BORDER = ((((($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->defaultCharWidth($font) * 2) & 4294967295) ^ 2147483648) - 2147483648);
        }
        $self->{BORDER} = $BORDER;
        $self->{heightOffset} = (((($self->{rectangle}->getHeight() - ((((($font->getHeight() * length($org::allbinary::game::displayable::canvas::BasicPopupMenuPaintable::NAME)) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
        if (($java::lang::Object::jloaded{'org::allbinary::graphics::opengles::OpenGLFeatureUtil'} // java::lang::Object::jload('org::allbinary::graphics::opengles::OpenGLFeatureUtil'))->getInstance()->isAnyThreed()) {
            $self->{heightOffset} = (((((0 + $self->{heightOffset}) - ((((($font->getHeight() + 2) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
            if (($java::lang::Object::jloaded{'org::allbinary::AndroidUtil'} // java::lang::Object::jload('org::allbinary::AndroidUtil'))->isAndroid()) {
                $self->{heightOffset} = $font->getHeight();
            } else {
                $self->{heightOffset} = (((((0 + $self->{heightOffset}) - ((((($font->getHeight() + 2) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
            }
        }
        $self->{offset} = (((((do { use integer; $self->{heightOffset} >> 1 }) + ((($java::lang::Object::jloaded{'org::allbinary::graphics::threed::SWTJOGLProcessor'} // java::lang::Object::jload('org::allbinary::graphics::threed::SWTJOGLProcessor'))->getInstance()->isJOGL() ? 4 : 0))) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->getInstance();
}


# throws Exception
sub init {
    my ($self, $rectangle) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::Rectangle'))) && __PACKAGE__->can('SUPER::init');
        $self->{rectangle} = $rectangle;
        my $width = $self->{rectangle}->getWidth();
        my $height = $self->{rectangle}->getHeight();
        if (($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isJ2ME() || ($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML()) {
        } else {
            my $rectangleFilledAnimation = $self->{animationInterface};
            $rectangleFilledAnimation->setWidth($width);
            $rectangleFilledAnimation->setHeight($height);
        }
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{myFontProcessor}->process($graphics);
        my $point = $self->{rectangle}->getPoint();
        my $x = $point->getX();
        my $y = $point->getY();
        my $width = $self->{rectangle}->getWidth();
        my $height = $self->{rectangle}->getHeight();
        $self->{animationInterface}->paintXY($graphics, $x, $y);
        $self->{basicSetColorUtil}->setBasicColorP($graphics, $self->{foregroundBasicColor});
        $self->{drawStringUtil}->paintVerticle($graphics, $self->{label}, (((($x + $self->{BORDER}) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $self->{offset}) & 4294967295) ^ 2147483648) - 2147483648), 0);
        $graphics->drawRect($x, $y, $width, $height);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::AndroidUtil ();
# lazy: use org::allbinary::J2MEUtil ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::NullAnimationFactory ();
# lazy: use org::allbinary::animation::vector::RectangleFilledAnimation ();
# lazy: use org::allbinary::game::configuration::feature::Features ();
use org::allbinary::game::layer::SWTUtil ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::Rectangle ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorSetUtil ();
# lazy: use org::allbinary::graphics::draw::DrawVerticalStringUtil ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
use org::allbinary::graphics::font::UpdateMyFontInterface ();
# lazy: use org::allbinary::graphics::font::UpdateMyFontProcessor ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureFactory ();
# lazy: use org::allbinary::graphics::opengles::OpenGLFeatureUtil ();
use org::allbinary::graphics::paint::Paintable ();
# lazy: use org::allbinary::graphics::threed::SWTJOGLProcessor ();

1;

