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

package org::allbinary::game::displayable::canvas::ImmediateCommandFormInputProcessor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::displayable::canvas::CommandFormInputProcessor';


sub _init_fields {
    my ($self) = @_;
    $self->{timeHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(25);
    $self->{gameCommandCanvas} = undef unless exists $self->{gameCommandCanvas};
}


sub new {
    my ($class, $gameKeyEventList, $playerInputId, $gameCommandCanvas, $form) = @_;
    my $self = $class->SUPER::new($gameKeyEventList, $playerInputId, $gameCommandCanvas, $form);
    _init_fields($self);
        # super(...) made $self above
        $self->{gameCommandCanvas} = $gameCommandCanvas;
    return $self;
}


sub onPressGameKeyEvent {
    my ($self, $gameKeyEvent) = @_;
    return $self->SUPER::onPressGameKeyEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::onPressGameKeyEvent');
        try {
            $self->SUPER::onPressGameKeyEvent($gameKeyEvent);
            if ($self->{timeHelper}->isTimeTNT()) {
                $self->processInputList();
                $self->{gameCommandCanvas}->{repaintBehavior}->onChangeRepaint($self->getCanvas());
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{gameInputStrings}->{ON_PRESS_GAME_KEY}, $e);
            } else { die $jexception; }}
}


sub onDownGameKeyEvent {
    my ($self, $gameKeyEvent) = @_;
    return $self->SUPER::onDownGameKeyEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::onDownGameKeyEvent');
        try {
            $self->SUPER::onDownGameKeyEvent($gameKeyEvent);
            if ($self->{timeHelper}->isTimeTNT()) {
                $self->processInputList();
                $self->{gameCommandCanvas}->{repaintBehavior}->onChangeRepaint($self->getCanvas());
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{gameInputStrings}->{ON_DOWN_GAME_KEY}, $e);
            } else { die $jexception; }}
}


sub onUpGameKeyEvent {
    my ($self, $gameKeyEvent) = @_;
    return $self->SUPER::onUpGameKeyEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::event::GameKeyEvent'))) && __PACKAGE__->can('SUPER::onUpGameKeyEvent');
        try {
            $self->SUPER::onUpGameKeyEvent($gameKeyEvent);
            if ($self->{timeHelper}->isTimeTNT()) {
                $self->processInputList();
                $self->{gameCommandCanvas}->{repaintBehavior}->onChangeRepaint($self->getCanvas());
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{gameInputStrings}->{ON_UP_GAME_KEY}, $e);
            } else { die $jexception; }}
}


sub onMotionGestureEvent {
    my ($self, $motionGestureEvent) = @_;
    return $self->SUPER::onMotionGestureEvent(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::input::motion::gesture::observer::MotionGestureEvent'))) && __PACKAGE__->can('SUPER::onMotionGestureEvent');
        try {
            $self->SUPER::onMotionGestureEvent($motionGestureEvent);
            if ($self->{timeHelper}->isTimeTNT()) {
                $self->processInputList();
                $self->{gameCommandCanvas}->{repaintBehavior}->onChangeRepaint($self->getCanvas());
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "onMotionGestureEvent", $e);
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::game::input::event::GameKeyEvent ();
# lazy: use org::allbinary::graphics::form::ScrollSelectionForm ();
# lazy: use org::allbinary::input::motion::gesture::observer::MotionGestureEvent ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::game::displayable::canvas::CommandFormInputProcessor ();

1;

