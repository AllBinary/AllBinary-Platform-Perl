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
package org::allbinary::thread::PathFindingThreadPool;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::thread::ThreadPool';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::thread::PathFindingThreadPool'->new("PathFinding", 1, 1) };


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::thread::PathFindingThreadPool::instance;
}


sub new {
    my ($class, $poolName, $numThreads, $priority) = @_;
    my $self = $class->SUPER::new($poolName, $numThreads, ($org::allbinary::thread::ThreadPool::NORMAL_PRIORITY // java::lang::Object::jstatic('org::allbinary::thread::ThreadPool', 'NORMAL_PRIORITY')));
        # super(...) made $self above
    return $self;
}


sub runTaskWithPriority {
    my ($self, $task) = @_;
    return $self->SUPER::runTaskWithPriority(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::runTaskWithPriority');
        $self->SUPER::runTaskWithPriority($task);
}


sub runTask {
    my ($self, $task) = @_;
    return $self->SUPER::runTask(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::runTask');
        $self->SUPER::runTask($task);
}


sub startTask {
    my ($self, $task) = @_;
    return $self->SUPER::startTask(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::startTask');
}


sub completedTask {
    my ($self, $task) = @_;
    return $self->SUPER::completedTask(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::completedTask');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use org::allbinary::thread::ThreadPool ();

1;

