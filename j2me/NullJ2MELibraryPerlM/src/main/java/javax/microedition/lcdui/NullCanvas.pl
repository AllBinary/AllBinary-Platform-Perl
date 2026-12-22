# Generated Code Do Not Modify

package javax::microedition::lcdui::NullCanvas;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'javax::microedition::lcdui::Canvas';

tie our $NULL_CANVAS, 'java::lang::LazyStatic', sub { 'javax::microedition::lcdui::NullCanvas'->new() };


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    return $self;
}


sub setFullScreenMode {
    my ($self, $mode) = @_;
    return $self->SUPER::setFullScreenMode(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setFullScreenMode');
}


sub sizeChanged {
    my ($self, $w, $h) = @_;
    return $self->SUPER::sizeChanged(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::sizeChanged');
}


sub getCommandStack {
    my ($self) = @_;
    return $self->SUPER::getCommandStack(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCommandStack');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub isCommand {
    my ($self, $command) = @_;
    return $self->SUPER::isCommand(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::isCommand');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub addCommand {
    my ($self, $command) = @_;
    return $self->SUPER::addCommand(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addCommand');
}


sub removeCommand {
    my ($self, $command) = @_;
    return $self->SUPER::removeCommand(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::removeCommand');
}


sub removeAllCommands {
    my ($self) = @_;
    return $self->SUPER::removeAllCommands(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::removeAllCommands');
}


sub setCommandListener {
    my ($self, $l) = @_;
    return $self->SUPER::setCommandListener(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setCommandListener');
}


sub getCustomCommandListener {
    my ($self) = @_;
    return $self->SUPER::getCustomCommandListener(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getCustomCommandListener');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub isPaused {
    my ($self) = @_;
    return $self->SUPER::isPaused(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isPaused');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub removePauseCommand {
    my ($self) = @_;
    return $self->SUPER::removePauseCommand(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::removePauseCommand');
}


sub pause {
    my ($self) = @_;
    return $self->SUPER::pause(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::pause');
}


sub unPause {
    my ($self) = @_;
    return $self->SUPER::unPause(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::unPause');
}


# throws Exception
sub process {
    my ($self) = @_;
    return $self->SUPER::process(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::process');
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
}


sub destroy {
    my ($self) = @_;
    return $self->SUPER::destroy(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::destroy');
}


sub setPaused {
    my ($self, $isPaused) = @_;
    return $self->SUPER::setPaused(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setPaused');
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub pointerDragged {
    my ($self, $x, $y) = @_;
    return $self->SUPER::pointerDragged(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::pointerDragged');
}


sub pointerPressed {
    my ($self, $x, $y) = @_;
    return $self->SUPER::pointerPressed(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::pointerPressed');
}


sub pointerReleased {
    my ($self, $x, $y) = @_;
    return $self->SUPER::pointerReleased(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::pointerReleased');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::Stack ();
use javax::microedition::lcdui::Canvas ();

1;

