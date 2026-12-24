# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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

#J2SEForJ2ME
package org::allbinary::logic::io::file::AbFileSystem;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::io::file::AbFileSystem'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::io::file::AbFileSystem::instance;
}


sub isDirectoryOrFile {
    my ($self, $path) = @_;
        my $file = 'java::io::File'->new($path);
        return $file->isDirectory() || $file->isFile();
}


sub isDirectory {
    my ($self, $path) = @_;
        return 'java::io::File'->new($path)->isDirectory();
}


sub getFilesAsStringArrayForPath {
    my ($self, $currentDirPath) = @_;
        my $file = 'java::io::File'->new($currentDirPath);
        if ($file->exists()) {
            return $file->list();
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->getArrayInstance();
        }
}


sub readAsString_j1 {
    my ($self, $fileName) = @_;
        my $bytes = [(0) x (1000000)];
        return $self->readAsString($fileName, $bytes);
}


sub readAsString_j2 {
    my ($self, $fileName, $bytes) = @_;
        my $closeable = ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT};
        try {
            my $idFile = 'java::io::FileInputStream'->new($fileName);
            $closeable = $idFile;
            my $size = $idFile->read($bytes);
            if ($size > 0) {
                return pack("C*", @{$bytes}[0 .. 0 + ($size) - 1]);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "readAsString", $e);
            } else { die $jexception; }} finally {
            $self->close($closeable);
        }
        return ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}

sub readAsString {
    my ($invocant, @arguments) = @_;
    return readAsString_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return readAsString_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method readAsString takes " . scalar(@arguments) . " arguments";
}


sub close {
    my ($self, $closeable) = @_;
        try {
            if (defined($closeable)) {
                my $inputStream = ($closeable);
                $inputStream->close();
            }
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{CLOSE}, $e);
            return 0;
            } else { die $jexception; }}
}


# throws Exception
sub main {
    my ($class, $args) = @_;
        my $isDirectory = 'org::allbinary::logic::io::file::AbFileSystem'->getInstance()->isDirectory("c:");
        print("isDirectory: " . ($isDirectory ? "true" : "false"), "\n");
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::File ();
use java::io::FileInputStream ();
use java::io::InputStream ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
use java::lang::System ();

1;

