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

package org::allbinary::game::graphics::hud::BasicHud;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::graphics::font::UpdateMyFontInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{canvasStrings} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::CanvasStrings'} // java::lang::Object::jload('org::allbinary::graphics::displayable::CanvasStrings'))->getInstance();
    $self->{basicSetColorUtil} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorSetUtil'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorSetUtil'))->getInstance();
    $self->{displayInfo} = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
    $self->{updateMyFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::UpdateMyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::UpdateMyFontProcessor'))->new($self);
    $self->{myFontProcessor} = $self->{updateMyFontProcessor};
    $self->{location} = 0 unless exists $self->{location};
    $self->{direction} = 0 unless exists $self->{direction};
    $self->{bufferZone} = 0 unless exists $self->{bufferZone};
    $self->{bufferZoneY} = 0 unless exists $self->{bufferZoneY};
    $self->{hudGraphicsPosition} = ($org::allbinary::game::graphics::hud::HudGraphicsPosition::NULL_HUD_GRAPHICS_POSITION // java::lang::Object::jstatic('org::allbinary::game::graphics::hud::HudGraphicsPosition', 'NULL_HUD_GRAPHICS_POSITION'));
    $self->{x} = 0 unless exists $self->{x};
    $self->{y} = 0 unless exists $self->{y};
    $self->{basicColor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::color::BasicColorFactory'} // java::lang::Object::jload('org::allbinary::graphics::color::BasicColorFactory'))->getInstance()->{BLACK};
    $self->{color} = 0 unless exists $self->{color};
    $self->{updateMaxWidth} = 0 unless exists $self->{updateMaxWidth};
    $self->{updateMaxHeight} = 0 unless exists $self->{updateMaxHeight};
    $self->{offsetY} = 0 unless exists $self->{offsetY};
}


sub new {
    my ($class, $location, $direction, $bufferZone, $basicColor) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setLocation($location);
        $self->setDirection($direction);
        $self->setBufferZone($bufferZone);
        $self->onDisplayChangeEvent(($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance()->{displayChangeEvent});
        $self->setBasicColorP($basicColor);
        $self->{color} = int($basicColor // java::lang::Object::jnpe());
    return $self;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
        try {
            $self->{hudGraphicsPosition} = $self->getHudGraphicsPositionWH($self->{displayInfo}->getLastWidth(), $self->{displayInfo}->getLastHeight(), $self->{updateMaxWidth}, $self->{updateMaxHeight});
            $self->{x} = $self->{hudGraphicsPosition}->getPoint()->getX();
            $self->setY($self->{hudGraphicsPosition}->getPoint()->getY());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $self->{canvasStrings}->{ON_DISPLAY_CHANGE_EVENT}, $e);
            } else { die $jexception; }}
        $self->{myFontProcessor} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::MyFontProcessor'} // java::lang::Object::jload('org::allbinary::graphics::font::MyFontProcessor'))->getInstance();
}


sub getLocation {
    my ($self) = @_;
        return $self->{location};
}


sub getDirection {
    my ($self) = @_;
        return $self->{direction};
}


# throws Exception
sub getHudGraphicsPositionWH {
    my ($self, $width, $height, $maxWidth, $maxHeight) = @_;
        my $x = 0;
        my $y = 0;
        my $anchor = 0;
        my $basicHudFactory = ($java::lang::Object::jloaded{'org::allbinary::game::graphics::hud::BasicHudFactory'} // java::lang::Object::jload('org::allbinary::game::graphics::hud::BasicHudFactory'))->getInstance();
        if ($basicHudFactory->{BOTTOMLEFT} == $self->getLocation()) {
            $x = (((($self->{bufferZone} + 2) & 4294967295) ^ 2147483648) - 2147483648);
            $y = (((($height - $maxHeight - $self->{bufferZone}) & 4294967295) ^ 2147483648) - 2147483648);
            $anchor = ((((($javax::microedition::lcdui::Graphics::BOTTOM // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'BOTTOM')) & ($javax::microedition::lcdui::Graphics::LEFT // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'LEFT'))) & 4294967295) ^ 2147483648) - 2147483648);
        } elsif ($basicHudFactory->{BOTTOMRIGHT} == $self->getLocation()) {
            $x = (((($width - $maxWidth) & 4294967295) ^ 2147483648) - 2147483648);
            $y = (((($height - $maxHeight - $self->{bufferZone}) & 4294967295) ^ 2147483648) - 2147483648);
            $anchor = ((((($javax::microedition::lcdui::Graphics::BOTTOM // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'BOTTOM')) & ($javax::microedition::lcdui::Graphics::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'RIGHT'))) & 4294967295) ^ 2147483648) - 2147483648);
        } elsif ($basicHudFactory->{TOPLEFT} == $self->getLocation()) {
            $x = (((($self->{bufferZone} + 2) & 4294967295) ^ 2147483648) - 2147483648);
            $y = $self->{bufferZoneY};
            $anchor = ($org::allbinary::graphics::Anchor::TOP_LEFT // java::lang::Object::jstatic('org::allbinary::graphics::Anchor', 'TOP_LEFT'));
        } elsif ($basicHudFactory->{TOPRIGHT} == $self->getLocation()) {
            $x = (((($width - $maxWidth) & 4294967295) ^ 2147483648) - 2147483648);
            $y = $self->{bufferZoneY};
            $anchor = ((((($javax::microedition::lcdui::Graphics::TOP // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'TOP')) & ($javax::microedition::lcdui::Graphics::RIGHT // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'RIGHT'))) & 4294967295) ^ 2147483648) - 2147483648);
        } elsif ($basicHudFactory->{TOPCENTER} == $self->getLocation()) {
            $x = (int(((((($width - $maxWidth) & 4294967295) ^ 2147483648) - 2147483648)) / 2));
            $y = $self->{bufferZoneY};
            $anchor = ((((($javax::microedition::lcdui::Graphics::TOP // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'TOP')) & ($javax::microedition::lcdui::Graphics::HCENTER // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'HCENTER'))) & 4294967295) ^ 2147483648) - 2147483648);
        } elsif ($basicHudFactory->{BOTTOMCENTER} == $self->getLocation()) {
            $x = (int(((((($width - $maxWidth) & 4294967295) ^ 2147483648) - 2147483648)) / 2));
            $y = (((($height - $maxHeight - $self->{bufferZone}) & 4294967295) ^ 2147483648) - 2147483648);
            $anchor = ((((($javax::microedition::lcdui::Graphics::BOTTOM // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'BOTTOM')) & ($javax::microedition::lcdui::Graphics::HCENTER // java::lang::Object::jstatic('javax::microedition::lcdui::Graphics', 'HCENTER'))) & 4294967295) ^ 2147483648) - 2147483648);
        } elsif ($basicHudFactory->{ABSOLUTE} == $self->getLocation()) {
            $x = $maxHeight;
            $y = $maxWidth;
            $anchor = 0;
        }
        return 'org::allbinary::game::graphics::hud::HudGraphicsPosition'->new($self->getPoint($x, $y), $anchor);
}


sub onEvent {
    my ($self, $eventObject) = @_;
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{PERFORMANCE_MESSAGE}, $self);
}


sub onDisplayChangeEvent {
    my ($self, $displayChangeEvent) = @_;
        $self->{myFontProcessor} = $self->{updateMyFontProcessor};
}


sub getPoint {
    my ($self, $x, $y) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::graphics::PointFactory'} // java::lang::Object::jload('org::allbinary::graphics::PointFactory'))->getInstance()->createXY($x, $y);
}


sub getBufferZone {
    my ($self) = @_;
        return $self->{bufferZone};
}


sub setBufferZone {
    my ($self, $bufferZone) = @_;
        $self->{bufferZone} = $bufferZone;
        if (($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isHTML()) {
            $self->{bufferZoneY} = $self->{bufferZone};
        } else {
            $self->{bufferZoneY} = (((($self->{bufferZone} + 5) & 4294967295) ^ 2147483648) - 2147483648);
        }
}


sub setLocation {
    my ($self, $location) = @_;
        $self->{location} = $location;
}


sub setDirection {
    my ($self, $direction) = @_;
        $self->{direction} = $direction;
}


sub getHudGraphicsPosition {
    my ($self) = @_;
        return $self->{hudGraphicsPosition};
}


sub getColor {
    my ($self) = @_;
        return $self->{color};
}


sub getX {
    my ($self) = @_;
        return $self->{x};
}


sub setX {
    my ($self, $x) = @_;
        $self->{x} = $x;
}


sub setBasicColorP {
    my ($self, $basicColor) = @_;
        $self->{basicColor} = $basicColor;
}


sub getBasicColorP {
    my ($self) = @_;
        return $self->{basicColor};
}


sub setY {
    my ($self, $y) = @_;
        $self->{y} = $y;
}


sub getY {
    my ($self) = @_;
        return $self->{y};
}


sub paintSSO {
    my ($self, $graphics, $string, $string2, $offset) = @_;
        $self->{myFontProcessor}->process($graphics);
        $self->{basicSetColorUtil}->setBasicColorP($graphics, $self->getBasicColorP());
        $graphics->drawString($string, $self->{x}, $self->getY(), $self->{hudGraphicsPosition}->getAnchor());
        $graphics->drawString($string2, (((($self->{x} + $offset) & 4294967295) ^ 2147483648) - 2147483648), $self->getY(), $self->{hudGraphicsPosition}->getAnchor());
}


sub paintSSOO {
    my ($self, $graphics, $string, $string2, $offset, $offset2) = @_;
        $self->{myFontProcessor}->process($graphics);
        $graphics->setColor($self->getColor());
        $graphics->drawString($string, (((($self->{x} + $offset) & 4294967295) ^ 2147483648) - 2147483648), $self->getY(), $self->{hudGraphicsPosition}->getAnchor());
        $graphics->drawString($string2, (((($self->{x} + $offset2) & 4294967295) ^ 2147483648) - 2147483648), $self->getY(), $self->{hudGraphicsPosition}->getAnchor());
}


sub paintDXY {
    my ($self, $graphics, $charArray, $offset, $len, $charArray2, $offset2, $len2, $xOffset, $xOffset2) = @_;
        $self->{myFontProcessor}->process($graphics);
        $self->{basicSetColorUtil}->setBasicColorP($graphics, $self->getBasicColorP());
        my $y = $self->getY();
        $graphics->drawChars($charArray, $offset, $len, (((($self->{x} + $xOffset) & 4294967295) ^ 2147483648) - 2147483648), $y, $self->{hudGraphicsPosition}->getAnchor());
        $graphics->drawChars($charArray2, $offset2, $len2, (((($self->{x} + $xOffset2) & 4294967295) ^ 2147483648) - 2147483648), $y, $self->{hudGraphicsPosition}->getAnchor());
}


sub paintDX {
    my ($self, $graphics, $charArray, $offset, $len, $charArray2, $offset2, $len2, $xOffset) = @_;
        $self->{myFontProcessor}->process($graphics);
        $self->{basicSetColorUtil}->setBasicColorP($graphics, $self->getBasicColorP());
        my $y = $self->getY();
        $graphics->drawChars($charArray, $offset, $len, $self->{x}, $y, $self->{hudGraphicsPosition}->getAnchor());
        $graphics->drawChars($charArray2, $offset2, $len2, (((($self->{x} + $xOffset) & 4294967295) ^ 2147483648) - 2147483648), $y, $self->{hudGraphicsPosition}->getAnchor());
}


sub paintOffsetAndLength {
    my ($self, $graphics, $charArray, $offset, $len) = @_;
        $self->{myFontProcessor}->process($graphics);
        $self->{basicSetColorUtil}->setBasicColorP($graphics, $self->getBasicColorP());
        my $y = $self->getY();
        $graphics->drawChars($charArray, $offset, $len, $self->{x}, $y, $self->{hudGraphicsPosition}->getAnchor());
}


sub paintString {
    my ($self, $graphics, $string) = @_;
        $self->{myFontProcessor}->process($graphics);
        $self->{basicSetColorUtil}->setBasicColorP($graphics, $self->getBasicColorP());
        my $y = (((($self->getY() + $self->{offsetY}) & 4294967295) ^ 2147483648) - 2147483648);
        $graphics->drawString($string, $self->{x}, $y, $self->{hudGraphicsPosition}->getAnchor());
}

use java::lang::Object ();
use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::J2MEUtil ();
use org::allbinary::graphics::Anchor ();
# lazy: use org::allbinary::graphics::GPoint ();
# lazy: use org::allbinary::graphics::PointFactory ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::color::BasicColorFactory ();
# lazy: use org::allbinary::graphics::color::BasicColorSetUtil ();
# lazy: use org::allbinary::graphics::displayable::CanvasStrings ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::graphics::displayable::event::DisplayChangeEvent ();
# lazy: use org::allbinary::graphics::font::MyFontProcessor ();
use org::allbinary::graphics::font::UpdateMyFontInterface ();
# lazy: use org::allbinary::graphics::font::UpdateMyFontProcessor ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::util::event::AllBinaryEventObject ();
# lazy: use org::allbinary::logic::util::event::EventStrings ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::game::graphics::hud::HudGraphicsPosition ();
# lazy: use org::allbinary::game::graphics::hud::BasicHudFactory ();

1;

