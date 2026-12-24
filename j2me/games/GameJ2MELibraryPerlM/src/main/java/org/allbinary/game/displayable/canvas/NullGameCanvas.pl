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

package org::allbinary::game::displayable::canvas::NullGameCanvas;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::displayable::canvas::AllBinaryGameCanvas';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };
our $NO_GAME = "No Background Game";
our $TYPE = 1;

sub _init_fields {
    my ($self) = @_;
    $self->{runningNull} = 1;
}


sub createNull {
    my ($class) = @_;
        try {
            return 'org::allbinary::game::displayable::canvas::NullGameCanvas'->new(($java::lang::Object::jloaded{'org::allbinary::game::layer::AllBinaryGameLayerManager'} // java::lang::Object::jload('org::allbinary::game::layer::AllBinaryGameLayerManager'))->getNullInstance());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance()->put(($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{EXCEPTION}, "NullGameCanvas", ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{GET_INSTANCE}, $e);
            die java::lang::Throwable::jnew('java::lang::RuntimeException');
            } else { die $jexception; }}
}


sub getInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::displayable::canvas::NullGameCanvas::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::game::displayable::canvas::NullGameCanvas::instance = 'org::allbinary::game::displayable::canvas::NullGameCanvas'->createNull();
        }
        return $org::allbinary::game::displayable::canvas::NullGameCanvas::instance;
}


# throws Exception
sub createCanvas {
    my ($class, $gameLayerManager) = @_;
        my $nullGameCanvas = 'org::allbinary::game::displayable::canvas::NullGameCanvas'->new($gameLayerManager);
        $nullGameCanvas->setInitialized(1);
        $nullGameCanvas->setTitle($org::allbinary::game::displayable::canvas::NullGameCanvas::NO_GAME);
        return $nullGameCanvas;
}


sub new {
    my ($class, $gameLayerManager) = @_;
    @{$java::lang::Object::jpre{$class}}{'runningNull'} = (0); my $self = $class->SUPER::new(($javax::microedition::lcdui::NullCommandListener::NULL_COMMAND_LISTENER // java::lang::Object::jstatic('javax::microedition::lcdui::NullCommandListener', 'NULL_COMMAND_LISTENER')), $gameLayerManager, ($java::lang::Object::jloaded{'org::allbinary::game::score::NoHighScoresFactory'} // java::lang::Object::jload('org::allbinary::game::score::NoHighScoresFactory'))->getInstance(), ($org::allbinary::game::init::BasicBuildGameInitializerFactory::NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY // java::lang::Object::jstatic('org::allbinary::game::init::BasicBuildGameInitializerFactory', 'NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY')), 0);
    _init_fields($self);
        # super(...) made $self above
        $self->SUPER::setWait(1200);
    return $self;
}


sub isGameOver {
    my ($self) = @_;
    return $self->SUPER::isGameOver(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isGameOver');
        return 0;
}


sub setRunning {
    my ($self, $running) = @_;
    return $self->SUPER::setRunning(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setRunning');
        $self->{runningNull} = $running;
}


sub isRunning {
    my ($self) = @_;
    return $self->SUPER::isRunning(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isRunning');
        return $self->{runningNull};
}


sub pause {
    my ($self) = @_;
    return $self->SUPER::pause(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::pause');
        $self->setPaused(1);
}


sub unPause {
    my ($self) = @_;
    return $self->SUPER::unPause(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::unPause');
        $self->setPaused(0);
}


sub initCommands {
    my ($self, $cmdListener) = @_;
    return $self->SUPER::initCommands(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initCommands');
        $self->removeAllCommands();
        $self->setCommandListener($cmdListener);
}


# throws Exception
sub buildGameInit {
    my ($self, $isProgress) = @_;
    return $self->SUPER::buildGameInit(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::buildGameInit');
}


sub draw {
    my ($self, $graphics) = @_;
    return $self->SUPER::draw(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::draw');
}


sub run {
    my ($self) = @_;
    return $self->SUPER::run(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::run');
        try {
            $self->{logUtil}->putF($self->{commonStrings}->{START_RUNNABLE}, $self, $self->{commonStrings}->{RUN});
            $self->{logUtil}->putF($self->{commonStrings}->{END_RUNNABLE}, $self, $self->{commonStrings}->{RUN});
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{RUN}, $e);
            } else { die $jexception; }}
}


sub getType {
    my ($self) = @_;
    return $self->SUPER::getType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getType');
        return $org::allbinary::game::displayable::canvas::NullGameCanvas::TYPE;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::CommandListener ();
# lazy: use javax::microedition::lcdui::Graphics ();
use javax::microedition::lcdui::NullCommandListener ();
use org::allbinary::game::init::BasicBuildGameInitializerFactory ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::game::score::NoHighScoresFactory ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::game::displayable::canvas::AllBinaryGameCanvas ();

1;

