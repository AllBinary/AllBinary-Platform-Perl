# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

package org::allbinary::animation::text::CustomTextBoxIndexedAnimation;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::animation::IndexedAnimation','org::allbinary::game::input::event::RawKeyEventListener','org::allbinary::graphics::font::UpdateMyFontInterface','org::allbinary::animation::text::TextInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{customTextBox} = undef unless exists $self->{customTextBox};
    $self->{lastText} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{INIT_STRING};
    $self->{hasChanged} = 1;
    $self->{textChangeListener} = ($java::lang::Object::jloaded{'org::allbinary::animation::text::TextChangeListener'} // java::lang::Object::jload('org::allbinary::animation::text::TextChangeListener'))->getInstance();
}


sub new {
    my ($class, $customTextBox) = @_;
    @{$java::lang::Object::jpre{$class}}{'hasChanged'} = (0); my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::animation::AnimationBehavior'} // java::lang::Object::jload('org::allbinary::animation::AnimationBehavior'))->getInstance());
    _init_fields($self);
        # super(...) made $self above
        $self->{customTextBox} = $customTextBox;
    return $self;
}


sub setBasicColorP {
    my ($self, $basicColor) = @_;
    return $self->SUPER::setBasicColorP(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::setBasicColorP');
        $self->{customTextBox}->getTextFieldItem()->setForegroundBasicColorP($basicColor);
}


sub setBackgroundBasicColorP {
    my ($self, $basicColor) = @_;
    return $self->SUPER::setBackgroundBasicColorP(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::graphics::color::BasicColor'))) && __PACKAGE__->can('SUPER::setBackgroundBasicColorP');
        $self->{customTextBox}->getTextFieldItem()->setBackgroundBasicColorP($basicColor);
}


sub setTextWithOnMeasure {
    my ($self, $text, $textChangeListener) = @_;
    return $self->SUPER::setTextWithOnMeasure(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::setTextWithOnMeasure');
        $self->setText($text);
        $self->{textChangeListener} = $textChangeListener;
}


sub updateMeasurement {
    my ($self, $graphics) = @_;
    return $self->SUPER::updateMeasurement(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::updateMeasurement');
        my $font = $graphics->getFont();
        $self->{textChangeListener}->onMeasure();
        $self->{textChangeListener} = ($java::lang::Object::jloaded{'org::allbinary::animation::text::TextChangeListener'} // java::lang::Object::jload('org::allbinary::animation::text::TextChangeListener'))->getInstance();
}


sub setText {
    my ($self, $text) = @_;
    return $self->SUPER::setText(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setText');
        if (($self->{lastText} // "\x{110000}") ne ($text // "\x{110000}")) {
            $self->{hasChanged} = 1;
            $self->{lastText} = $text;
            $self->{customTextBox}->getTextFieldItem()->setString($text);
        }
}


sub getText {
    my ($self) = @_;
    return $self->SUPER::getText(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getText');
        return $self->{customTextBox}->getTextFieldItem()->getString();
}


sub onEventRaw {
    my ($self, $keyCode, $deviceId, $repeated) = @_;
    return $self->SUPER::onEventRaw(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::onEventRaw');
        $self->{customTextBox}->onEventRaw($keyCode, $deviceId, $repeated);
}


sub getFontHeight {
    my ($self) = @_;
    return $self->SUPER::getFontHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFontHeight');
        return $self->{customTextBox}->getTextFieldItem()->getFontHeight();
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->{customTextBox}->paintXY($graphics, $x, $y);
}


sub paintThreedXYZ {
    my ($self, $graphics, $x, $y, $z) = @_;
    return $self->SUPER::paintThreedXYZ(@_[1..$#_]) if (@_ != 5) && __PACKAGE__->can('SUPER::paintThreedXYZ');
}


sub getWidth {
    my ($self) = @_;
    return $self->SUPER::getWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWidth');
        return (((($self->SUPER::getWidth()) & 4294967295) ^ 2147483648) - 2147483648);
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::animation::AnimationBehavior ();
use org::allbinary::animation::IndexedAnimation ();
use org::allbinary::game::input::event::RawKeyEventListener ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
use org::allbinary::graphics::font::UpdateMyFontInterface ();
# lazy: use org::allbinary::graphics::form::item::CustomTextBox ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::animation::text::TextInterface ();
# lazy: use org::allbinary::animation::text::TextChangeListener ();

1;

