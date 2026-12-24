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

package org::allbinary::canvas::RunnableCanvas;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Time::HiRes ();
use parent -norequire,'org::allbinary::graphics::displayable::MyCanvas','org::allbinary::thread::RunnableInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{nullUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance();
    $self->{stdUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance();
    $self->{systemWrapper} = ($java::lang::Object::jloaded{'org::allbinary::logic::ABSystemWrapper'} // java::lang::Object::jload('org::allbinary::logic::ABSystemWrapper'))->getInstance();
    $self->{tsUtil} = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance();
    $self->{thread} = ($org::allbinary::thread::NullThread::NULL_THREAD // java::lang::Object::jstatic('org::allbinary::thread::NullThread', 'NULL_THREAD'));
    $self->{currentThread} = ($org::allbinary::thread::NullThread::NULL_THREAD // java::lang::Object::jstatic('org::allbinary::thread::NullThread', 'NULL_THREAD'));
    $self->{running} = 0 unless exists $self->{running};
    $self->{loopTimeHelper} = ($java::lang::Object::jloaded{'org::allbinary::time::TimeDelayHelper'} // java::lang::Object::jload('org::allbinary::time::TimeDelayHelper'))->new(($java::lang::Object::jloaded{'org::allbinary::game::displayable::canvas::NullWaitGameRunnable'} // java::lang::Object::jload('org::allbinary::game::displayable::canvas::NullWaitGameRunnable'))->getInstance()->{WAIT});
    $self->{runnableCanvasRefreshHelper} = ($java::lang::Object::jloaded{'org::allbinary::canvas::Processor'} // java::lang::Object::jload('org::allbinary::canvas::Processor'))->getInstance();
    $self->{commonLabels} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance();
    $self->{threadObjectUtil} = ($java::lang::Object::jloaded{'org::allbinary::thread::ThreadObjectUtil'} // java::lang::Object::jload('org::allbinary::thread::ThreadObjectUtil'))->getInstance();
    $self->{SET_RUNNING} = "setRunning";
    $self->{IS_RUNNING} = "isRunning";
    $self->{THREAD} = "Thread: ";
    $self->{NOT_EQUAL} = " != ";
    $self->{PAUSE_SLEEP} = "pause sleep";
    $self->{START_PAUSE} = "start pause - game thread sleep at: ";
    $self->{END_PAUSE} = "end pause - game thread sleep at: ";
    $self->{PROCESS_LOOP_SLEEP} = "processLoopSleep";
    $self->{pauseWait} = 0;
    $self->{notified} = 0;
}


sub new {
    my ($class, $commandListener, $childNameList, $hasParam) = @_;
    @{$java::lang::Object::jpre{$class}}{'running', 'pauseWait', 'notified'} = (0, 0, 0); my $self = $class->SUPER::new(($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{UNKNOWN}, $childNameList);
    _init_fields($self);
        # super(...) made $self above
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("RunnableCanvas delay: ")->appendint($self->{loopTimeHelper}->{delay})), $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->{runnableCanvasRefreshHelper} = ($java::lang::Object::jloaded{'org::allbinary::canvas::RunnableCanvasRefreshHelper'} // java::lang::Object::jload('org::allbinary::canvas::RunnableCanvasRefreshHelper'))->new($self);
        if (defined($commandListener)) {
            $self->initCommands($commandListener);
        } elsif ($hasParam) {
            $self->{logUtil}->putF("commandListener was null", $self, "initCommands");
        }
    return $self;
}


sub initCommands {
    my ($self, $cmdListener) = @_;
    return $self->SUPER::initCommands(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::initCommands');
        $self->{logUtil}->putF($self->{commonStrings}->{NOT_IMPLEMENTED}, $self, "initCommands");
}


sub isMainCanvas {
    my ($self) = @_;
    return $self->SUPER::isMainCanvas(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isMainCanvas');
        if (defined($self->getCustomCommandListener())) {
            return 1;
        } else {
            return 0;
        }
}


sub setThread {
    my ($self, $thread) = @_;
    return $self->SUPER::setThread(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setThread');
        $self->{thread} = $thread;
}


sub setRunning {
    my ($self, $running) = @_;
    return $self->SUPER::setRunning(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setRunning');
        $self->{running} = $running;
        if (!($self->{running})) {
            $self->{thread} = ($org::allbinary::thread::NullThread::NULL_THREAD // java::lang::Object::jstatic('org::allbinary::thread::NullThread', 'NULL_THREAD'));
            {; # synchronized ($self)
                $self->{threadObjectUtil}->notifyObject($self);
            }
        }
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{IS_RUNNING})->appendboolean($self->{running})), $self, $self->{SET_RUNNING});
}


sub isRunning {
    my ($self) = @_;
    return $self->SUPER::isRunning(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isRunning');
        if (java::lang::Object::jsame($self->{thread}, $self->{currentThread})
            ) {
            return $self->{running};
        } else {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append($self->{THREAD});
            if (defined($self->{thread})) {
                $stringBuffer->append(java::lang::Object::jstring($self->{thread}));
            }
            $stringBuffer->append($self->{NOT_EQUAL});
            if (defined($self->{currentThread})) {
                $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($self->{currentThread}));
            }
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{IS_RUNNING});
            return 0;
        }
}


sub getLoopTimeHelperP {
    my ($self) = @_;
    return $self->SUPER::getLoopTimeHelperP(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getLoopTimeHelperP');
        return $self->{loopTimeHelper};
}


sub setWait {
    my ($self, $wait) = @_;
    return $self->SUPER::setWait(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setWait');
        $self->{loopTimeHelper}->{delay} = $wait;
        $self->{pauseWait} = do { use integer; $wait * 3 };
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("setWait - delay: ")->appendint($self->{loopTimeHelper}->{delay})), $self, $self->{commonStrings}->{CONSTRUCTOR});
}


sub getWait {
    my ($self) = @_;
    return $self->SUPER::getWait(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getWait');
        return $self->{loopTimeHelper}->{delay};
}


sub setCurrentThread {
    my ($self) = @_;
    return $self->SUPER::setCurrentThread(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setCurrentThread');
        $self->{currentThread} = 'java::lang::Thread'->currentThread();
}


sub setCurrentThreadFake {
    my ($self) = @_;
    return $self->SUPER::setCurrentThreadFake(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setCurrentThreadFake');
        $self->{currentThread} = $self->{thread};
}


sub showNotify {
    my ($self) = @_;
    return $self->SUPER::showNotify(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::showNotify');
        try {
            $self->stopWaiting();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "showNotify", $e);
            } else { die $jexception; }}
}


# throws Exception
sub stopWaiting {
    my ($self) = @_;
    return $self->SUPER::stopWaiting(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::stopWaiting');
        $self->{notified} = 1;
        {; # synchronized ($self)
            $self->{threadObjectUtil}->notifyObject($self);
        }
        $self->repaint();
}


# throws Exception
sub waitOnNotify {
    my ($self, $wait) = @_;
    return $self->SUPER::waitOnNotify(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::waitOnNotify');
        if (!($self->{notified})) {
            if ($wait > 0) {
                $self->{threadObjectUtil}->waitObjectFor($self, $wait);
            } else {
                $self->{threadObjectUtil}->waitObject($self);
            }
        }
}


# throws Exception
sub processSleep {
    my ($self) = @_;
    return $self->SUPER::processSleep(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processSleep');
        'java::lang::Thread'->sleep($self->{pauseWait});
}


sub isPausable {
    my ($self) = @_;
    return $self->SUPER::isPausable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isPausable');
        return 0;
}


# throws Exception
sub processGameSleep {
    my ($self, $sleep) = @_;
    return $self->SUPER::processGameSleep(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::processGameSleep');
        'java::lang::Thread'->sleep($sleep);
}


# throws Exception
sub processLoopSleep {
    my ($self) = @_;
    return $self->SUPER::processLoopSleep(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processLoopSleep');
        $self->{runnableCanvasRefreshHelper}->process();
        if ($self->isPaused()) {
            my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            if ($self->isRunning() && !($self->isSingleThread())) {
                $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                my $currentTimeMillis = $self->{systemWrapper}->currentTimeMillis();
                $self->{logUtil}->putF(java::lang::Object::jstring($stringMaker->append($self->{START_PAUSE})->appendlong($currentTimeMillis)->append($self->{PAUSE_SLEEP})->appendlong($self->{pauseWait})), $self, $self->{PROCESS_LOOP_SLEEP});
                while ($self->isPaused() && $self->isRunning() && !($self->isSingleThread())) {
                    $self->processSleep();
                    if (!($self->isPausable())) {
                        $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                        $self->{logUtil}->putF(java::lang::Object::jstring($stringMaker->append($self->{END_PAUSE})->appendlong($currentTimeMillis)), $self, $self->{PROCESS_LOOP_SLEEP});
                        return;
                    }
                }
            }
        }
        my $elapsedTime = $self->{loopTimeHelper}->getElapsedTNT();
        my $wait = $self->{loopTimeHelper}->{delay};
        if ($elapsedTime > $wait) {
            $elapsedTime = $wait;
        } else {
            $self->processGameSleep(do { use integer; $wait - $elapsedTime });
        }
}


sub isSingleThread {
    my ($self) = @_;
    return $self->SUPER::isSingleThread(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isSingleThread');
        return 0;
}


sub run {
    my ($self) = @_;
    return $self->SUPER::run(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::run');
        $self->setCurrentThread();
}


# throws Exception
sub end2 {
    my ($self) = @_;
    return $self->SUPER::end2(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::end2');
}


sub getType {
    my ($self) = @_;
    return $self->SUPER::getType(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getType');
        return -1;
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::CommandListener ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::game::displayable::canvas::NullWaitGameRunnable ();
use org::allbinary::graphics::displayable::MyCanvas ();
# lazy: use org::allbinary::logic::ABSystemWrapper ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::thread::NullThread ();
use org::allbinary::thread::RunnableInterface ();
# lazy: use org::allbinary::thread::ThreadObjectUtil ();
# lazy: use org::allbinary::time::TimeDelayHelper ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::canvas::Processor ();
# lazy: use org::allbinary::canvas::RunnableCanvasRefreshHelper ();
use java::lang::Thread ();

1;

