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

package org::allbinary::game::midlet::DemoRunnable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{commonStrings} = 'org::allbinary::string::CommonStrings'->getInstance();
    $self->{demoGameMidlet} = undef unless exists $self->{demoGameMidlet};
    $self->{startDemoGameMidletEvent} = undef unless exists $self->{startDemoGameMidletEvent};
}


sub new {
    my ($class, $demoGameMidlet) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{demoGameMidlet} = $demoGameMidlet;
        $self->{startDemoGameMidletEvent} = 'org::allbinary::game::midlet::DemoGameMidletEvent'->new($self->{demoGameMidlet}, 'org::allbinary::game::midlet::DemoGameMidletStateFactory'->getInstance()->{START_DEMO});
    return $self;
}


sub run {
    my ($self) = @_;
        try {
            $self->{logUtil}->putF(java::lang::Object::jstring('org::allbinary::logic::string::StringMaker'->new()->append('org::allbinary::string::CommonLabels'->getInstance()->{START_LABEL})->append("GameCanvasRunnableInterface")), $self, $self->{commonStrings}->{RUN});
            $self->{demoGameMidlet}->commandAction('org::allbinary::graphics::displayable::command::MyCommandsFactory'->getInstance()->{SET_DISPLAYABLE}, 'org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory'->getInstance());
            $self->{demoGameMidlet}->setGameCanvasRunnableInterface($self->{demoGameMidlet}->createDemoGameCanvasRunnableInterface());
            $self->{demoGameMidlet}->demoSetup();
            'org::allbinary::game::midlet::DemoGameMidletEventHandler'->getInstance()->fireEvent($self->{startDemoGameMidletEvent});
            $self->{demoGameMidlet}->startGameCanvasRunnableInterface();
            $self->{demoGameMidlet}->postDemoSetup();
            $self->{logUtil}->putF($self->{commonStrings}->{END_RUNNABLE}, $self, $self->{commonStrings}->{RUN});
        } catch ($e) {
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{RUN}, $e);
        }
}

use java::lang::Object ();
use org::allbinary::graphics::canvas::transition::progress::ProgressCanvasFactory ();
use org::allbinary::graphics::displayable::command::MyCommandsFactory ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::string::CommonLabels ();
use org::allbinary::string::CommonStrings ();
use org::allbinary::game::midlet::DemoGameMidletEvent ();
use org::allbinary::game::midlet::DemoGameMidletStateFactory ();
use org::allbinary::game::midlet::DemoGameMidletEventHandler ();

1;

