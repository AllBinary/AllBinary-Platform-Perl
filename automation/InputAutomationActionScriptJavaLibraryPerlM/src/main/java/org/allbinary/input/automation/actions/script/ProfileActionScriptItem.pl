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

package org::allbinary::input::automation::actions::script::ProfileActionScriptItem;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::input::automation::actions::script::ProfileActionScriptItemInterface';

our $EDIT = "Edit";
our $DELETE = "Delete";
our $NEW_CONDITION = "New Condition";
our $NEW_INPUT = "New Input";
our $NEW_OUTPUT = "New Output";
our $NEW_COLOR_AT = "Color At";
our $NEW_TIME_INTERVAL = "Time Interval";
our $NEW_ALWAYS = "Always On/Off";
our $NEW_KEY_INPUT = "Key";
our $NEW_MOUSE_INPUT = "Mouse";
our $NEW_JOYSTICK_INPUT = "Joystick";
our $NEW_IMAGE_OUTPUT = "Image";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{jPopupMenu} = undef unless exists $self->{jPopupMenu};
}

sub new {
    my ($class, @arguments) = @_;
    return _new2($class, @arguments) if scalar(@arguments) == 2;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of ProfileActionScriptItem takes " . scalar(@arguments) . " arguments";
}


sub _new2 {
    my ($class, $label, $node) = @_;
    my $self = $class->SUPER::new($label);
    _init_fields($self);
        # super(...) made $self above
        $self->init();
        $self->{logUtil}->putF("Label: " . ($label // 'null'), $self, $self->{commonStrings}->{CONSTRUCTOR});
    return $self;
}


sub _new1 {
    my ($class, $label) = @_;
    my $self = $class->SUPER::new($label);
    _init_fields($self);
        # super(...) made $self above
        $self->init();
        $self->{logUtil}->putF("Label: " . ($label // 'null'), $self, $self->{commonStrings}->{CONSTRUCTOR});
    return $self;
}


sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
        $self->setJPopupMenu('javax::swing::JPopupMenu'->new());
        my $jMenuItemEdit = 'javax::swing::JMenuItem'->new($EDIT);
        my $jMenuItemDelete = 'javax::swing::JMenuItem'->new($DELETE);
        $jMenuItemEdit->addActionListener($self);
        $jMenuItemDelete->addActionListener($self);
        $self->getJPopupMenu()->add($jMenuItemEdit);
        $self->getJPopupMenu()->add($jMenuItemDelete);
}


# throws Exception
sub process {
    my ($self, $frame) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::process');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub getJPopupMenu {
    my ($self) = @_;
    return $self->SUPER::getJPopupMenu(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getJPopupMenu');
        return $self->{jPopupMenu};
}


sub showDialog {
    my ($self) = @_;
    return $self->SUPER::showDialog(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::showDialog');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub actionPerformed {
    my ($self, $actionEvent) = @_;
    return $self->SUPER::actionPerformed(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::actionPerformed');
        if ($actionEvent->getActionCommand()->compareTo($org::allbinary::input::automation::actions::script::ProfileActionScriptItem::EDIT) == 0) {
            $self->showDialog();
        }
}


sub setJPopupMenu {
    my ($self, $jPopupMenu) = @_;
    return $self->SUPER::setJPopupMenu(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setJPopupMenu');
        $self->{jPopupMenu} = $jPopupMenu;
}

use java::lang::Object ();
# use java::awt::event::ActionEvent ();
# use java::awt::event::ActionListener ();
# use javax::swing::JPopupMenu ();
# use javax::swing::JMenuItem ();
# use javax::swing::tree::DefaultMutableTreeNode ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Node ();
use org::allbinary::input::automation::actions::script::ProfileActionScriptItemInterface ();

1;

