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

package org::allbinary::logic::communication::java::vm::stats::JvmStatistics;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{runtime} = undef unless exists $self->{runtime};
}


sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{runtime} = 'java::lang::Runtime'->getRuntime();
    return $self;
}


sub getFreeMemoryBytes {
    my ($self) = @_;
        return $self->{runtime}->freeMemory();
}


sub getFreeMemoryKilobytes {
    my ($self) = @_;
        return do { use integer; $self->getFreeMemoryBytes() / 1024 };
}


sub getFreeMemoryMegabytes {
    my ($self) = @_;
        return do { use integer; $self->getFreeMemoryKilobytes() / 1024 };
}


sub getMaxMemoryBytes {
    my ($self) = @_;
        return $self->{runtime}->maxMemory();
}


sub getMaxMemoryKilobytes {
    my ($self) = @_;
        return do { use integer; $self->getMaxMemoryBytes() / 1024 };
}


sub getMaxMemoryMegabytes {
    my ($self) = @_;
        return do { use integer; $self->getMaxMemoryKilobytes() / 1024 };
}


sub getTotalMemoryBytes {
    my ($self) = @_;
        return $self->{runtime}->totalMemory();
}


sub getTotalMemoryKilobytes {
    my ($self) = @_;
        return do { use integer; $self->getTotalMemoryBytes() / 1024 };
}


sub getTotalMemoryMegabytes {
    my ($self) = @_;
        return do { use integer; $self->getTotalMemoryKilobytes() / 1024 };
}


sub getFreeMemoryBytesLong {
    my ($self) = @_;
        return $self->getFreeMemoryBytes();
}


sub getFreeMemoryKilobytesLong {
    my ($self) = @_;
        return $self->getFreeMemoryKilobytes();
}


sub getFreeMemoryMegabytesLong {
    my ($self) = @_;
        return $self->getFreeMemoryMegabytes();
}


sub getMaxMemoryBytesLong {
    my ($self) = @_;
        return $self->getMaxMemoryBytes();
}


sub getMaxMemoryKilobytesLong {
    my ($self) = @_;
        return $self->getMaxMemoryKilobytes();
}


sub getMaxMemoryMegabytesLong {
    my ($self) = @_;
        return $self->getMaxMemoryMegabytes();
}


sub getTotalMemoryBytesLong {
    my ($self) = @_;
        return $self->getTotalMemoryBytes();
}


sub getTotalMemoryKilobytesLong {
    my ($self) = @_;
        return $self->getTotalMemoryKilobytes();
}


sub getTotalMemoryMegabytesLong {
    my ($self) = @_;
        return $self->getTotalMemoryMegabytes();
}


sub getFreeMemoryBytesString {
    my ($self) = @_;
        return java::lang::Object::jstring($self->getFreeMemoryBytesLong());
}


sub getFreeMemoryKilobytesString {
    my ($self) = @_;
        return java::lang::Object::jstring($self->getFreeMemoryKilobytesLong());
}


sub getFreeMemoryMegabytesString {
    my ($self) = @_;
        return java::lang::Object::jstring($self->getFreeMemoryMegabytesLong());
}


sub getMaxMemoryBytesString {
    my ($self) = @_;
        return java::lang::Object::jstring($self->getMaxMemoryBytesLong());
}


sub getMaxMemoryKilobytesString {
    my ($self) = @_;
        return java::lang::Object::jstring($self->getMaxMemoryKilobytesLong());
}


sub getMaxMemoryMegabytesString {
    my ($self) = @_;
        return java::lang::Object::jstring($self->getMaxMemoryMegabytesLong());
}


sub getTotalMemoryBytesString {
    my ($self) = @_;
        return java::lang::Object::jstring($self->getTotalMemoryBytesLong());
}


sub getTotalMemoryKilobytesString {
    my ($self) = @_;
        return java::lang::Object::jstring($self->getTotalMemoryKilobytesLong());
}


sub getTotalMemoryMegabytesString {
    my ($self) = @_;
        return java::lang::Object::jstring($self->getTotalMemoryMegabytesLong());
}


sub getNumberOfThreads {
    my ($self) = @_;
        return 'java::lang::Thread'->activeCount();
}


sub getNumberOfThreadsLong {
    my ($self) = @_;
        return $self->getNumberOfThreads();
}


sub getNumberOfThreadsString {
    my ($self) = @_;
        return java::lang::Object::jstring($self->getNumberOfThreadsLong());
}


sub collectGarbage {
    my ($self) = @_;
        $self->{runtime}->gc();
}

use java::lang::Object ();
use java::lang::Runtime ();
use java::lang::Thread ();

1;

