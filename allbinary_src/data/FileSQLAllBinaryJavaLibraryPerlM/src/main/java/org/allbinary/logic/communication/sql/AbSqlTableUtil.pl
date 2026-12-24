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

package org::allbinary::logic::communication::sql::AbSqlTableUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::communication::sql::AbSqlTableUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{EXTENSION} = ".adb";
    $self->{END} = "')\n";
    $self->{SAVING_BACKUP_PATH} = "Saving Backup: Path: ";
    $self->{FILE_LABEL} = " File: ";
    $self->{METHOD_RESTORE_TABLE} = "restoreTable()";
    $self->{METHOD_BACKUP_TABLE} = "backupTable()";
    $self->{METHOD_BACKUP_FILE} = "backupFile()";
    $self->{METHOD_GET_OUTPUT_STREAM} = "getOutputStream()";
    $self->{TABLE_CREATION_SUCCESS} = "Table Creation Successful: ";
    $self->{DROPPED_SUCCESS} = " Dropped Successfully";
    $self->{SAVING} = "Saving: ";
    $self->{APPENDING} = "Appending: ";
    $self->{TABLE_LABEL} = "Table: ";
    $self->{BACKUP_SUCCESS} = " Backup Success";
    $self->{ERROR_CREATING} = "Error Creating: ";
    $self->{TOTAL_LABEL} = " Total: ";
    $self->{SECTION_LABEL} = " Section: ";
    $self->{DASH} = " - ";
    $self->{PORTION_RESTORED} = " Portion Restored";
    $self->{specialCharArray} = ["\n", "\f", "\r"];
    $self->{NEW_LINE} = "\\n";
    $self->{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{commonSeps} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
    $self->{sqlStrings} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::sql::SqlStrings'} // java::lang::Object::jload('org::allbinary::logic::communication::sql::SqlStrings'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::communication::sql::AbSqlTableUtil::instance;
}


