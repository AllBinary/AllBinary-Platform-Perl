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

#data/init/views/TestStore/template/type/genericTemplateObjectConfig.xml
package org::allbinary::logic::io::file::FileUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::io::file::FileUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{directory} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::directory::Directory'} // java::lang::Object::jload('org::allbinary::logic::io::file::directory::Directory'))->getInstance();
    $self->{logConfigTypeFactory} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{streamUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance();
    $self->{WRITE_LABEL} = "Write file: ";
    $self->{DATA_LABEL} = " data: ";
    $self->{WRITE_METHOD} = "write";
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::io::file::FileUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub write_j2_1 {
    my ($self, $inputStream, $file) = @_;
        my $dataOutputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::DataOutputStreamFactory'} // java::lang::Object::jload('org::allbinary::logic::io::DataOutputStreamFactory'))->getInstance()->getInstanceForAbFile($file);
        $self->write_jsig_InputStream_AbDataOutputStream($inputStream, $dataOutputStream);
}
BEGIN { *write_jsig_InputStream_AbFile = \&write_j2_1; }


# throws Exception
sub write_j2_2 {
    my ($self, $inputStream, $dataOutputStream) = @_;
        try {
            $dataOutputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->get($inputStream, $dataOutputStream, [(0) x (16384)]);
            $dataOutputStream->flush();
        } catch ($exception) { die $exception; } finally {
            ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->close($dataOutputStream);
        }
}
BEGIN { *write_jsig_InputStream_AbDataOutputStream = \&write_j2_2; }


# throws Exception
sub write_j3 {
    my ($self, $inputStream, $dataOutputStream, $buffer) = @_;
        try {
            $dataOutputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->get($inputStream, $dataOutputStream, $buffer);
            $dataOutputStream->flush();
        } catch ($exception) { die $exception; } finally {
            ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->close($dataOutputStream);
        }
}


# throws Exception
sub copy_j2_1 {
    my ($self, $dataInputStream, $dataOutputStream) = @_;
        try {
            $dataOutputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->get($dataInputStream, $dataOutputStream, [(0) x (16384)]);
            $dataOutputStream->flush();
        } catch ($exception) { die $exception; } finally {
            ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->close($dataOutputStream);
            ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->close($dataInputStream);
        }
}
BEGIN { *copy_jsig_AbFileInputStream_AbDataOutputStream = \&copy_j2_1; }


# throws Exception
sub fixPath {
    my ($self, $file, $path, $realPath, $cloud) = @_;
        my $beginIndex = index($file->getPath(), $cloud) + length($cloud);
        my $endIndex = index($file->getPath(), $file->getName());
        my $fixedPathString = ($realPath->toFileSystemString() // 'null') . (do { my $js = $file->getPath(); my $jsb = $beginIndex; my $jse = $endIndex; $jsb >= 0 && $jse <= length($js) && $jsb <= $jse ? substr($js, $jsb, $jse - $jsb) : java::lang::Object::jsubstring($js, $jsb, $jse) } // 'null');
        my $fixedPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($fixedPathString, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
        $self->{directory}->create_jsig_AbPath($fixedPath);
        my $string = $fixedPath->toFileSystemString();
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains($self->{logConfigTypeFactory}->{FILE})) {
            $self->{logUtil}->putF($string, $self, "fixPath");
        }
        my $outPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($string, $file->getName());
        return $outPath;
}


# throws Exception
sub copyToCloud_j4_1 {
    my ($self, $file, $path, $realPath, $cloud) = @_;
        $self->copyToCloud($file, $path, $realPath, $cloud, 0, 0);
}
BEGIN { *copyToCloud_jsig_AbFile_AbPath_AbPath_String = \&copyToCloud_j4_1; }


# throws Exception
sub copyToCloud_j6 {
    my ($self, $file, $path, $realPath, $cloud, $overwriteNewer, $overwriteAll) = @_;
        try {
            my $outPath = $self->fixPath($file, $path, $realPath, $cloud);
            my $outFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFileFromAbPath($outPath);
            if (!($self->copyPrepare($file, $outFile, $overwriteNewer, $overwriteAll))) {
                return;
            } else {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains($self->{logConfigTypeFactory}->{FILE})) {
                    my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                    $stringBuffer->append("Out File: ");
                    $stringBuffer->append($outFile->getPath());
                    $stringBuffer->append(" In File: ");
                    $stringBuffer->append($file->getPath());
                    $stringBuffer->append(" to cloud.");
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), __PACKAGE__->getInstance(), "copyToCloud");
                }
            }
            my $dataOutputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::DataOutputStreamFactory'} // java::lang::Object::jload('org::allbinary::logic::io::DataOutputStreamFactory'))->getInstance()->getInstanceForAbFile($outFile);
            my $fileInputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileLocalInputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileLocalInputStream'))->new($file);
            $self->copy_jsig_AbFileInputStream_AbDataOutputStream($fileInputStream, $dataOutputStream);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains($self->{logConfigTypeFactory}->{FILEERROR})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Error Copying File File: ");
                $stringBuffer->append(java::lang::Object::jstring($file));
                $stringBuffer->append(" to cloud.");
                $self->{logUtil}->put(java::lang::Object::jstring($stringBuffer), __PACKAGE__->getInstance(), "copyToCloud", $e);
            }
            die $e;
            } else { die $jexception; }}
}


