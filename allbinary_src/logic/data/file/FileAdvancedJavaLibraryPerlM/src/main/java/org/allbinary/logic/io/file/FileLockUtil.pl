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

package org::allbinary::logic::io::file::FileLockUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::io::file::FileLockUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::io::file::FileLockUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub getAll {
    my ($self, $vector, $isReturnOnFailure) = @_;
        my $fileLockVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $size = $vector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $file = $vector->get($index);
            my $fileLock = $self->getLock_jsig_AbFile($file);
            if (defined($fileLock)) {
                $self->{logUtil}->putF("File Lock Obtained: " . ($file->getAbsolutePath() // 'null'), $self, "getAll");
                $fileLockVector->add($fileLock);
            } elsif ($isReturnOnFailure) {
                $self->{logUtil}->putF("Total Locks Obtained: " . $fileLockVector->size(), $self, "getAll");
                return $fileLockVector;
            }
        }
        $self->{logUtil}->putF("Total Locks Obtained: " . $fileLockVector->size(), $self, "getAll");
        return $fileLockVector;
}


# throws Exception
sub getAllPossible {
    my ($self, $vector) = @_;
        return $self->getAll($vector, 0);
}


# throws Exception
sub getAllOrNone {
    my ($self, $vector) = @_;
        my $fileLockVector = $self->getAll($vector, 1);
        if ($vector->size() != $fileLockVector->size()) {
            return ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        } else {
            return $fileLockVector;
        }
}


# throws Exception
sub getLock_j1_1 {
    my ($self, $file) = @_;
        try {
            return $self->getLock_jsig_AbFileOutputStream(($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileOutputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileOutputStream'))->createFromAbFileAppend($file, 1));
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put("Exception returns null", $self, "getLock", $e);
            return undef;
            } else { die $jexception; }} finally {
        }
}
BEGIN { *getLock_jsig_AbFile = \&getLock_j1_1; }


# throws Exception
sub getLock_j1_2 {
    my ($self, $fileOutputStream) = @_;
        try {
            my $fileLock = $self->getLock_jsig_FileChannel($fileOutputStream->getChannel());
            return $fileLock;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put("Exception returns null", $self, "getLock", $e);
            return undef;
            } else { die $jexception; }} finally {
            $self->{logUtil}->putF("Finally - Closing FileOutputStream", $self, "getLock");
            ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->close($fileOutputStream);
        }
}
BEGIN { *getLock_jsig_AbFileOutputStream = \&getLock_j1_2; }


# throws Exception
sub getLock_j1_3 {
    my ($self, $fileChannel) = @_;
        try {
            my $fileLock = $fileChannel->tryLock();
            return $fileLock;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put("Exception returns null", $self, "getLock", $e);
            return undef;
            } else { die $jexception; }} finally {
            $self->{logUtil}->putF("Finally - Closing FileChannel", $self, "getLock");
            $fileChannel->close();
        }
}
BEGIN { *getLock_jsig_FileChannel = \&getLock_j1_3; }

sub getLock {
    my ($invocant, @arguments) = @_;
    return getLock_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method getLock takes " . scalar(@arguments) . " arguments";
}

sub getLock_j1 {
    my ($invocant, @arguments) = @_;
    return getLock_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::io::file::AbFile'));
    return getLock_j1_2($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::io::AbFileOutputStream'));
    return getLock_j1_3($invocant, @arguments);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::nio::channels::FileChannel ();
# use java::nio::channels::FileLock ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::AbFileOutputStream ();
# lazy: use org::allbinary::logic::io::StreamUtil ();

1;