sub getOutputStream {
    my ($self, $backupPath, $tableName) = @_;
        try {
            my $fileName = ($tableName // 'null') . ($self->{EXTENSION} // 'null');
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF(($self->{SAVING} // 'null') . ($tableName // 'null'), $self, $self->{METHOD_GET_OUTPUT_STREAM});
            }
            my $backupFilePath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($backupPath, $fileName);
            my $backupFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($backupFilePath);
            if ($backupFile->exists()) {
                $self->backupFile($backupFilePath, $backupPath, $tableName);
                $backupFile->delete();
            }
            $backupFile->createNewFile();
            my $outputStream = ($java::lang::Object::jloaded{'org::allbinary::logic::io::AbFileOutputStream'} // java::lang::Object::jload('org::allbinary::logic::io::AbFileOutputStream'))->new($backupFile);
            return $outputStream;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put("Create File", $self, $self->{METHOD_GET_OUTPUT_STREAM}, $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub backupFile {
    my ($self, $path, $backupPath, $tableName) = @_;
        try {
            my $calendar = 'java::util::Calendar'->getInstance();
            my $timeLong = $calendar->getTimeInMillis();
            my $time = ("" . ($timeLong));
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            my $fileName = ($tableName // 'null') . ($self->{EXTENSION} // 'null');
            $stringBuffer->append($backupPath);
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR});
            $stringBuffer->append($time);
            my $backupAbPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(java::lang::Object::jstring($stringBuffer));
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                $stringBuffer->append($self->{SAVING_BACKUP_PATH});
                $stringBuffer->append($backupAbPath->toFileSystemString());
                $stringBuffer->append($self->{FILE_LABEL});
                $stringBuffer->append($fileName);
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{METHOD_BACKUP_FILE});
            }
            ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::directory::Directory'} // java::lang::Object::jload('org::allbinary::logic::io::file::directory::Directory'))->create($backupAbPath);
            my $backupFileBak = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($backupAbPath->toFileSystemString());
            $backupFileBak->createNewFile();
            ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::FileUtil'} // java::lang::Object::jload('org::allbinary::logic::io::file::FileUtil'))->getInstance()->copy($path, $backupAbPath);
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{METHOD_BACKUP_FILE}, $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub convertNewLines {
    my ($self, $value) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $index = 0;
        my $lastIndex = 0;
        while ($index < length($value)) {
            $index = index($value, $self->{specialCharArray}->[0], $lastIndex);
            if ($index != -1) {
                my $nextLine = (($lastIndex) >= 0 && ($index - 1) <= length($value) && ($lastIndex) <= ($index - 1) ? substr($value, ($lastIndex), ($index - 1) - ($lastIndex)) : java::lang::Object::jsubstring($value, ($lastIndex), ($index - 1)));
                $stringBuffer->append($nextLine);
                $stringBuffer->append($self->{NEW_LINE});
                $lastIndex = (((($index + 1) & 4294967295) ^ 2147483648) - 2147483648);
            } else {
                last;
            }
        }
        if ($lastIndex < length($value)) {
            $stringBuffer->append((($lastIndex) >= 0 && (length($value)) <= length($value) && ($lastIndex) <= (length($value)) ? substr($value, ($lastIndex), (length($value)) - ($lastIndex)) : java::lang::Object::jsubstring($value, ($lastIndex), (length($value)))));
        }
        return java::lang::Object::jstring($stringBuffer);
}


sub backupTable {
    my ($self, $abSqlTable) = @_;
        my $tableName = $abSqlTable->getTableName();
        try {
            my $count = 0;
            my $sqlStatement = ($self->{sqlStrings}->{SELECT_ALL_FROM} // 'null') . ($tableName // 'null');
            my $path = (($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getMainPath() // 'null') . (($java::lang::Object::jloaded{'org::allbinary::globals::PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::PATH_GLOBALS'))->getInstance()->{BACKUP_PATH} // 'null');
            if (!(($java::lang::Object::jloaded{'org::allbinary::logic::io::file::directory::Directory'} // java::lang::Object::jload('org::allbinary::logic::io::file::directory::Directory'))->create(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($path)))) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                    $self->{logUtil}->putF(($self->{ERROR_CREATING} // 'null') . ($path // 'null'), $self, $self->{METHOD_BACKUP_TABLE});
                }
            }
            my $rset = $abSqlTable->executeSQLStatement($sqlStatement);
            my $rsmd = $rset->getMetaData();
            my $colNum = $rsmd->getColumnCount();
            my $QUERY_START = java::lang::Object::jstring('java::lang::StringBuilder'->new()->append($self->{sqlStrings}->{INSERT_INTO})->append($tableName)->append($self->{sqlStrings}->{VALUES}));
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            my $outputStream = $self->getOutputStream($path, $tableName);
            while ($rset->next()) {
                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                $stringBuffer->append($QUERY_START);
                for (my $i = 1; $i < $colNum; $i++) {
                    my $value = $rset->getString($i);
                    $stringBuffer->append($self->convertNewLines($value));
                    $stringBuffer->append($self->{sqlStrings}->{SINGLE_QUOTE_COMMA_SEP});
                }
                $stringBuffer->append($rset->getString($colNum));
                $stringBuffer->append($self->{END});
                my $sqlStatementLine = java::lang::Object::jstring($stringBuffer);
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                    $self->{logUtil}->putF(($self->{APPENDING} // 'null') . ($sqlStatementLine // 'null'), $self, $self->{METHOD_BACKUP_TABLE});
                }
                $outputStream->write([unpack("C*", $sqlStatementLine)]);
            }
            ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->close($outputStream);
            return ($self->{TABLE_LABEL} // 'null') . ($tableName // 'null') . ($self->{BACKUP_SUCCESS} // 'null');
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put("Backup Table Failed\nSQL Statement", $self, $self->{METHOD_BACKUP_TABLE}, $e);
            }
            return ($self->{TABLE_LABEL} // 'null') . ($tableName // 'null') . " Backup Failed";
            } else { die $jexception; }}
}


sub restoreTable {
    my ($self, $abSqlTable, $portion) = @_;
        my $tableName = $abSqlTable->getTableName();
        try {
            my $path = (($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getMainPath() // 'null') . (($java::lang::Object::jloaded{'org::allbinary::globals::PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::PATH_GLOBALS'))->getInstance()->{BACKUP_PATH} // 'null');
            my $current = int($portion->getCurrent() // java::lang::Object::jnpe());
            if ($current == 0) {
                if (($java::lang::Object::jloaded{'org::allbinary::logic::io::file::directory::Directory'} // java::lang::Object::jload('org::allbinary::logic::io::file::directory::Directory'))->create(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new($path))) {
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                        $self->{logUtil}->putF(($self->{ERROR_CREATING} // 'null') . ($path // 'null'), $self, $self->{METHOD_RESTORE_TABLE});
                    }
                }
            }
            my $backupFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($path, ($tableName // 'null') . ($self->{EXTENSION} // 'null'));
            my $bufferedLineReader = ($java::lang::Object::jloaded{'org::allbinary::logic::io::BufferedLineReader'} // java::lang::Object::jload('org::allbinary::logic::io::BufferedLineReader'))->new($backupFile);
            my $size = $bufferedLineReader->getSize();
            my $section = do { use integer; do { use integer; $size / int($portion->getTotal() // java::lang::Object::jnpe()) } + 1 };
            my $start = do { use integer; $section * $current };
            my $end = do { use integer; $start + $section };
            if ($end > $size) {
                $end = $size;
            }
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append($self->{TOTAL_LABEL});
            $stringBuffer->append($size);
            $stringBuffer->append($self->{SECTION_LABEL});
            $stringBuffer->append($start);
            $stringBuffer->append($self->{DASH});
            $stringBuffer->append($end);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{METHOD_RESTORE_TABLE});
            }
            $bufferedLineReader->readUpToLines($start);
            my $line = $self->{stringUtil}->{EMPTY_STRING};
            while ($bufferedLineReader->getCurrent() < $end && $bufferedLineReader->ready()) {
                $line = $bufferedLineReader->readLine();
                if (length($line) > 1) {
                    $abSqlTable->executeSQLStatement($line);
                }
            }
            $stringBuffer->append($self->{commonSeps}->{SPACE});
            $stringBuffer->append($self->{TABLE_LABEL});
            $stringBuffer->append($tableName);
            $stringBuffer->append($self->{PORTION_RESTORED});
            return java::lang::Object::jstring($stringBuffer);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put("Restore Table Failed\nSQL Statement", $self, $self->{METHOD_RESTORE_TABLE}, $e);
            }
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append($self->{TABLE_LABEL});
            $stringBuffer->append($tableName);
            $stringBuffer->append(" Restoration Failed");
            return java::lang::Object::jstring($stringBuffer);
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::lang::StringBuilder ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# use java::sql::ResultSet ();
# use java::sql::ResultSetMetaData ();
use java::util::Calendar ();
# lazy: use org::allbinary::business::installer::Portion ();
# lazy: use org::allbinary::logic::io::AbFileOutputStream ();
# lazy: use org::allbinary::logic::io::BufferedLineReader ();
# lazy: use org::allbinary::logic::io::StreamUtil ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::file::FileUtil ();
# lazy: use org::allbinary::logic::io::file::directory::Directory ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::globals::PATH_GLOBALS ();
# use java::io::OutputStream ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::communication::sql::SqlStrings ();

1;