# throws Exception
sub copyToCloud_j2 {
    my ($self, $file, $outFile) = @_;
        $self->copyToCloud_jsig_AbFile_AbFile_BOOLEAN_BOOLEAN($file, $outFile, 0, 0);
}


# throws Exception
sub copyToCloud_j4_2 {
    my ($self, $file, $outFile, $overwriteNewer, $overwriteAll) = @_;
        try {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            if (!($self->copyPrepare($file, $outFile, $overwriteNewer, $overwriteAll))) {
                return;
            } else {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains($self->{logConfigTypeFactory}->{FILE})) {
                    $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                    $stringBuffer->append("Out File: ");
                    $stringBuffer->append($outFile->getPath());
                    $stringBuffer->append(" In File: ");
                    $stringBuffer->append($file->getPath());
                    $stringBuffer->append(" to cloud.");
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), __PACKAGE__->getInstance(), "copyToCloud");
                }
            }
            my $dataOutputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::DataOutputStreamFactory'} // java::lang::Object::jload('org::allbinary::logic::io::DataOutputStreamFactory'))->getInstance()->getInstanceForAbFile($outFile);
            my $fileInputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileLocalInputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileLocalInputStream'))->new($file);
            $self->copy_jsig_AbFileInputStream_AbDataOutputStream($fileInputStream, $dataOutputStream);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains($self->{logConfigTypeFactory}->{FILEERROR})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Error Copying File File: ");
                $stringBuffer->append(java::lang::Object::jstring($file));
                $stringBuffer->append(" to cloud.");
                $self->{logUtil}->put(java::lang::Object::jstring($stringBuffer), __PACKAGE__->getInstance(), "copyToCloud", $e);
            }
            die $e;
            } else { die $jexception; }}
}
BEGIN { *copyToCloud_jsig_AbFile_AbFile_BOOLEAN_BOOLEAN = \&copyToCloud_j4_2; }

sub copyToCloud {
    my ($invocant, @arguments) = @_;
    return copyToCloud_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return copyToCloud_j6($invocant, @arguments) if scalar(@arguments) == 6;
    return copyToCloud_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method copyToCloud takes " . scalar(@arguments) . " arguments";
}

sub copyToCloud_j4 {
    my ($invocant, @arguments) = @_;
    return copyToCloud_j4_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::io::file::AbFile')) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::allbinary::logic::io::path::AbPath')) && (!defined($arguments[2]) || UNIVERSAL::isa($arguments[2], 'org::allbinary::logic::io::path::AbPath')) && !ref($arguments[3]);
    return copyToCloud_j4_2($invocant, @arguments);
}


