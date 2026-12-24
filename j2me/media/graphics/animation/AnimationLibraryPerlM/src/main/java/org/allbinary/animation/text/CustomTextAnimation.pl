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

package org::allbinary::animation::text::CustomTextAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::text::TextAnimation','org::allbinary::animation::text::TextInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{fontDebugFactory} = ($java::lang::Object::jloaded{'org::allbinary::graphics::font::FontDebugFactory'} // java::lang::Object::jload('org::allbinary::graphics::font::FontDebugFactory'))->getInstance();
    $self->{fontSize} = 0 unless exists $self->{fontSize};
    $self->{font} = undef unless exists $self->{font};
    $self->{lastText} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{INIT_STRING};
    $self->{hasChanged} = 1;
    $self->{textWidth} = 0 unless exists $self->{textWidth};
}


sub new {
    my ($class, $text, $fontSize, $animationBehavior) = @_;
    @{$java::lang::Object::jpre{$class}}{'fontSize', 'hasChanged', 'textWidth'} = (0, 0, 0); my $self = $class->SUPER::new($text, $animationBehavior);
    _init_fields($self);
        # super(...) made $self above
        $self->{fontSize} = $fontSize;
        $self->{font} = 'javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_PLAIN // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_PLAIN')), $fontSize);
    return $self;
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->{myFontProcessor}->process($graphics);
        my $existingFont = $graphics->getFont();
        $self->{fontDebugFactory}->setFont($self->{font}, $graphics);
        $self->SUPER::paintXYNoUpdate($graphics, $x, $y);
        $self->{fontDebugFactory}->setFont($existingFont, $graphics);
}


sub setScale {
    my ($self, $scaleX, $scaleY) = @_;
    return $self->SUPER::setScale(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setScale');
        if ($scaleX != $scaleY) {
            die java::lang::Throwable::jnew('java::lang::RuntimeException');
        }
        $self->{hasChanged} = 1;
        $self->{font} = 'javax::microedition::lcdui::Font'->getFont(($javax::microedition::lcdui::Font::FACE_SYSTEM // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'FACE_SYSTEM')), ($javax::microedition::lcdui::Font::STYLE_PLAIN // java::lang::Object::jstatic('javax::microedition::lcdui::Font', 'STYLE_PLAIN')), java::lang::Object::jd2i(($self->{fontSize} * $scaleX)));
}


sub setTextWithOnMeasure {
    my ($self, $text, $textChangeListener) = @_;
    return $self->SUPER::setTextWithOnMeasure(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setTextWithOnMeasure');
        $self->SUPER::setTextWithOnMeasure($text, $textChangeListener);
}


sub setText {
    my ($self, $text) = @_;
    return $self->SUPER::setText(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setText');
        if (($self->{lastText} // "\x{110000}") ne ($text // "\x{110000}")) {
            $self->{hasChanged} = 1;
            $self->{lastText} = $text;
            $self->SUPER::setText($text);
        }
}


sub getText {
    my ($self) = @_;
    return $self->SUPER::getText(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getText');
        return $self->{lastText};
}


sub getWidth {
    my ($self) = @_;
    return $self->SUPER::getWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWidth');
        if ($self->{hasChanged}) {
            $self->{textWidth} = $self->{font}->stringWidth($self->{textArrayP}->[0]);
            $self->{hasChanged} = 0;
        }
        return $self->{textWidth};
}


sub getFontHeight {
    my ($self) = @_;
    return $self->SUPER::getFontHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFontHeight');
        return $self->{font}->getHeight();
}

use java::lang::Object ();
use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
# lazy: use org::allbinary::graphics::font::FontDebugFactory ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::animation::text::TextAnimation ();
use org::allbinary::animation::text::TextInterface ();

1;

