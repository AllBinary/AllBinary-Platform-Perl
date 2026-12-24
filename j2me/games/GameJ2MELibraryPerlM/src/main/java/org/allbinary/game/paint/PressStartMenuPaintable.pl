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

package org::allbinary::game::paint::PressStartMenuPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'org::allbinary::graphics::paint::Paintable','org::allbinary::graphics::font::UpdateMyFontInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{displayInfo} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
    $self->{PRESS_START} = "Press Screen To Start";
    $self->{KEY_START} = "Press or Click F2 To Begin";
    $self->{MENU_START} = "Press Start From The Menu To Begin";
    $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::UpdateMyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::UpdateMyFontProcessor'))->new($self);
    $self->{startString} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{timeDelayHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(1100);
    $self->{flash} = 0 unless exists $self->{flash};
    $self->{anchor} = ($org::allbinary::graphics::Anchor::TOP_LEFT // java::lang::Object::jstatic('org::allbinary::graphics::Anchor', 'TOP_LEFT'));
    $self->{beginWidth} = 0 unless exists $self->{beginWidth};
    $self->{line} = 0 unless exists $self->{line};
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'flash', 'anchor', 'beginWidth', 'line'} = (0, 0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        if (($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchScreenFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchScreenFactory'))->getInstance()->isTouch()) {
            $self->{startString} = $self->{PRESS_START};
        } elsif (($java::lang::Object::jloaded{'org::allbinary::AppletUtil'} // java::lang::Object::jload('org::allbinary::AppletUtil'))->isAppletLoader($self)) {
            $self->{startString} = $self->{KEY_START};
        } else {
            $self->{startString} = $self->{MENU_START};
        }
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        my $font = $graphics->getFont();
        $self->{beginWidth} = (do { use integer; $graphics->getFont()->stringWidth($self->{startString}) >> 1 });
        $self->{line} = (((((((((4 * ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->defaultCharWidth($font)) & 4294967295) ^ 2147483648) - 2147483648)) + (do { use integer; $font->getHeight() >> 1 })) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->getInstance();
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        if ($self->{timeDelayHelper}->isTimeTNT()) {
            if ($self->isFlash()) {
                $self->setFlash(0);
            } else {
                $self->setFlash(1);
            }
        }
        if ($self->isFlash()) {
            $self->{myFontProcessor}->process($graphics);
            $graphics->drawString($self->{startString}, (((($self->{displayInfo}->getLastHalfWidth() - $self->{beginWidth}) & 4294967295) ^ 2147483648) - 2147483648), (((($self->{displayInfo}->getLastHeight() - $self->{line}) & 4294967295) ^ 2147483648) - 2147483648), $self->{anchor});
        }
}


sub setFlash {
    my ($self, $flash) = @_;
    return $self->SUPER::setFlash(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFlash');
        $self->{flash} = $flash;
}


sub isFlash {
    my ($self) = @_;
    return $self->SUPER::isFlash(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isFlash');
        return $self->{flash};
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::AppletUtil ();
use org::allbinary::graphics::Anchor ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
use org::allbinary::graphics::font::UpdateMyFontInterface ();
# lazy: use org::allbinary::graphics::font::UpdateMyFontProcessor ();
use org::allbinary::graphics::paint::Paintable ();
# lazy: use org::allbinary::input::motion::button::TouchScreenFactory ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::time::TimeDelayHelper ();

1;