# throws Exception
sub copyPrepare {
    my ($self, $fromFile, $toFile, $overwriteNewer, $overwriteAll) = @_;
        if ($toFile->exists()) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            if ($overwriteAll) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains($self->{logConfigTypeFactory}->{FILE})) {
                    $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                    $stringBuffer->append("Overwriting File: ");
                    $stringBuffer->append($toFile->getPath());
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), __PACKAGE__->getInstance(), "copyFile");
                }
                $toFile->delete();
                $toFile->createNewFile();
            } elsif ($toFile->lastModified() < $fromFile->lastModified() && $overwriteNewer) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains($self->{logConfigTypeFactory}->{FILE})) {
                    $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                    $stringBuffer->append("Newer by: ");
                    $stringBuffer->appendlong(do { use integer; $fromFile->lastModified() - $toFile->lastModified() });
                    $stringBuffer->append("ms ");
                    $stringBuffer->append("Copying File: ");
                    $stringBuffer->append($toFile->getPath());
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), __PACKAGE__->getInstance(), "copyFile");
                }
                $toFile->delete();
                $toFile->createNewFile();
            } else {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains($self->{logConfigTypeFactory}->{FILE})) {
                    $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                    $stringBuffer->append("File Already Exists");
                    if ($overwriteNewer) {
                        $stringBuffer->append(" And Is Not Older");
                    } else {
                        $stringBuffer->append(" And Not A In Overwrite Mode");
                    }
                    $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{COLON_SEP});
                    $stringBuffer->append($toFile->getPath());
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), __PACKAGE__->getInstance(), "copyFile");
                }
                return 0;
            }
        } else {
            $toFile->createNewFile();
        }
        return 1;
}


# throws Exception
sub copyFile_j2 {
    my ($self, $fromFile, $toFile) = @_;
        $self->copyFile($fromFile, $toFile, 0, 0);
}


# throws Exception
sub copyFile_j4 {
    my ($self, $fromFile, $toFile, $overwriteNewer, $overwriteAll) = @_;
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains($self->{logConfigTypeFactory}->{FILE})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Copying ");
                $stringBuffer->appendlong(java::lang::Object::jstring_call($fromFile, 'length'));
                $stringBuffer->append(" bytes from File: ");
                $stringBuffer->append($fromFile->getPath());
                $stringBuffer->append(" to: ");
                $stringBuffer->append($toFile->getPath());
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), __PACKAGE__->getInstance(), "copyFile");
            }
            if (!($self->copyPrepare($fromFile, $toFile, $overwriteNewer, $overwriteAll))) {
                return;
            }
            my $dataOutputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::DataOutputStreamFactory'} // java::lang::Object::jload('org::allbinary::logic::io::DataOutputStreamFactory'))->getInstance()->getInstanceForAbFile($toFile);
            my $fileInputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileInputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileInputStream'))->createFromAbFile($fromFile);
            $self->copy_jsig_AbFileInputStream_AbDataOutputStream($fileInputStream, $dataOutputStream);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains($self->{logConfigTypeFactory}->{FILEERROR})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Error Copying File fromFile: ");
                $stringBuffer->append(java::lang::Object::jstring($fromFile));
                $stringBuffer->append(" to: ");
                $stringBuffer->append(java::lang::Object::jstring($toFile));
                $self->{logUtil}->put(java::lang::Object::jstring($stringBuffer), __PACKAGE__->getInstance(), "copyFile", $e);
            }
            die $e;
            } else { die $jexception; }}
}

sub copyFile {
    my ($invocant, @arguments) = @_;
    return copyFile_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return copyFile_j4($invocant, @arguments) if scalar(@arguments) == 4;
    die "No method copyFile takes " . scalar(@arguments) . " arguments";
}


sub getNewDirectory {
    my ($class, $fromFile) = @_;
        my $newDirectory = $fromFile->getPath();
        my $separatorChar = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FilePathData'} // java::lang::Object::jload('org::allbinary::logic::io::file::FilePathData'))->getInstance()->{PATH_START};
        if (($java::lang::Object::jloaded{'org::allbinary::logic::io::AbIOSystem'} // java::lang::Object::jload('org::allbinary::logic::io::AbIOSystem'))->getInstance()->isType("com.vobject.appengine.java.io")) {
            $separatorChar = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR};
        }
        my $lastIndex = rindex($newDirectory, $separatorChar);
        if ($lastIndex >= length($newDirectory)) {
            $newDirectory = ((length($newDirectory) - 1) <= length($newDirectory) && (length($newDirectory) - 1) >= 0 ? substr($newDirectory, 0, (length($newDirectory) - 1)) : java::lang::Object::jsubstring($newDirectory, 0, (length($newDirectory) - 1)));
            $lastIndex = rindex($newDirectory, $separatorChar);
        }
        return (($lastIndex) >= 0 && (length($newDirectory)) <= length($newDirectory) && ($lastIndex) <= (length($newDirectory)) ? substr($newDirectory, ($lastIndex), (length($newDirectory)) - ($lastIndex)) : java::lang::Object::jsubstring($newDirectory, ($lastIndex), (length($newDirectory))));
}


