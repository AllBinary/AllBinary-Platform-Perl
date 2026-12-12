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

#This is mainly for network communications.
package org::allbinary::thread::SecondaryThreadPool;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Time::HiRes ();
use parent -norequire,'org::allbinary::thread::ThreadPool';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::thread::SecondaryThreadPool'->new("Secondary", 1, ($org::allbinary::thread::ThreadPool::NORMAL_PRIORITY // java::lang::Object::jstatic('org::allbinary::thread::ThreadPool', 'NORMAL_PRIORITY'))) };


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::thread::SecondaryThreadPool::instance;
}


sub new {
    my ($class, $poolName, $numThreads, $priority) = @_;
    my $self = $class->SUPER::new($poolName, $numThreads, $priority);
        # super(...) made $self above
    return $self;
}


sub runTask {
    my ($self, $task) = @_;
    return $self->SUPER::runTask(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::runTask');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($task))->appendlong(int(int(Time::HiRes::time() * 1000)))), $self, $self->{threadPoolStrings}->{ADD_TASK});
        $self->SUPER::runTask($task);
}


sub startTask {
    my ($self, $task) = @_;
    return $self->SUPER::startTask(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::startTask');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{threadPoolStrings}->{START_TASK})->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($task))->appendlong(int(int(Time::HiRes::time() * 1000)))), $self, $self->{commonStrings}->{RUN});
}


sub completedTask {
    my ($self, $task) = @_;
    return $self->SUPER::completedTask(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::completedTask');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{threadPoolStrings}->{COMPLETE_TASK})->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($task))->appendlong(int(int(Time::HiRes::time() * 1000)))), $self, $self->{commonStrings}->{RUN});
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::thread::ThreadPool ();
use java::lang::System ();

1;

