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

package org::allbinary::graphics::form::item::CustomTextBox;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::displayable::canvas::GameCommandCanvas','org::allbinary::game::input::event::RawKeyEventListener';


sub _init_fields {
    my ($self) = @_;
    $self->{textFieldItem} = undef unless exists $self->{textFieldItem};
    $self->{inputFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance();
}


sub new {
    my ($class, $cmdListener, $label, $text, $maxSize, $constraints, $font, $backgroundBasicColor, $foregroundBasicColor) = @_;
    my $self = $class->SUPER::new($cmdListener, $label, $backgroundBasicColor, $foregroundBasicColor);
    _init_fields($self);
        # super(...) made $self above
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        my $textFieldItem = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::item::ABTextFieldItem'} // java::lang::Object::jload('org::allbinary::graphics::form::item::ABTextFieldItem'))->new($self, ($java::lang::Object::jloaded{'org::allbinary::graphics::form::item::validation::TextItemVisitor'} // java::lang::Object::jload('org::allbinary::graphics::form::item::validation::TextItemVisitor'))->new(), $stringUtil->{EMPTY_STRING}, $stringUtil->{EMPTY_STRING}, $maxSize, 0, $stringUtil->{EMPTY_STRING}, $font, $backgroundBasicColor, $foregroundBasicColor);
        $textFieldItem->setString($text);
        $self->{textFieldItem} = $textFieldItem;
        $self->setTitle($label);
    return $self;
}


sub submit {
    my ($self) = @_;
    return $self->SUPER::submit(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::submit');
}


sub onEventRaw {
    my ($self, $keyCode, $deviceId, $repeated) = @_;
    return $self->SUPER::onEventRaw(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::onEventRaw');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{commonStrings}->{START})->appendint($keyCode)), $self, "onEvent");
        $self->keyPressedByDevice($keyCode, $deviceId);
}


sub keyPressed {
    my ($self, $keyCode) = @_;
    return $self->SUPER::keyPressed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keyPressed');
        $self->keyPressedByDevice($keyCode, 0);
}


sub keyReleased {
    my ($self, $keyCode) = @_;
    return $self->SUPER::keyReleased(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keyReleased');
        $self->keyReleasedByDevice($keyCode, 0);
}


sub keyRepeated {
    my ($self, $keyCode) = @_;
    return $self->SUPER::keyRepeated(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keyRepeated');
        $self->keyRepeatedByDevice($keyCode, 0);
}


sub keyPressedByDevice {
    my ($self, $keyCode, $deviceId) = @_;
    return $self->SUPER::keyPressedByDevice(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::keyPressedByDevice');
        try {
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE})->appendint($keyCode)), $self, $self->{gameInputStrings}->{KEY_PRESSED});
            my $platformKeyFactory = ($java::lang::Object::jloaded{'org::allbinary::game::input::PlatformKeyFactory'} // java::lang::Object::jload('org::allbinary::game::input::PlatformKeyFactory'))->getInstance();
            my $input = $self->{inputFactory}->getInstanceById($keyCode);
            if ($platformKeyFactory->isSubmission($input)) {
                $self->submit();
            } else {
                $self->{textFieldItem}->keyPressed($keyCode);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{gameInputStrings}->{KEY_PRESSED}, $e);
            } else { die $jexception; }}
}


sub keyReleasedByDevice {
    my ($self, $keyCode, $deviceId) = @_;
    return $self->SUPER::keyReleasedByDevice(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::keyReleasedByDevice');
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        $graphics->setColor($self->{backgroundColor});
        $graphics->fillRect(0, 0, $self->{displayInfo}->getLastWidth(), $self->{displayInfo}->getLastHeight());
        $graphics->setColor($self->{foregroundColor});
        if (!(($java::lang::Object::jloaded{'org::allbinary::J2MEUtil'} // java::lang::Object::jload('org::allbinary::J2MEUtil'))->isJ2ME())) {
            $graphics->drawString($self->getTitle(), 8, 1, 0);
        }
        $self->paintXY($graphics, 8, (((($graphics->getFont()->getHeight() + 2) & 4294967295) ^ 2147483648) - 2147483648));
        $self->SUPER::paint($graphics);
}


sub paintXY {
    my ($self, $graphics, $x, $y) = @_;
    return $self->SUPER::paintXY(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::paintXY');
        $self->{textFieldItem}->paintXY($graphics, $x, $y);
}


sub getTextFieldItem {
    my ($self) = @_;
    return $self->SUPER::getTextFieldItem(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTextFieldItem');
        return $self->{textFieldItem};
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::CommandListener ();
# lazy: use javax::microedition::lcdui::Font ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::J2MEUtil ();
use org::allbinary::game::displayable::canvas::GameCommandCanvas ();
# lazy: use org::allbinary::game::input::Input ();
# lazy: use org::allbinary::game::input::InputFactory ();
# lazy: use org::allbinary::game::input::PlatformKeyFactory ();
use org::allbinary::game::input::event::RawKeyEventListener ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
# lazy: use org::allbinary::graphics::form::item::validation::TextItemVisitor ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::graphics::form::item::ABTextFieldItem ();

1;