# throws Exception
sub copyDirectoryPortion {
    my ($self, $fromDirectoryAbPath, $toDirectoryAbPath, $overwriteNewer, $overwriteAll, $current, $total) = @_;
        my $file = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFileFromAbPath($fromDirectoryAbPath);
        if (!($file->isDirectory())) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Not a directory: " . ($file->getPath() // 'null'));
        }
        my $fileList = $self->{directory}->search_jsig_AbFile_BOOLEAN($file, 1);
        my $size = $fileList->size();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("Searched: ");
        $stringBuffer->append($file->getPath());
        $stringBuffer->append(" Total: ");
        $stringBuffer->appendint($size);
        my $portion = ((((((((int($size / $total)) & 4294967295) ^ 2147483648) - 2147483648) + 1) & 4294967295) ^ 2147483648) - 2147483648);
        my $start = (((($portion * $current) & 4294967295) ^ 2147483648) - 2147483648);
        my $end = (((($start + $portion) & 4294967295) ^ 2147483648) - 2147483648);
        if ($end > $size) {
            $end = $size;
        }
        $stringBuffer->append(" Section: ");
        $stringBuffer->appendint($start);
        $stringBuffer->append(" - ");
        $stringBuffer->appendint($end);
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains($self->{logConfigTypeFactory}->{FILE})) {
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), __PACKAGE__->getInstance(), "copySomeFilesToDirectory()");
        }
        my $nextFile = undef;
        for (my $index = $start; $index < $end; $index++) {
            $nextFile = $fileList->get($index);
            if ($nextFile->isDirectory()) {
            } else {
                my $path = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($nextFile->getPath(), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING})->getPath();
                my $beginIndex = length($fromDirectoryAbPath->getPath());
                if (index($path, ($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath()) < 0) {
                    $beginIndex = (((($beginIndex - (length(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath(), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING})->getPath()))) & 4294967295) ^ 2147483648) - 2147483648);
                }
                my $newPath = ($toDirectoryAbPath->toFileSystemString() // 'null') . ((($beginIndex) >= 0 && ($beginIndex) <= length($path) ? substr($path, ($beginIndex)) : java::lang::Object::jsubstring($path, ($beginIndex))) // 'null');
                my $toFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFileFromAbPath(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($newPath, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}));
                $self->copyFile($nextFile, $toFile, $overwriteNewer, $overwriteAll);
            }
        }
}


# throws Exception
sub copyDirectory {
    my ($self, $fromFile, $to) = @_;
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains($self->{logConfigTypeFactory}->{FILE})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Copying Directory from: ");
                $stringBuffer->append($fromFile->getPath());
                $stringBuffer->append(" to: ");
                $stringBuffer->append($to->getPath());
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), __PACKAGE__->getInstance(), "copyDirectory");
            }
            my $newDirectory = 'org::allbinary::logic::io::file::FileUtil'->getNewDirectory($fromFile);
            my $newDirectoryAbPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(($to->getPath() // 'null') . (($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR} // 'null') . ($newDirectory // 'null'), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
            if (!($self->{directory}->create_jsig_AbPath($newDirectoryAbPath))) {
                die java::lang::Throwable::jnew('java::lang::Exception', "Failed to create directory: " . ($newDirectoryAbPath // 'null'));
            }
            my $fileArray = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileWrapperUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileWrapperUtil'))->wrapFiles($fromFile->listFiles());
            my $size = scalar(@{$fileArray});
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains($self->{logConfigTypeFactory}->{FILE})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Copying ");
                $stringBuffer->appendint($size);
                $stringBuffer->append(" files from: ");
                $stringBuffer->append($fromFile->getPath());
                $stringBuffer->append(" to: ");
                $stringBuffer->append($to->getPath());
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), __PACKAGE__->getInstance(), "copyDirectory");
            }
            my $file = undef;
            for (my $index = 0; $index < $size; $index++) {
                $file = $fileArray->[$index];
                if ($file->isFile()) {
                    $self->copyFile($file, ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFilePathAndName(java::lang::Object::jstring($newDirectoryAbPath), $file->getName()));
                } elsif ($file->isDirectory()) {
                    $self->copyDirectory($file, ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFileFromAbPath($newDirectoryAbPath));
                } else {
                    die java::lang::Throwable::jnew('java::lang::Exception', "File Copy Error");
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains($self->{logConfigTypeFactory}->{FILEERROR})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Error Copying Directory fromFile: ");
                $stringBuffer->append(java::lang::Object::jstring($fromFile));
                $stringBuffer->append(" to: ");
                $stringBuffer->append(java::lang::Object::jstring($to));
                $self->{logUtil}->put(java::lang::Object::jstring($stringBuffer), __PACKAGE__->getInstance(), "copyDirectory", $e);
            }
            die $e;
            } else { die $jexception; }}
}


