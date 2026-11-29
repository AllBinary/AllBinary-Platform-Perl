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

package org::allbinary::graphics::displayable::MyCanvas;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'javax::microedition::lcdui::Canvas','org::allbinary::graphics::displayable::DisplayableInterface','org::allbinary::graphics::displayable::command::MyCommandInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{commonStrings} = 'org::allbinary::string::CommonStrings'->getInstance();
    $self->{canvasStrings} = 'org::allbinary::graphics::displayable::CanvasStrings'->getInstance();
    $self->{stringUtil} = 'org::allbinary::logic::string::StringUtil'->getInstance();
    $self->{displayInfo} = 'org::allbinary::graphics::displayable::DisplayInfoSingleton'->getInstance();
    $self->{name} = undef unless exists $self->{name};
    $self->{childNameList} = undef unless exists $self->{childNameList};
    $self->{commandStack} = undef unless exists $self->{commandStack};
    $self->{commandListener} = ($javax::microedition::lcdui::NullCommandListener::NULL_COMMAND_LISTENER // java::lang::Object::jstatic('javax::microedition::lcdui::NullCommandListener', 'NULL_COMMAND_LISTENER'));
    $self->{paused} = 0 unless exists $self->{paused};
    $self->{touchME} = 'org::allbinary::input::TouchJ2ME'->new();
}


