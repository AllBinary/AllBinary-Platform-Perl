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

package org::allbinary::logic::io::file::zip::ZipFileUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::io::file::zip::ZipFileUtil'->new() };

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
        return $org::allbinary::logic::io::file::zip::ZipFileUtil::instance;
}


sub create {
    my ($self, $outFilename, $fileBasicArrayList) = @_;
        try {
            my $zipFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($outFilename);
            if ($zipFile->exists()) {
                $zipFile->delete();
            }
            $zipFile->createNewFile();
            my $outputStream = 'java::util::zip::ZipOutputStream'->new(($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileOutputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileOutputStream'))->createFromAbFile($zipFile));
            my $streamUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance();
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            my $byteArray = [(0) x (16384)];
            my $fileInputStream = undef;
            my $size = $fileBasicArrayList->size();
            my $current = 0;
            for (my $i = 0; $i < $size; $i++) {
                my $file = $fileBasicArrayList->get($i);
                if ($file->isDirectory()) {
                } elsif ($file->isFile()) {
                    $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                    $stringBuffer->appendint($current);
                    $stringBuffer->append(" Creating Zip File Entry: ");
                    $stringBuffer->append($file->getPath());
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "create()");
                    try {
                        $fileInputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileInputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileInputStream'))->createFromAbFile($file);
                        $outputStream->putNextEntry('java::util::zip::ZipEntry'->new($file->getPath()));
                        $streamUtil->get($fileInputStream, $outputStream, $byteArray);
                        $outputStream->closeEntry();
                        $streamUtil->close($fileInputStream);
                    } catch ($jexception) {
                        $jexception = java::lang::Throwable::jwrap($jexception);
                        if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                        $self->{logUtil}->putF("Skipping File (Probably Local): " . ($file->getPath() // 'null'), $self, "create()");
                        } else { die $jexception; }
                }
                }
                (++$current > 2147483647 && ($current = -2147483648));
            }
            $streamUtil->close($outputStream);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "create", $e);
            } else { die $jexception; }}
}


# throws Exception
sub unzip {
    my ($self, $path, $zipFile, $fileName) = @_;
        my $buffer = [(0) x (16384)];
        my $inputStream = undef;
        try {
            $inputStream = 'java::util::zip::ZipInputStream'->new(($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileInputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileInputStream'))->createFromAbFile($zipFile));
            my $zipEntry = undef;
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            my $fileUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileUtil'))->getInstance();
            while (defined((($zipEntry = $inputStream->getNextEntry())))) {
                my $entryName = $zipEntry->getName();
                if ($zipEntry->isDirectory()) {
                } else {
                    my $entryFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile(($path // 'null') . ($entryName // 'null'));
                    $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                    $stringBuffer->append("ZipEntry Name: ");
                    $stringBuffer->append($entryName);
                    $stringBuffer->append(" isFile: ");
                    $stringBuffer->appendboolean($entryFile->isFile());
                    $stringBuffer->append(" isDirectory: ");
                    $stringBuffer->appendboolean($entryFile->isDirectory());
                    $stringBuffer->append(" getParent: ");
                    $stringBuffer->append($entryFile->getParent());
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "unzip");
                    my $dataOutputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::DataOutputStreamFactory'} // java::lang::Object::jload('org::allbinary::logic::io::DataOutputStreamFactory'))->getInstance()->getInstanceForAbFile($entryFile);
                    $fileUtil->write($inputStream, $dataOutputStream, $buffer);
                }
                $inputStream->closeEntry();
            }
        } catch ($exception) { die $exception; } finally {
            ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->close($inputStream);
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::util::zip::ZipEntry ();
# use java::util::zip::ZipInputStream ();
# use java::util::zip::ZipOutputStream ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::AbDataOutputStream ();
# lazy: use org::allbinary::logic::io::AbFileInputStream ();
# lazy: use org::allbinary::logic::io::AbFileOutputStream ();
# lazy: use org::allbinary::logic::io::DataOutputStreamFactory ();
# lazy: use org::allbinary::logic::io::StreamUtil ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::file::FileUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();

1;

