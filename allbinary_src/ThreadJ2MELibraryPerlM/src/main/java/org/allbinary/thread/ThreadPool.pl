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

package org::allbinary::thread::ThreadPool;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $ROOT_NAME = "-PooledThread-";
tie our $NORMAL_PRIORITY, 'java::lang::LazyStatic', sub { ($java::lang::Thread::NORM_PRIORITY // java::lang::Object::jstatic('java::lang::Thread', 'NORM_PRIORITY')) };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{NULL_RUNNABLE} = ($java::lang::Object::jloaded{'org::allbinary::thread::NullRunnable'} // java::lang::Object::jload('org::allbinary::thread::NullRunnable'))->getInstance();
    $self->{threadPoolStrings} = ($java::lang::Object::jloaded{'org::allbinary::thread::ThreadPoolStrings'} // java::lang::Object::jload('org::allbinary::thread::ThreadPoolStrings'))->getInstance();
    $self->{threadObjectUtil} = ($java::lang::Object::jloaded{'org::allbinary::thread::ThreadObjectUtil'} // java::lang::Object::jload('org::allbinary::thread::ThreadObjectUtil'))->getInstance();
    $self->{poolName} = undef unless exists $self->{poolName};
    $self->{priority} = 0 unless exists $self->{priority};
    $self->{isAlive} = 0;
    $self->{taskQueue} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance()->getImmutableInstance();
    $self->{threadID} = 0 unless exists $self->{threadID};
    $self->{numThreads} = 0 unless exists $self->{numThreads};
    $self->{runningTask} = 0 unless exists $self->{runningTask};
}


sub new {
    my ($class, $poolName, $numThreads, $priority) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{poolName} = $poolName;
        $self->{priority} = $priority;
        $self->{numThreads} = $numThreads;
    return $self;
}


sub init {
    my ($self) = @_;
        if (!($self->{isAlive})) {
            $self->{isAlive} = 1;
            $self->{taskQueue} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            my $pooledThread = undef;
            for (my $i = 0; $i < $self->{numThreads}; $i++) {
                $pooledThread = ($java::lang::Object::jloaded{'org::allbinary::thread::PooledThread'} // java::lang::Object::jload('org::allbinary::thread::PooledThread'))->new($self);
                $pooledThread->setPriority($self->{priority});
                $pooledThread->start();
            }
        }
}


# throws Exception
sub runAPriorityTask {
    my ($self) = @_;
        die java::lang::Throwable::jnew('java::lang::RuntimeException');
}


sub runTaskWithPriority {
    my ($self, $task) = @_;
        {; # synchronized ($self)
            if (!($self->{isAlive})) {
                $self->init();
            }
            if (defined($task)) {
                my $size = $self->{taskQueue}->size();
                my $runnable = undef;
                my $lowerPriorityRunnable = $self->{threadObjectUtil}->{NULL_PRIORITY_RUNNABLE};
                for (my $index = 0; $index < $size; $index++) {
                    $runnable = $self->{taskQueue}->get($index);
                    if ($runnable->getPriority() > $task->getPriority()) {
                        $lowerPriorityRunnable = $runnable;
                        last;
                    }
                }
                if (java::lang::Object::jsame($lowerPriorityRunnable, $self->{threadObjectUtil}->{NULL_PRIORITY_RUNNABLE})
            ) {
                    $self->{taskQueue}->add($task);
                } else {
                    my $index = $self->{taskQueue}->indexOf($lowerPriorityRunnable);
                    $self->{taskQueue}->addAt($index, $task);
                }
                java::lang::Object::notify($self);
            }
        }
}


sub runTask {
    my ($self, $task) = @_;
        {; # synchronized ($self)
            if (!($self->{isAlive})) {
                $self->init();
            }
            if (defined($task)) {
                $self->{taskQueue}->add($task);
                java::lang::Object::notify($self);
            }
        }
}


# throws InterruptedException
sub getTask {
    my ($self) = @_;
        {; # synchronized ($self)
            while ($self->{taskQueue}->size() == 0) {
                if (!($self->{isAlive})) {
                    return $self->{NULL_RUNNABLE};
                }
                java::lang::Object::wait($self);
            }
            my $runnable = $self->{taskQueue}->removeAt(0);
            return $runnable;
        }
}


sub clear {
    my ($self) = @_;
        {; # synchronized ($self)
            if ($self->{isAlive}) {
                $self->{taskQueue}->clear();
            }
        }
}


sub close {
    my ($self) = @_;
        {; # synchronized ($self)
            if ($self->{isAlive}) {
                $self->{isAlive} = 0;
                $self->{taskQueue}->clear();
            }
        }
}


sub join {
    my ($self) = @_;
        {; # synchronized ($self)
            $self->{isAlive} = 0;
            $self->{taskQueue}->clear();
            java::lang::Object::notifyAll($self);
        }
}


sub isBusy {
    my ($self) = @_;
        if (!($self->{isAlive})) {
            return 0;
        }
        if ($self->{taskQueue}->size() > 0) {
            return 1;
        }
        if ($self->{runningTask}) {
            return 1;
        }
        return 0;
}


sub threadStarted {
    my ($self) = @_;
}


sub threadStopped {
    my ($self) = @_;
        if ($self->{numThreads} == 1) {
            $self->{isAlive} = 0;
            $self->{taskQueue}->clear();
        }
}


sub startTask {
    my ($self, $task) = @_;
}


sub completedTask {
    my ($self, $task) = @_;
}


sub createName {
    my ($self) = @_;
        return java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{poolName})->append($org::allbinary::thread::ThreadPool::ROOT_NAME)->appendint(($self->{threadID}++ + 0 * ($self->{threadID} > 2147483647 && ($self->{threadID} = -2147483648)))));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::util::BasicArrayListUtil ();
use java::lang::Thread ();
# lazy: use org::allbinary::thread::NullRunnable ();
# lazy: use org::allbinary::thread::ThreadPoolStrings ();
# lazy: use org::allbinary::thread::ThreadObjectUtil ();
# lazy: use org::allbinary::thread::PooledThread ();

1;

