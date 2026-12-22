# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

package org::allbinary::thread::PooledThread;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Thread';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{threadObjectUtil} = ($java::lang::Object::jloaded{'org::allbinary::thread::ThreadObjectUtil'} // java::lang::Object::jload('org::allbinary::thread::ThreadObjectUtil'))->getInstance();
    $self->{threadPool} = undef unless exists $self->{threadPool};
    $self->{INTERRUPT_EXCEPTION} = "Exit InterruptedException";
}


sub new {
    my ($class, $threadPool) = @_;
    my $self = $class->SUPER::new($threadPool->createName());
    _init_fields($self);
        # super(...) made $self above
        $self->{logUtil}->putF($self->{commonStrings}->{CONSTRUCTOR}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->{threadPool} = $threadPool;
    return $self;
}


sub run {
    my ($self) = @_;
    return $self->SUPER::run(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::run');
        $self->{threadPool}->threadStarted();
        while (1) {
            my $task2 = $self->{threadObjectUtil}->{NULL_PRIORITY_RUNNABLE};
            try {
                $task2 = $self->{threadPool}->getTask();
                $self->{threadPool}->{runningTask} = 1;
                $self->{threadPool}->startTask($task2);
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::InterruptedException')) { my $ex = $jexception;
                my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
                $logUtil->putF($self->{INTERRUPT_EXCEPTION}, $self, $self->{commonStrings}->{RUN});
                last;
                } else { die $jexception; }
        }
            if (java::lang::Object::jsame($task2, $self->{threadObjectUtil}->{NULL_PRIORITY_RUNNABLE})
            ) {
                last;
            }
            try {
                $task2->run();
                $self->{threadPool}->completedTask($task2);
                $self->{threadPool}->{runningTask} = 0;
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                my $logUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
                $logUtil->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{commonStrings}->{EXCEPTION_LABEL})->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($task2))), $self, $self->{commonStrings}->{RUN}, $e);
                } else { die $jexception; }
        }
        }
        $self->{threadPool}->threadStopped();
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
use java::lang::Thread ();
# lazy: use org::allbinary::thread::ThreadObjectUtil ();

1;