sub new {
    my ($class, $name, $childNameList) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{logUtil}->putF($self->{commonStrings}->{CONSTRUCTOR}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->{displayInfo}->update($self, $self->{canvasStrings}->{CONSTRUCTOR});
        $self->{name} = $name;
        $self->{childNameList} = $childNameList;
        $self->{commandStack} = 'org::allbinary::logic::StdUtil'->getInstance()->createStack();
    return $self;
}


sub getWidth {
    my ($self) = @_;
    return $self->SUPER::getWidth(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWidth');
        return unpack('l', pack('L', ($self->SUPER::getWidth()) & 0xffffffff));
}


sub getHeight {
    my ($self) = @_;
    return $self->SUPER::getHeight(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHeight');
        return unpack('l', pack('L', ($self->SUPER::getHeight()) & 0xffffffff));
}


sub setFullScreenMode {
    my ($self, $mode) = @_;
    return $self->SUPER::setFullScreenMode(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFullScreenMode');
        $self->SUPER::setFullScreenMode($mode);
        $self->{displayInfo}->update($self, $self->{canvasStrings}->{SET_FULL_SCREEN_MODE});
}


sub sizeChanged {
    my ($self, $w, $h) = @_;
    return $self->SUPER::sizeChanged(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::sizeChanged');
        $self->{displayInfo}->update($self, $self->{canvasStrings}->{SIZE_CHANGED});
}


sub getCommandStack {
    my ($self) = @_;
    return $self->SUPER::getCommandStack(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCommandStack');
        return $self->{commandStack};
}


sub isCommand {
    my ($self, $command) = @_;
    return $self->SUPER::isCommand(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isCommand');
        return $self->{commandStack}->contains($command);
}


sub addCommand {
    my ($self, $command) = @_;
    return $self->SUPER::addCommand(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addCommand');
        if (!($self->{commandStack}->contains($command))) {
            $self->{commandStack}->push($command);
            $self->SUPER::addCommand($command);
        }
}


sub removeCommand {
    my ($self, $command) = @_;
    return $self->SUPER::removeCommand(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::removeCommand');
        $self->{commandStack}->removeElement($command);
        $self->SUPER::removeCommand($command);
}


sub removeAllCommands {
    my ($self) = @_;
    return $self->SUPER::removeAllCommands(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::removeAllCommands');
        my $size = $self->{commandStack}->size();
        for (my $index = 0; $index < $size; $index++) {
            $self->SUPER::removeCommand($self->{commandStack}->pop());
        }
}


sub setCommandListener {
    my ($self, $l) = @_;
    return $self->SUPER::setCommandListener(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setCommandListener');
        $self->SUPER::setCommandListener($l);
        $self->{commandListener} = $l;
}


sub getCustomCommandListener {
    my ($self) = @_;
    return $self->SUPER::getCustomCommandListener(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCustomCommandListener');
        return $self->{commandListener};
}


sub isPaused {
    my ($self) = @_;
    return $self->SUPER::isPaused(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isPaused');
        return $self->{paused};
}


sub removePauseCommand {
    my ($self) = @_;
    return $self->SUPER::removePauseCommand(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::removePauseCommand');
        $self->removeCommand('org::allbinary::graphics::displayable::command::MyCommandsFactory'->getInstance()->{PAUSE_COMMAND});
}


sub pause {
    my ($self) = @_;
    return $self->SUPER::pause(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::pause');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{canvasStrings}->{PAUSE});
        $self->removePauseCommand();
        $self->addCommand('org::allbinary::graphics::displayable::command::MyCommandsFactory'->getInstance()->{RESUME_COMMAND});
        $self->setPaused(1);
}


sub unPause {
    my ($self) = @_;
    return $self->SUPER::unPause(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::unPause');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{canvasStrings}->{UN_PAUSE});
        $self->removeCommand('org::allbinary::graphics::displayable::command::MyCommandsFactory'->getInstance()->{RESUME_COMMAND});
        $self->addCommand('org::allbinary::graphics::displayable::command::MyCommandsFactory'->getInstance()->{PAUSE_COMMAND});
        $self->setPaused(0);
}


# throws Exception
sub process {
    my ($self) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::process');
        $self->{displayInfo}->process();
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
}


sub draw {
    my ($self, $graphics) = @_;
    return $self->SUPER::draw(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::draw');
}


sub hasChild {
    my ($self, $displayable) = @_;
    return $self->SUPER::hasChild(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::hasChild');
        return $self->{childNameList}->contains($displayable->{name});
}


sub destroy {
    my ($self) = @_;
    return $self->SUPER::destroy(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::destroy');
        $self->{logUtil}->putF("Destroyed MyCanvas", $self, "destroy");
}


sub setPaused {
    my ($self, $isPaused) = @_;
    return $self->SUPER::setPaused(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPaused');
        $self->{paused} = $isPaused;
}


sub keyPressedByDevice {
    my ($self, $keyCode, $deviceId) = @_;
    return $self->SUPER::keyPressedByDevice(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::keyPressedByDevice');
}


sub keyRepeatedByDevice {
    my ($self, $keyCode, $deviceId) = @_;
    return $self->SUPER::keyRepeatedByDevice(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::keyRepeatedByDevice');
}


sub keyReleasedByDevice {
    my ($self, $keyCode, $deviceId) = @_;
    return $self->SUPER::keyReleasedByDevice(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::keyReleasedByDevice');
}


sub pointerDragged {
    my ($self, $x, $y) = @_;
    return $self->SUPER::pointerDragged(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::pointerDragged');
        $self->{touchME}->pointerDragged($x, $y);
}


sub pointerPressed {
    my ($self, $x, $y) = @_;
    return $self->SUPER::pointerPressed(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::pointerPressed');
        $self->{touchME}->pointerPressed($x, $y);
}


sub pointerReleased {
    my ($self, $x, $y) = @_;
    return $self->SUPER::pointerReleased(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::pointerReleased');
        $self->{touchME}->pointerReleased($x, $y);
}


sub nextSong {
    my ($self, $nextSongSound, $leftVolume, $rightVolume) = @_;
    return $self->SUPER::nextSong(@_[1..$#_]) if (@_ != 4 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::media::audio::Sound'))) && __PACKAGE__->can('SUPER::nextSong');
}

use java::lang::Object ();
use javax::microedition::lcdui::Canvas ();
use javax::microedition::lcdui::Command ();
use javax::microedition::lcdui::CommandListener ();
use javax::microedition::lcdui::Graphics ();
use javax::microedition::lcdui::NullCommandListener ();
use org::allbinary::graphics::displayable::command::MyCommandInterface ();
use org::allbinary::graphics::displayable::command::MyCommandsFactory ();
use org::allbinary::input::TouchJ2ME ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::string::StringUtil ();
use org::allbinary::media::audio::Sound ();
use org::allbinary::string::CommonStrings ();
use org::allbinary::util::BasicArrayList ();
use org::allbinary::logic::StdUtil ();
use org::allbinary::util::ABStack ();
use org::allbinary::graphics::displayable::DisplayableInterface ();
use org::allbinary::graphics::displayable::CanvasStrings ();
use org::allbinary::graphics::displayable::DisplayInfoSingleton ();

1;

