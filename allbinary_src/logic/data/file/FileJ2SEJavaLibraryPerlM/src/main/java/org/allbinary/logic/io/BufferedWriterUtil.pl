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

package org::allbinary::logic::io::BufferedWriterUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::io::BufferedWriterUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{commonStrings} = 'org::allbinary::string::CommonStrings'->getInstance();
    $self->{commonLabels} = 'org::allbinary::string::CommonLabels'->getInstance();
    $self->{REMOVING_OLD} = "Remove old for overwriting: ";
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::io::BufferedWriterUtil::instance;
}


# throws Exception
sub overwrite_j2_1 {
    my ($self, $path, $data) = @_;
        my $abFile = 'org::allbinary::logic::io::file::AbFile'->createAbFile($path);
        if ($abFile->exists()) {
            $self->{logUtil}->putF($self->{REMOVING_OLD} . $path, $self, $self->{commonStrings}->{CREATE});
            $abFile->delete();
        } else {
            my $name = 'org::allbinary::logic::io::path::AbPathData'->getInstance()->removeNameFromPath($path);
            my $abFileDirectory = 'org::allbinary::logic::io::file::AbFile'->createAbFile($name);
            if ($abFileDirectory->exists()) {
            } else {
                my $stringBuilder = 'org::allbinary::logic::string::StringMaker'->new();
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuilder->append($self->{commonStrings}->{CREATE})->append($self->{commonLabels}->{COLON_SEP})->append($name)), $self, $self->{commonStrings}->{CREATE});
                my $result = $abFileDirectory->mkdirs();
                $stringBuilder->delete(0, java::lang::Object::jstring_call($stringBuilder, 'length'));
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuilder->append($self->{commonLabels}->{RESULT_})->appendboolean($result)), $self, $self->{commonStrings}->{CREATE});
            }
        }
        $self->write($abFile, $data);
}


# throws Exception
sub overwrite_j2_2 {
    my ($self, $abFile, $data) = @_;
        if ($abFile->exists()) {
            $self->{logUtil}->putF($self->{REMOVING_OLD} . $abFile->getPath(), $self, $self->{commonStrings}->{CREATE});
            $abFile->delete();
        } else {
            my $name = 'org::allbinary::logic::io::path::AbPathData'->getInstance()->removeNameFromPath($abFile->getAbsolutePath());
            my $abFileDirectory = 'org::allbinary::logic::io::file::AbFile'->createAbFile($name);
            if ($abFileDirectory->exists()) {
            } else {
                my $stringBuilder = 'org::allbinary::logic::string::StringMaker'->new();
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuilder->append($self->{commonStrings}->{CREATE})->append($self->{commonLabels}->{COLON_SEP})->append($name)), $self, $self->{commonStrings}->{CREATE});
                my $result = $abFileDirectory->mkdirs();
                $stringBuilder->delete(0, java::lang::Object::jstring_call($stringBuilder, 'length'));
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuilder->append($self->{commonLabels}->{RESULT_})->appendboolean($result)), $self, $self->{commonStrings}->{CREATE});
            }
        }
        $self->write($abFile, $data);
}

sub overwrite {
    my ($invocant, @arguments) = @_;
    return overwrite_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method overwrite takes " . scalar(@arguments) . " arguments";
}

sub overwrite_j2 {
    my ($invocant, @arguments) = @_;
    return overwrite_j2_1($invocant, @arguments) if 1 && !ref($arguments[0]) && !ref($arguments[1]);
    return overwrite_j2_2($invocant, @arguments);
}


# throws Exception
sub write {
    my ($self, $abFile, $data) = @_;
        my $fileOut = 'java::io::BufferedWriter'->new('java::io::FileWriter'->new('org::allbinary::logic::io::file::AbFileNativeUtil'->get($abFile)));
        $fileOut->write($data, 0, length($data));
        $fileOut->newLine();
        $fileOut->flush();
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::io::BufferedWriter ();
use java::io::FileWriter ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::io::file::AbFile ();
use org::allbinary::logic::io::file::AbFileNativeUtil ();
use org::allbinary::logic::io::path::AbPathData ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::string::CommonLabels ();
use org::allbinary::string::CommonStrings ();

1;

