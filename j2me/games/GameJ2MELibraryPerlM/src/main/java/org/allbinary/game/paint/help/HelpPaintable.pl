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

package org::allbinary::game::paint::help::HelpPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::graphics::paint::Paintable','org::allbinary::graphics::font::UpdateMyFontInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{displayInfo} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
    $self->{updateMyFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::UpdateMyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::UpdateMyFontProcessor'))->new($self);
    $self->{myFontProcessor} = $self->{updateMyFontProcessor};
    $self->{anchor} = ($org::allbinary::graphics::Anchor::TOP_LEFT // java::lang::Object::jstatic('org::allbinary::graphics::Anchor', 'TOP_LEFT'));
    $self->{title} = undef unless exists $self->{title};
    $self->{inputInfo} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->getArrayInstance();
    $self->{basicColor} = undef unless exists $self->{basicColor};
    $self->{titleBeginWidth} = 0 unless exists $self->{titleBeginWidth};
    $self->{beginWidthArray} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_INT_ARRAY};
    $self->{charHeight} = 0 unless exists $self->{charHeight};
}


sub new {
    my ($class, $title, $backgroundBasicColor, $basicColor) = @_;
    @{$java::lang::Object::jpre{$class}}{'anchor', 'titleBeginWidth', 'charHeight'} = (0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{title} = $title;
        $self->{basicColor} = $basicColor;
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        my $font = $graphics->getFont();
        $self->{titleBeginWidth} = (do { use integer; $font->stringWidth($self->{title}) >> 1 });
        $self->{charHeight} = $font->getHeight();
        my $size = scalar(@{$self->{inputInfo}});
        for (my $index = 0; $index < $size; $index++) {
            do { my $ja = $self->{beginWidthArray}; my $ji = $index; $ja->[$ji] = (do { use integer; $font->stringWidth($self->{inputInfo}->[$index]) >> 1 }) };
        }
        $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->getInstance();
}


sub setInputInfoP {
    my ($self, $inputInfo) = @_;
    return $self->SUPER::setInputInfoP(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setInputInfoP');
        $self->{inputInfo} = $inputInfo;
        $self->{beginWidthArray} = [(0) x (scalar(@{$self->{inputInfo}}))];
        $self->{myFontProcessor} = $self->{updateMyFontProcessor};
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{myFontProcessor}->process($graphics);
        my $halfWidth = $self->{displayInfo}->getLastHalfWidth();
        $graphics->setColor(int($self->{basicColor} // java::lang::Object::jnpe()));
        $graphics->drawString($self->{title}, (((($halfWidth - $self->{titleBeginWidth}) & 4294967295) ^ 2147483648) - 2147483648), $self->{charHeight}, $self->{anchor});
        my $size = scalar(@{$self->{inputInfo}});
        for (my $index = 0; $index < $size; $index++) {
            $graphics->drawString($self->{inputInfo}->[$index], (((($halfWidth - $self->{beginWidthArray}->[$index]) & 4294967295) ^ 2147483648) - 2147483648), ((((((((($index + 3) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{charHeight}) & 4294967295) ^ 2147483648) - 2147483648), $self->{anchor});
        }
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::graphics::Anchor ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
use org::allbinary::graphics::font::UpdateMyFontInterface ();
# lazy: use org::allbinary::graphics::font::UpdateMyFontProcessor ();
use org::allbinary::graphics::paint::Paintable ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();

1;

