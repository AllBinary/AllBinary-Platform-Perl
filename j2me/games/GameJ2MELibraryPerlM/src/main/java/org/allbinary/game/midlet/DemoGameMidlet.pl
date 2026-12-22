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

package org::allbinary::game::midlet::DemoGameMidlet;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::midlet::GameMidlet';



sub new {
    my ($class, $clientInformationFactory) = @_;
    my $self = $class->SUPER::new($clientInformationFactory);
        # super(...) made $self above
    return $self;
}


# throws Exception
sub isContinue {
    my ($self) = @_;
    return $self->SUPER::isContinue(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isContinue');
        my $hashtable = $self->getStartStateHashtable();
        if (defined($hashtable) && $hashtable->size() > 0) {
            return 1;
        } else {
            return 0;
        }
}


sub getHighestLevel {
    my ($self) = @_;
    return $self->SUPER::getHighestLevel(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHighestLevel');
        return 1;
}


# throws Exception
sub createDemoGameCanvasRunnableInterface {
    my ($self) = @_;
    return $self->SUPER::createDemoGameCanvasRunnableInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createDemoGameCanvasRunnableInterface');
        $self->{logUtil}->putF($self->{commonStrings}->{NOT_IMPLEMENTED}, $self, $self->{commonStrings}->{CREATE});
        return ($org::allbinary::game::displayable::canvas::NullGameCanvasRunnable::NULL_GAME_CANVAS_RUNNABLE // java::lang::Object::jstatic('org::allbinary::game::displayable::canvas::NullGameCanvasRunnable', 'NULL_GAME_CANVAS_RUNNABLE'));
}


# throws Exception
sub createGameCanvasRunnable {
    my ($self, $allBinaryGameLayerManager) = @_;
    return $self->SUPER::createGameCanvasRunnable(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::layer::AllBinaryGameLayerManager'))) && __PACKAGE__->can('SUPER::createGameCanvasRunnable');
        die java::lang::Throwable::jnew('java::lang::Exception', $self->{commonStrings}->{NOT_IMPLEMENTED});
}


# throws Exception
sub createGameCanvasRunnableInterface {
    my ($self) = @_;
    return $self->SUPER::createGameCanvasRunnableInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createGameCanvasRunnableInterface');
        return $self->createGameCanvasRunnable($self->createGameLayerManager());
}


sub demoSetup {
    my ($self) = @_;
    return $self->SUPER::demoSetup(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::demoSetup');
}


sub postDemoSetup {
    my ($self) = @_;
    return $self->SUPER::postDemoSetup(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::postDemoSetup');
}


# throws Exception
sub setDemo {
    my ($self) = @_;
    return $self->SUPER::setDemo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setDemo');
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "setDemo");
        my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance();
        $progressCanvas->start();
        ($java::lang::Object::jloaded{'org::allbinary::thread::PrimaryThreadPool'} // java::lang::Object::jload('org::allbinary::thread::PrimaryThreadPool'))->getInstance()->runTask(($java::lang::Object::jloaded{'org::allbinary::game::midlet::DemoRunnable'} // java::lang::Object::jload('org::allbinary::game::midlet::DemoRunnable'))->new($self));
}


# throws Exception
sub createGame {
    my ($self) = @_;
    return $self->SUPER::createGame(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createGame');
        my $CREATE_GAME = "createGame";
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $CREATE_GAME);
        my $progressCanvas = ($java::lang::Object::jloaded{'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'} // java::lang::Object::jload('org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'))->getInstance();
        $progressCanvas->start();
        my $hashtable = $self->getStartStateHashtable();
        $self->setStartStateHashtable(($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->{NULL_TABLE});
        ($java::lang::Object::jloaded{'org::allbinary::thread::PrimaryThreadPool'} // java::lang::Object::jload('org::allbinary::thread::PrimaryThreadPool'))->getInstance()->runTask(($java::lang::Object::jloaded{'org::allbinary::game::midlet::CreateGameRunnable'} // java::lang::Object::jload('org::allbinary::game::midlet::CreateGameRunnable'))->new($self, $hashtable));
        $self->{logUtil}->putF($self->{commonStrings}->{END}, $self, $CREATE_GAME);
}


sub isReady {
    my ($self) = @_;
    return $self->SUPER::isReady(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isReady');
        return 1;
}

use java::lang::Object ();
# lazy: use org::allbinary::game::displayable::canvas::GameCanvasRunnableInterface ();
# lazy: use org::allbinary::game::layer::AllBinaryGameLayerManager ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvas ();
# lazy: use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::system::security::licensing::ClientInformationFactory ();
# lazy: use org::allbinary::thread::PrimaryThreadPool ();
use org::allbinary::game::displayable::canvas::NullGameCanvasRunnable ();
# lazy: use org::allbinary::util::ABHashtable ();
use org::allbinary::game::midlet::GameMidlet ();
# lazy: use org::allbinary::game::midlet::DemoRunnable ();
# lazy: use org::allbinary::game::midlet::CreateGameRunnable ();

1;