# throws Exception
sub copy_j2_2 {
    my ($self, $fromAbPath, $to) = @_;
        my $COPY = "copy";
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains($self->{logConfigTypeFactory}->{FILE})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Copying AbPaths from: ");
                $stringBuffer->append(java::lang::Object::jstring($fromAbPath));
                $stringBuffer->append(" to: ");
                $stringBuffer->append(java::lang::Object::jstring($to));
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), __PACKAGE__->getInstance(), $COPY);
            }
            if (!defined($fromAbPath)) {
                die java::lang::Throwable::jnew('java::lang::Exception', "Cannot Copy From A Null Location");
            }
            if (!defined($to)) {
                die java::lang::Throwable::jnew('java::lang::Exception', "Cannot Copy To A Null Location");
            }
            my $fromLocationFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFileFromAbPath($fromAbPath);
            my $toLocationFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFileFromAbPath($to);
            if ($fromLocationFile->isFile()) {
                if ($toLocationFile->isDirectory()) {
                    my $file = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFileWithChild($toLocationFile, $fromLocationFile->getName());
                    $self->copyFile($fromLocationFile, $file);
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains($self->{logConfigTypeFactory}->{FILE})) {
                        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                        $stringBuffer->append("Copied file=");
                        $stringBuffer->append($fromLocationFile->getName());
                        $stringBuffer->append(" from: ");
                        $stringBuffer->append($fromLocationFile->getPath());
                        $stringBuffer->append(" to: ");
                        $stringBuffer->append($toLocationFile->getPath());
                        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), __PACKAGE__->getInstance(), $COPY);
                    }
                } else {
                    $self->copyFile($fromLocationFile, $toLocationFile);
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains($self->{logConfigTypeFactory}->{FILE})) {
                        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                        $stringBuffer->append("Copied file with new name ");
                        $stringBuffer->append(" from: ");
                        $stringBuffer->append($fromLocationFile->getPath());
                        $stringBuffer->append(" to: ");
                        $stringBuffer->append($toLocationFile->getPath());
                        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), __PACKAGE__->getInstance(), $COPY);
                    }
                }
            } elsif ($fromLocationFile->isDirectory() && $toLocationFile->isDirectory()) {
                if (do { my $js = $fromAbPath->toFileSystemString(); my $ji = length($fromAbPath->toFileSystemString()) - 1; $ji >= 0 && $ji < length($js) ? substr($js, $ji, 1) : java::lang::Object::jsioobe($ji, $js) } eq ($java::io::File::separatorChar // java::lang::Object::jstatic('java::io::File', 'separatorChar'))) {
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains($self->{logConfigTypeFactory}->{FILE})) {
                        $self->{logUtil}->putF("Copying subdirectories", __PACKAGE__->getInstance(), $COPY);
                    }
                    my $fileArray = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileWrapperUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileWrapperUtil'))->wrapFiles($fromLocationFile->listFiles());
                    for (my $index = 0; $index < scalar(@{$fileArray}); $index++) {
                        my $file = $fileArray->[$index];
                        if ($file->isFile()) {
                            my $aFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFileWithChild($toLocationFile, $file->getName());
                            $self->copyFile($file, $aFile);
                        } elsif ($file->isDirectory()) {
                            $self->copyDirectory($file, $toLocationFile);
                        } else {
                            die java::lang::Throwable::jnew('java::lang::Exception', "File Copy Error");
                        }
                    }
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains($self->{logConfigTypeFactory}->{FILE})) {
                        $self->{logUtil}->putF("Copied subdirectories", __PACKAGE__->getInstance(), $COPY);
                    }
                } else {
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains($self->{logConfigTypeFactory}->{FILE})) {
                        $self->{logUtil}->putF("Copyinhg directory", __PACKAGE__->getInstance(), $COPY);
                    }
                    $self->copyDirectory($fromLocationFile, $toLocationFile);
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains($self->{logConfigTypeFactory}->{FILE})) {
                        $self->{logUtil}->putF("Copied directory", __PACKAGE__->getInstance(), $COPY);
                    }
                }
            }
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains($self->{logConfigTypeFactory}->{FILEERROR})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Error Copying fromAbPath: ");
                $stringBuffer->append(java::lang::Object::jstring($fromAbPath));
                $stringBuffer->append(" to: ");
                $stringBuffer->append(java::lang::Object::jstring($to));
                $self->{logUtil}->put(java::lang::Object::jstring($stringBuffer), __PACKAGE__->getInstance(), $COPY, $e);
            }
            die $e;
            } else { die $jexception; }}
}
BEGIN { *copy_jsig_AbPath_AbPath = \&copy_j2_2; }

