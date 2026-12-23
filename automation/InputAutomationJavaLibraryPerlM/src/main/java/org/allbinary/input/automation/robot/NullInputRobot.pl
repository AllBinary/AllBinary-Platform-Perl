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

package org::allbinary::input::automation::robot::NullInputRobot;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::input::automation::AbstractInputRobot','org::allbinary::input::automation::robot::InputRobotInterface';

our $LIBRARY_NAME = "null";
our $NAME = "NULL";

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new(undef);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub getName {
    my ($self) = @_;
    return $self->SUPER::getName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getName');
        return $org::allbinary::input::automation::robot::NullInputRobot::NAME;
}


sub getHelpSet {
    my ($self) = @_;
    return $self->SUPER::getHelpSet(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHelpSet');
        return undef;
}


sub getMousePoint {
    my ($self) = @_;
    return $self->SUPER::getMousePoint(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMousePoint');
        return ($java::lang::Object::jloaded{'org::allbinary::input::automation::PointFactory'} // java::lang::Object::jload('org::allbinary::input::automation::PointFactory'))->getInstance(0, 0);
}


sub keyPress {
    my ($self, $keycode) = @_;
    return $self->SUPER::keyPress(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keyPress');
        $self->{logUtil}->putF("KeyCode: " . ($keycode // 'null'), $self, "keyPress");
}


sub keyRelease {
    my ($self, $keycode) = @_;
    return $self->SUPER::keyRelease(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::keyRelease');
        $self->{logUtil}->putF("KeyCode: " . ($keycode // 'null'), $self, "keyRelease");
}


sub mouseMove_j2 {
    my ($self, $x, $y) = @_;
        $self->{logUtil}->putF("X: " . ($x // 'null') . " Y: " . ($y // 'null'), $self, "mouseMove");
}


sub mousePress {
    my ($self, $buttons) = @_;
    return $self->SUPER::mousePress(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::mousePress');
        $self->{logUtil}->putF("Buttons: " . ($buttons // 'null'), $self, "mousePress");
}


sub mouseRelease {
    my ($self, $buttons) = @_;
    return $self->SUPER::mouseRelease(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::mouseRelease');
        $self->{logUtil}->putF("Buttons: " . ($buttons // 'null'), $self, "mouseRelease");
}


sub createScreenCapture {
    my ($self, $screenRect) = @_;
    return $self->SUPER::createScreenCapture(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::createScreenCapture');
        return undef;
}


sub delay {
    my ($self, $ms) = @_;
    return $self->SUPER::delay(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::delay');
}


sub getAutoDelay {
    my ($self) = @_;
    return $self->SUPER::getAutoDelay(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAutoDelay');
        return -1;
}


sub getPixelColor {
    my ($self, $x, $y) = @_;
    return $self->SUPER::getPixelColor(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::getPixelColor');
        return undef;
}


sub isAutoWaitForIdle {
    my ($self) = @_;
    return $self->SUPER::isAutoWaitForIdle(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isAutoWaitForIdle');
        return 0;
}


sub mouseWheel {
    my ($self, $wheelAmt) = @_;
    return $self->SUPER::mouseWheel(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::mouseWheel');
}


sub setAutoDelay {
    my ($self, $ms) = @_;
    return $self->SUPER::setAutoDelay(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAutoDelay');
}


sub setAutoWaitForIdle {
    my ($self, $isOn) = @_;
    return $self->SUPER::setAutoWaitForIdle(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setAutoWaitForIdle');
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        return "DirectXWindowsInputRobot";
}


sub waitForIdle {
    my ($self) = @_;
    return $self->SUPER::waitForIdle(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::waitForIdle');
}


sub mouseMove_j1 {
    my ($self, $point) = @_;
        $self->SUPER::mouseMove($point);
}

sub mouseMove {
    my ($invocant, @arguments) = @_;
    return mouseMove_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return mouseMove_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::mouseMove(@arguments) if __PACKAGE__->can('SUPER::mouseMove');
    die "No method mouseMove takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub mouseMoveToTarget_j1 {
    my ($self, $rectangle) = @_;
        $self->SUPER::mouseMoveToTarget($rectangle);
}


# throws Exception
sub mouseMoveToTarget_j3 {
    my ($self, $rectangle, $x, $y) = @_;
        $self->SUPER::mouseMoveToTarget($rectangle, $x, $y);
}

sub mouseMoveToTarget {
    my ($invocant, @arguments) = @_;
    return mouseMoveToTarget_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return mouseMoveToTarget_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::mouseMoveToTarget(@arguments) if __PACKAGE__->can('SUPER::mouseMoveToTarget');
    die "No method mouseMoveToTarget takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
# use java::awt::Point ();
# use java::awt::Rectangle ();
# use java::awt::Color ();
# use java::awt::image::BufferedImage ();
# use javax::help::HelpSet ();
use org::allbinary::input::automation::AbstractInputRobot ();
# lazy: use org::allbinary::input::automation::PointFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::input::automation::robot::InputRobotInterface ();

1;

