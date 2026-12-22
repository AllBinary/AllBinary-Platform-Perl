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
package org::allbinary::thread::ImageThreadPool;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::thread::ThreadPool';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::thread::ImageThreadPool'->new("ImageLoader", 1, ($org::allbinary::thread::ThreadPool::NORMAL_PRIORITY // java::lang::Object::jstatic('org::allbinary::thread::ThreadPool', 'NORMAL_PRIORITY'))) };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::thread::ImageThreadPool::instance;
}


sub new {
    my ($class, $poolName, $numThreads, $priority) = @_;
    my $self = $class->SUPER::new($poolName, $numThreads, $priority);
    _init_fields($self);
        # super(...) made $self above
    return $self;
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
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::thread::ThreadPool ();

1;