sub copy {
    my ($invocant, @arguments) = @_;
    return copy_j2($invocant, @arguments) if scalar(@arguments) == 2;
    die "No method copy takes " . scalar(@arguments) . " arguments";
}

sub copy_j2 {
    my ($invocant, @arguments) = @_;
    return copy_j2_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::logic::io::AbFileInputStream')) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::allbinary::logic::io::AbDataOutputStream'));
    return copy_j2_2($invocant, @arguments);
}


sub shouldSkip {
    my ($self, $file, $skipFiles) = @_;
        my $size = scalar(@{$skipFiles});
        my $skipFile = undef;
        for (my $index = 0; $index < $size; $index++) {
            $skipFile = $skipFiles->[$index];
            if (($file->getPath() cmp $skipFile) == 0) {
                return 1;
            }
        }
        return 0;
}


# throws Exception
sub write_j2_3 {
    my ($self, $filePath, $string) = @_;
        my $dataOutputStream = undef;
        try {
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{WRITE_LABEL})->append($filePath)->append($self->{DATA_LABEL})->append($string)), $self, $self->{WRITE_METHOD});
            my $fileInputStreamFactory = ($java::lang::Object::jloaded{'org::allbinary::logic::io::FileStreamFactory'} // java::lang::Object::jload('org::allbinary::logic::io::FileStreamFactory'))->getInstance();
            my $fileOutputStream = $fileInputStreamFactory->getFileOutputStreamInstance(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING}, $filePath);
            $dataOutputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbDataOutputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbDataOutputStream'))->new($fileOutputStream);
            $dataOutputStream->write([unpack("C*", $string)], 0, length($string));
            $dataOutputStream->flush();
        } catch ($exception) { die $exception; } finally {
            ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->close($dataOutputStream);
        }
}
BEGIN { *write_jsig_String_String = \&write_j2_3; }

sub write {
    my ($invocant, @arguments) = @_;
    return write_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return write_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method write takes " . scalar(@arguments) . " arguments";
}

sub write_j2 {
    my ($invocant, @arguments) = @_;
    return write_j2_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'java::io::InputStream')) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::allbinary::logic::io::file::AbFile'));
    return write_j2_2($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'java::io::InputStream')) && (!defined($arguments[1]) || UNIVERSAL::isa($arguments[1], 'org::allbinary::logic::io::AbDataOutputStream'));
    return write_j2_3($invocant, @arguments);
}


sub loadFileAsList {
    my ($self, $file, $max, $byteArray1) = @_;
        return ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileUtil2'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileUtil2'))->getInstance()->loadFileAsList($file, $max, $byteArray1);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::InputStream ();
# use java::io::OutputStream ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
# lazy: use org::allbinary::logic::io::AbDataOutputStream ();
# lazy: use org::allbinary::logic::io::AbFileInputStream ();
# lazy: use org::allbinary::logic::io::AbFileLocalInputStream ();
# lazy: use org::allbinary::logic::io::AbIOSystem ();
# lazy: use org::allbinary::logic::io::DataOutputStreamFactory ();
# lazy: use org::allbinary::logic::io::FileStreamFactory ();
# lazy: use org::allbinary::logic::io::StreamUtil ();
# lazy: use org::allbinary::logic::io::file::directory::Directory ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
use java::io::File ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::file::FilePathData ();
# lazy: use org::allbinary::logic::io::file::FileWrapperUtil ();
# lazy: use org::allbinary::logic::io::file::FileUtil2 ();

1;

