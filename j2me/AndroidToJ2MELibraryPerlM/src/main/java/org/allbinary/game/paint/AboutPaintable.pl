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

#AndroidToJ2ME
package org::allbinary::game::paint::AboutPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::graphics::paint::Paintable','org::allbinary::graphics::font::UpdateMyFontInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{displayInfoSingleton} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
    $self->{ABOUT} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::CanvasStrings'} // java::lang::Object::jload('org::allbinary::graphics::displayable::CanvasStrings'))->getInstance()->{ABOUT};
    $self->{info} = undef unless exists $self->{info};
    $self->{developers} = undef unless exists $self->{developers};
    $self->{paintableArray} = [$self];
    $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::UpdateMyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::UpdateMyFontProcessor'))->new($self);
    $self->{charHeight} = 0 unless exists $self->{charHeight};
    $self->{aboutBeginWidth} = 0 unless exists $self->{aboutBeginWidth};
    $self->{infoBeginWidth} = undef unless exists $self->{infoBeginWidth};
    $self->{developersBeginWidth} = undef unless exists $self->{developersBeginWidth};
    $self->{anchor} = ($org::allbinary::graphics::Anchor::TOP_LEFT // java::lang::Object::jstatic('org::allbinary::graphics::Anchor', 'TOP_LEFT'));
}


sub getInstance {
    my ($class, $info, $developers) = @_;
        return 'org::allbinary::game::paint::AboutPaintable'->new($info, $developers);
}


sub new {
    my ($class, $info, $developers) = @_;
    @{$java::lang::Object::jpre{$class}}{'charHeight', 'aboutBeginWidth', 'anchor'} = (0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{info} = $info;
        $self->{infoBeginWidth} = [(0) x (scalar(@{$self->{info}}))];
        $self->{developers} = $developers;
        $self->{developersBeginWidth} = [(0) x (scalar(@{$self->{developers}}))];
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        my $font = $graphics->getFont();
        $self->{charHeight} = $font->getHeight();
        $self->{aboutBeginWidth} = (do { use integer; $font->stringWidth($self->{ABOUT}) >> 1 });
        my $infoSize = scalar(@{$self->{info}});
        for (my $index = 0; $index < $infoSize; $index++) {
            do { my $ja = $self->{infoBeginWidth}; my $ji = $index; $ja->[$ji] = (do { use integer; $font->stringWidth($self->{info}->[$index]) >> 1 }) };
        }
        my $size = scalar(@{$self->{developers}});
        for (my $index = 0; $index < $size; $index++) {
            do { my $ja = $self->{developersBeginWidth}; my $ji = $index; $ja->[$ji] = (do { use integer; $font->stringWidth($self->{developers}->[$index]) >> 1 }) };
        }
        $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->getInstance();
}


sub getPaintableArrayInstance {
    my ($self) = @_;
    return $self->SUPER::getPaintableArrayInstance(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPaintableArrayInstance');
        return $self->{paintableArray};
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $self->{myFontProcessor}->process($graphics);
        my $halfWidth = $self->{displayInfoSingleton}->getLastHalfWidth();
        $graphics->drawString($self->{ABOUT}, (((($halfWidth - $self->{aboutBeginWidth}) & 4294967295) ^ 2147483648) - 2147483648), ((((2 * $self->{charHeight}) & 4294967295) ^ 2147483648) - 2147483648), $self->{anchor});
        my $infoSize = scalar(@{$self->{info}});
        for (my $index = 0; $index < $infoSize; $index++) {
            $graphics->drawString($self->{info}->[$index], (((($halfWidth - $self->{infoBeginWidth}->[$index]) & 4294967295) ^ 2147483648) - 2147483648), (((((((((4 + $index) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{charHeight}) & 4294967295) ^ 2147483648) - 2147483648), $self->{anchor});
        }
        my $size = scalar(@{$self->{developers}});
        for (my $index = 0; $index < $size; $index++) {
            $graphics->drawString($self->{developers}->[$index], (((($halfWidth - $self->{developersBeginWidth}->[$index]) & 4294967295) ^ 2147483648) - 2147483648), (((((((((5 + $infoSize + $index) & 4294967295) ^ 2147483648) - 2147483648)) * $self->{charHeight}) & 4294967295) ^ 2147483648) - 2147483648), $self->{anchor});
        }
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
use org::allbinary::graphics::Anchor ();
# lazy: use org::allbinary::graphics::displayable::CanvasStrings ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
use org::allbinary::graphics::font::UpdateMyFontInterface ();
# lazy: use org::allbinary::graphics::font::UpdateMyFontProcessor ();
use org::allbinary::graphics::paint::Paintable ();

1;

