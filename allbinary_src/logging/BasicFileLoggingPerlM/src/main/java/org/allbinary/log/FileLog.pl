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

package org::allbinary::log::FileLog;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $stringUtil, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance() };
our $logLength = 33000000;
our $logPath = "g:\\log\\";
tie our $extension, 'java::lang::LazyStatic', sub { ("" . "dat") };
tie our $fileName, 'java::lang::LazyStatic', sub { ("" . "log." . ($org::allbinary::log::FileLog::extension // 'null')) };
tie our $backupFileName, 'java::lang::LazyStatic', sub { $org::allbinary::log::FileLog::fileName->concat(".bak") };
our $ORG_ALLBINARY = "org.allbinary: ";
our $firstTime = 1;
tie our $logFile, 'java::lang::LazyStatic', sub { 'java::io::File'->new($org::allbinary::log::FileLog::logPath, $org::allbinary::log::FileLog::fileName) };
our $logFileBak = undef;
our $fileOut = undef;
our $backupIndex = 0;


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    return $self;
}


sub createLogFile {
    my ($class) = @_;
        try {
            $org::allbinary::log::FileLog::logFile = 'java::io::File'->new($logPath, $fileName);
            if (!($org::allbinary::log::FileLog::firstTime)) {
                $org::allbinary::log::FileLog::fileOut = 'java::io::BufferedWriter'->new('java::io::FileWriter'->new($logFile));
            } else {
                $org::allbinary::log::FileLog::firstTime = 0;
                my $raFile = 'java::io::RandomAccessFile'->new($logFile, "rw");
                $raFile->seek(java::lang::Object::jstring_call($raFile, 'length'));
                $org::allbinary::log::FileLog::fileOut = 'java::io::BufferedWriter'->new('java::io::FileWriter'->new($raFile->getFD()));
            }
            my $canWrite = $org::allbinary::log::FileLog::logFile->canWrite();
            return $canWrite;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            print("Error Creating Log: " . ($e // 'null'), "\n");
            return 0;
            } else { die $jexception; }}
}


sub createLogFileBackup {
    my ($class) = @_;
        try {
            my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $org::allbinary::log::FileLog::logFileBak = 'java::io::File'->new(do { my $jc = $logPath; $jc }, java::lang::Object::jstring($stringMaker->append($backupFileName)->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{PERIOD})->appendint($backupIndex)));
            while ($org::allbinary::log::FileLog::logFileBak->isFile()) {
                $org::allbinary::log::FileLog::backupIndex++;
                $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
                $org::allbinary::log::FileLog::logFileBak = 'java::io::File'->new(do { my $jc = $logPath; $jc }, java::lang::Object::jstring($stringMaker->append($backupFileName)->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{PERIOD})->appendint($backupIndex)));
            }
            my $line = "";
            my $tmpOut = 'java::io::BufferedWriter'->new('java::io::FileWriter'->new($logFileBak));
            my $tmpIn = 'java::io::BufferedReader'->new('java::io::FileReader'->new($logFile));
            while ($tmpIn->ready()) {
                $line = $tmpIn->readLine();
                $tmpOut->write($line, 0, length($line));
                $tmpOut->newLine();
            }
            $tmpOut->flush();
            $tmpOut->close();
            $tmpIn->close();
            $org::allbinary::log::FileLog::logFile->delete();
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            print("Error Creating Backup: " . ($e // 'null'), "\n");
            return 0;
            } else { die $jexception; }}
}


sub put_j3_1 {
    my ($class, $specialMessage, $anyType, $functionName) = @_;
        return 'org::allbinary::log::FileLog'->put($specialMessage, $anyType, $functionName, undef);
}
BEGIN { *put_jsig_String_Object_String = \&put_j3_1; }


sub put_j4_1 {
    my ($class, $specialMessage, $anyType, $functionName, $exception) = @_;
        try {
            if ($org::allbinary::log::FileLog::firstTime == 1) {
                'org::allbinary::log::FileLog'->createLogFileBackup();
                if (__PACKAGE__->createLogFile() == 0) {
                    return ("" . "Log File Creation Error");
                }
            }
            my $length = java::lang::Object::jstring_call($org::allbinary::log::FileLog::logFile, 'length');
            if ($length > $org::allbinary::log::FileLog::logLength) {
                if (!((__PACKAGE__->createLogFileBackup())) || __PACKAGE__->createLogFile() == 0) {
                    return ("" . "Couldn't Create a Backup file");
                }
            }
            my $className = ("" . $stringUtil->{NULL_STRING});
            if (!defined($functionName)) {
                $functionName = ("" . $org::allbinary::log::FileLog::stringUtil->{NULL_STRING});
            }
            if (!defined($specialMessage)) {
                $specialMessage = ("" . $org::allbinary::log::FileLog::stringUtil->{NULL_STRING});
            }
            if (defined(ref($anyType))) {
                $className = ("" . ref($anyType));
            }
            my $message = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogFormatUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogFormatUtil'))->getInstance()->get($className, $functionName, $specialMessage, $exception);
            $org::allbinary::log::FileLog::fileOut->write($message, 0, length($message));
            $org::allbinary::log::FileLog::fileOut->newLine();
            $org::allbinary::log::FileLog::fileOut->flush();
            return ("" . ($org::allbinary::log::FileLog::ORG_ALLBINARY // 'null') . ($message // 'null'));
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            return ("" . "Error: " . ($e // 'null'));
            } else { die $jexception; }}
}
BEGIN { *put_jsig_String_Object_String_Throwable = \&put_j4_1; }


sub put_j3_2 {
    my ($class, $specialMessage, $className, $functionName) = @_;
        return 'org::allbinary::log::FileLog'->put($specialMessage, $className, $functionName, undef);
}
BEGIN { *put_jsig_String_String_String = \&put_j3_2; }


sub put_j4_2 {
    my ($class, $specialMessage, $className, $functionName, $exception) = @_;
        try {
            if ($org::allbinary::log::FileLog::firstTime == 1) {
                'org::allbinary::log::FileLog'->createLogFileBackup();
                if (__PACKAGE__->createLogFile() == 0) {
                    return ("" . "Log File Creation Error");
                }
            }
            my $length = java::lang::Object::jstring_call($org::allbinary::log::FileLog::logFile, 'length');
            if ($length > $org::allbinary::log::FileLog::logLength) {
                if (!((__PACKAGE__->createLogFileBackup())) || __PACKAGE__->createLogFile() == 0) {
                    return ("" . "Couldn't Create a Backup file");
                }
            }
            if (!defined($functionName)) {
                $functionName = ("" . $org::allbinary::log::FileLog::stringUtil->{NULL_STRING});
            }
            if (!defined($specialMessage)) {
                $specialMessage = ("" . $org::allbinary::log::FileLog::stringUtil->{NULL_STRING});
            }
            my $message = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogFormatUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogFormatUtil'))->getInstance()->get($className, $functionName, $specialMessage, $exception);
            $org::allbinary::log::FileLog::fileOut->write($message, 0, length($message));
            $org::allbinary::log::FileLog::fileOut->newLine();
            $org::allbinary::log::FileLog::fileOut->flush();
            return ("" . ($org::allbinary::log::FileLog::ORG_ALLBINARY // 'null') . ($message // 'null'));
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            return ("" . "Error: " . ($e // 'null'));
            } else { die $jexception; }}
}
BEGIN { *put_jsig_String_String_String_Exception = \&put_j4_2; }

sub put {
    my ($invocant, @arguments) = @_;
    return put_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return put_j4($invocant, @arguments) if scalar(@arguments) == 4;
    die "No method put takes " . scalar(@arguments) . " arguments";
}

sub put_j3 {
    my ($invocant, @arguments) = @_;
    return put_j3_1($invocant, @arguments) if 1 && !ref($arguments[0]) && (!defined($arguments[1]) || (ref($arguments[1]) && ref($arguments[1]) ne 'ARRAY')) && !ref($arguments[2]);
    return put_j3_2($invocant, @arguments);
}

sub put_j4 {
    my ($invocant, @arguments) = @_;
    return put_j4_1($invocant, @arguments) if 1 && !ref($arguments[0]) && (!defined($arguments[1]) || (ref($arguments[1]) && ref($arguments[1]) ne 'ARRAY')) && !ref($arguments[2]) && (!defined($arguments[3]) || (ref($arguments[3]) && ref($arguments[3]) ne 'ARRAY'));
    return put_j4_2($invocant, @arguments);
}


sub getFilePath {
    my ($class) = @_;
        return ($org::allbinary::log::FileLog::logPath // 'null') . ($org::allbinary::log::FileLog::fileName // 'null');
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::io::BufferedReader ();
# use java::io::BufferedWriter ();
use java::io::File ();
# use java::io::FileReader ();
use java::io::FileWriter ();
# use java::io::RandomAccessFile ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::communication::log::LogFormatUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use java::lang::System ();

1;

