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

package org::allbinary::midlet::AllBinaryMidlet;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'javax::microedition::midlet::MIDlet','javax::microedition::lcdui::CommandListener';

tie our $NULL_ALLBINARY_MIDLET, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{SET_DISPLAY} = "setDisplay";
    $self->{SETTING_} = "Setting: ";
    $self->{_DISPLAY_} = " Display: ";
    $self->{SETTING_NO_TITLE} = "Setting: No Title, Display: ";
    $self->{hashtable} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashtable();
    $self->{midletDestroyed} = 0 unless exists $self->{midletDestroyed};
}


sub getNullInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame($org::allbinary::midlet::AllBinaryMidlet::NULL_ALLBINARY_MIDLET, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::midlet::AllBinaryMidlet::NULL_ALLBINARY_MIDLET = 'org::allbinary::midlet::AllBinaryMidlet'->new();
        }
        return $org::allbinary::midlet::AllBinaryMidlet::NULL_ALLBINARY_MIDLET;
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'midletDestroyed'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{logUtil}->putF($self->{commonStrings}->{CONSTRUCTOR}, $self, "AllBinaryMidlet::AllBinaryMidlet");
    return $self;
}


sub setDisplay {
    my ($self, $newDisplay) = @_;
    return $self->SUPER::setDisplay(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDisplay');
        my $title = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
        if (!java::lang::Object::jsame($newDisplay, ($javax::microedition::lcdui::NullCanvas::NULL_CANVAS // java::lang::Object::jstatic('javax::microedition::lcdui::NullCanvas', 'NULL_CANVAS')))
            ) {
            $title = $newDisplay->getTitle();
            if (!defined($title)) {
                $title = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
            }
            $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{SETTING_})->append($title)->append($self->{_DISPLAY_})->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($newDisplay))), $self, $self->{SET_DISPLAY});
        }
        my $display = $self->getDisplay();
        $display->setCurrent($newDisplay);
}


sub getDisplay {
    my ($self) = @_;
    return $self->SUPER::getDisplay(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getDisplay');
        return ($java::lang::Object::jloaded{'javax::microedition::lcdui::Display'} // java::lang::Object::jload('javax::microedition::lcdui::Display'))->getDisplay($self);
}


sub getCurrentDisplayable {
    my ($self) = @_;
    return $self->SUPER::getCurrentDisplayable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentDisplayable');
        return ($java::lang::Object::jloaded{'javax::microedition::lcdui::Display'} // java::lang::Object::jload('javax::microedition::lcdui::Display'))->getDisplay($self)->getCurrent();
}


sub setDestroyed {
    my ($self, $destroyed) = @_;
    return $self->SUPER::setDestroyed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setDestroyed');
        $self->{midletDestroyed} = $destroyed;
}


sub isDestroyed {
    my ($self) = @_;
    return $self->SUPER::isDestroyed(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isDestroyed');
        return $self->{midletDestroyed};
}


# throws MIDletStateChangeException
sub startApp {
    my ($self) = @_;
    return $self->SUPER::startApp(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::startApp');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{PERFORMANCE_MESSAGE}, $self);
}


sub pauseApp {
    my ($self) = @_;
    return $self->SUPER::pauseApp(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::pauseApp');
        ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::ForcedLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::ForcedLogUtil'))->log(($java::lang::Object::jloaded{'org::allbinary::logic::util::event::EventStrings'} // java::lang::Object::jload('org::allbinary::logic::util::event::EventStrings'))->getInstance()->{PERFORMANCE_MESSAGE}, $self);
}


sub destroyAppInRunnable {
    my ($self, $unconditional, $isProgress) = @_;
    return $self->SUPER::destroyAppInRunnable(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::destroyAppInRunnable');
}


sub destroyApp {
    my ($self, $unconditional) = @_;
    return $self->SUPER::destroyApp(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::destroyApp');
        my $METHOD_NAME = "AllBinaryMidlet::destroyApp";
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $METHOD_NAME);
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(($java::lang::Object::jloaded{'org::allbinary::system::Memory'} // java::lang::Object::jload('org::allbinary::system::Memory'))->getInfo(), $self, $METHOD_NAME);
            $self->setDestroyed(1);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $METHOD_NAME, $e);
            } else { die $jexception; }}
}


# throws Exception
sub setStartStateHashtable {
    my ($self, $hashtable) = @_;
    return $self->SUPER::setStartStateHashtable(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::ABHashtable'))) && __PACKAGE__->can('SUPER::setStartStateHashtable');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START_LABEL})->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($hashtable))), $self, "setStartStateHashtable");
        $self->{hashtable} = $hashtable;
}


# throws Exception
sub getStartStateHashtable {
    my ($self) = @_;
    return $self->SUPER::getStartStateHashtable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getStartStateHashtable');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START_LABEL})->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($self->{hashtable}))), $self, "getStartStateHashtable");
        return $self->{hashtable};
}


# throws Exception
sub getCurrentStateHashtable {
    my ($self) = @_;
    return $self->SUPER::getCurrentStateHashtable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCurrentStateHashtable');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "getStateHashtable");
        return ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->{NULL_TABLE};
}


sub commandAction {
    my ($self, $command, $displayable) = @_;
    return $self->SUPER::commandAction(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::commandAction');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Command ();
use javax::microedition::lcdui::CommandListener ();
# lazy: use javax::microedition::lcdui::Display ();
# lazy: use javax::microedition::lcdui::Displayable ();
use javax::microedition::lcdui::NullCanvas ();
use javax::microedition::midlet::MIDlet ();
# lazy: use javax::microedition::midlet::MIDletStateChangeException ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::ForcedLogUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::util::event::EventStrings ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::system::Memory ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::util::ABHashtable ();

1;

