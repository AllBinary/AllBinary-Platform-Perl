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

package org::allbinary::logic::communication::sql::AbSqlColumn;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::communication::sql::AbSqlTable';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{LARGEST_INT_VALUE_IN_COLUMN} = "\nLargest Int Value in column: ";
    $self->{METHOD_GET_LARGETS_INTEGER_IN_COLUMN} = "getLargestIntegerInColumn";
    $self->{METHOD_GET_COLUMN} = "getColumn";
    $self->{METHOD_GET_COLUMN_WHERE} = "getColumnWhere";
    $self->{INVALID_RESULT} = "-1";
}


sub new {
    my ($class, $databaseConnectionInfoInterface) = @_;
    my $self = $class->SUPER::new($databaseConnectionInfoInterface);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub getLargestIntegerInColumnWhere {
    my ($self, $columnName, $key, $value) = @_;
    return $self->SUPER::getLargestIntegerInColumnWhere(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::getLargestIntegerInColumnWhere');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{SELECT});
        $stringBuffer->append($columnName);
        $stringBuffer->append($self->{sqlStrings}->{FROM});
        $stringBuffer->append($self->getTableName());
        $stringBuffer->append($self->{sqlStrings}->{WHERE});
        $stringBuffer->append($key);
        $stringBuffer->append($self->{sqlStrings}->{EQUAL_QUOTE});
        $stringBuffer->append($value);
        $stringBuffer->append($self->{sqlStrings}->{CLOSE_QUOTE});
        my $sqlStatement = java::lang::Object::jstring($stringBuffer);
        try {
            my $largest = 0;
            my $rset = $self->executeSQLStatement($sqlStatement);
            while ($rset->next()) {
                my $intValue = $rset->getInt($columnName);
                if ($intValue > $largest) {
                    $largest = $intValue;
                }
            }
            my $largestAsString = java::lang::Object::jstring($largest);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                $stringBuffer->append($self->{sqlStrings}->{SQL_STATEMENT_LABEL});
                $stringBuffer->append($sqlStatement);
                $stringBuffer->append($self->{LARGEST_INT_VALUE_IN_COLUMN});
                $stringBuffer->append($largestAsString);
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{METHOD_GET_LARGETS_INTEGER_IN_COLUMN});
            }
            return $largestAsString;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put(($self->{FAILED_SQL_STATEMENT} // 'null') . ($sqlStatement // 'null'), $self, $self->{METHOD_GET_LARGETS_INTEGER_IN_COLUMN}, $e);
            }
            return $self->{INVALID_RESULT};
            } else { die $jexception; }}
}


sub getColumn {
    my ($self, $columnName) = @_;
    return $self->SUPER::getColumn(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getColumn');
        my $column = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{SELECT});
        $stringBuffer->append($columnName);
        $stringBuffer->append($self->{sqlStrings}->{FROM});
        $stringBuffer->append($self->getTableName());
        my $sqlStatement = java::lang::Object::jstring($stringBuffer);
        try {
            my $rset = $self->executeSQLStatement($sqlStatement);
            while ($rset->next()) {
                my $field = java::lang::Object::jstring($rset->getObject($columnName));
                $column->add($field);
            }
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                $stringBuffer->append($self->{sqlStrings}->{SQL_STATEMENT_LABEL});
                $stringBuffer->append($sqlStatement);
                $stringBuffer->append($self->{sqlStrings}->{COLUMN_VALUE});
                $stringBuffer->append(java::lang::Object::jstring($column));
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{METHOD_GET_COLUMN});
            }
            return $column;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put(($self->{FAILED_SQL_STATEMENT} // 'null') . ($sqlStatement // 'null'), $self, $self->{METHOD_GET_COLUMN}, $e);
            }
            return $column;
            } else { die $jexception; }}
}


sub getColumnWhere {
    my ($self, $columnName, $key, $value) = @_;
    return $self->SUPER::getColumnWhere(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::getColumnWhere');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{SELECT});
        $stringBuffer->append($columnName);
        $stringBuffer->append($self->{sqlStrings}->{FROM});
        $stringBuffer->append($self->getTableName());
        $stringBuffer->append($self->{sqlStrings}->{WHERE});
        $stringBuffer->append($key);
        $stringBuffer->append($self->{sqlStrings}->{EQUAL_QUOTE});
        $stringBuffer->append($value);
        $stringBuffer->append($self->{sqlStrings}->{CLOSE_QUOTE});
        my $sqlStatement = java::lang::Object::jstring($stringBuffer);
        my $column = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $rset = undef;
        my $field = undef;
        try {
            $rset = $self->executeSQLStatement($sqlStatement);
            while ($rset->next()) {
                $field = java::lang::Object::jstring($rset->getObject($columnName));
                $column->add($field);
            }
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                $stringBuffer->append($self->{sqlStrings}->{SQL_STATEMENT_LABEL});
                $stringBuffer->append($sqlStatement);
                $stringBuffer->append($self->{sqlStrings}->{COLUMN_VALUE});
                $stringBuffer->append(java::lang::Object::jstring($column));
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{METHOD_GET_COLUMN_WHERE});
            }
            return $column;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put(($self->{FAILED_SQL_STATEMENT} // 'null') . ($sqlStatement // 'null'), $self, $self->{METHOD_GET_COLUMN_WHERE}, $e);
            }
            return $column;
            } else { die $jexception; }}
}

use java::lang::Object ();
# use java::sql::ResultSet ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::init::db::DbConnectionInfo ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::logic::communication::sql::AbSqlTable ();

1;

