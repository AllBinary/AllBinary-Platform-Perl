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

package org::allbinary::logic::communication::sql::AbSqlRow;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::communication::sql::AbSqlColumn';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{EQUAL_QUOTE} = "=\"";
    $self->{ESCAPE_QUOTES} = "\\\"";
    $self->{GET_ROW} = "Row Value: ";
    $self->{METHOD_GET_ROW} = "getRow()";
    $self->{METHOD_GET_ROWS} = "getRows()";
    $self->{METHOD_GET_ALL_ROWS} = "getAllRows()";
    $self->{METHOD_UPDATE_WHERE} = "updateWhere()";
    $self->{METHOD_GET_ROWS_WHERE_BETWEEN} = "getRowsWhereBetween()";
    $self->{METHOD_DELETE_WHERE} = "deleteWhere()";
    $self->{ROW_VALUE_LABEL} = "Row Value: ";
    $self->{ROW_VALUES_LABEL} = "Row Values: ";
    $self->{NO_RESULTS_IN_RESULT_SET} = "No Results in ResultSet";
    $self->{COLUMN_NAME_LABEL} = "columnName: ";
    $self->{INSERT_END} = "')";
}


sub new {
    my ($class, $databaseConnectionInfoInterface) = @_;
    my $self = $class->SUPER::new($databaseConnectionInfoInterface);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub getValue {
    my ($self, $value) = @_;
    return $self->SUPER::getValue(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getValue');
        if (($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($value)) {
            return $self->{stringUtil}->{EMPTY_STRING};
        } else {
            return $value;
        }
}


sub updateWhere_j3 {
    my ($self, $key, $value, $updatedKeyValuePairs) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{UPDATE});
        $stringBuffer->append($self->getTableName());
        $stringBuffer->append($self->{sqlStrings}->{SET});
        try {
            my $keyArray = $updatedKeyValuePairs->keySet()->toArray();
            my $size = scalar(@{$keyArray});
            for (my $i = 0; $i < $size; $i++) {
                my $columnName = java::lang::Object::jstring($keyArray->[$i]);
                $stringBuffer->append($self->{commonSeps}->{SPACE});
                $stringBuffer->append($columnName);
                $stringBuffer->append($self->{EQUAL_QUOTE});
                my $columnValue = $updatedKeyValuePairs->get($columnName);
                if (!defined($columnValue)) {
                    $columnValue = $self->{stringUtil}->{EMPTY_STRING};
                } else {
                    $columnValue = ($java::lang::Object::jloaded{'org::allbinary::logic::string::regex::replace::Replace'} // java::lang::Object::jload('org::allbinary::logic::string::regex::replace::Replace'))->new($self->{sqlStrings}->{CLOSE_QUOTE}, $self->{ESCAPE_QUOTES})->all($columnValue);
                }
                $stringBuffer->append($self->getValue($columnValue));
                $stringBuffer->append($self->{sqlStrings}->{CLOSE_QUOTE});
                if ($i < (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
                    $stringBuffer->append($self->{commonSeps}->{COMMA});
                }
            }
            $stringBuffer->append($self->{sqlStrings}->{WHERE});
            $stringBuffer->append($key);
            $stringBuffer->append($self->{sqlStrings}->{EQUAL_QUOTE});
            $stringBuffer->append($self->getValue($value));
            $stringBuffer->append($self->{sqlStrings}->{CLOSE_QUOTE});
            my $sqlStatement = java::lang::Object::jstring($stringBuffer);
            $self->executeSQLStatement($sqlStatement);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF(($self->{SUCCESS_SQL_STATEMENT} // 'null') . ($sqlStatement // 'null'), $self, $self->{METHOD_UPDATE_WHERE});
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put(($self->{FAILED_SQL_STATEMENT} // 'null') . ($stringBuffer // 'null'), $self, $self->{METHOD_UPDATE_WHERE}, $e);
            }
            } else { die $jexception; }}
}


# throws Exception
sub updateWhere_j2 {
    my ($self, $whereKeyValuePairs, $updatedKeyValuePairs) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{UPDATE});
        $stringBuffer->append($self->getTableName());
        $stringBuffer->append($self->{sqlStrings}->{SET});
        try {
            my $keyArray = $updatedKeyValuePairs->keySet()->toArray();
            my $size = scalar(@{$keyArray});
            for (my $i = 0; $i < $size; $i++) {
                my $columnName = java::lang::Object::jstring($keyArray->[$i]);
                $stringBuffer->append($self->{commonSeps}->{SPACE});
                $stringBuffer->append($columnName);
                $stringBuffer->append($self->{EQUAL_QUOTE});
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                    $self->{logUtil}->putF(($self->{COLUMN_NAME_LABEL} // 'null') . ($columnName // 'null'), $self, $self->{METHOD_UPDATE_WHERE});
                }
                my $columnValue = $updatedKeyValuePairs->get($columnName);
                if (!defined($columnValue)) {
                    $columnValue = $self->{stringUtil}->{EMPTY_STRING};
                } else {
                    $columnValue = ($java::lang::Object::jloaded{'org::allbinary::logic::string::regex::replace::Replace'} // java::lang::Object::jload('org::allbinary::logic::string::regex::replace::Replace'))->new($self->{sqlStrings}->{CLOSE_QUOTE}, $self->{ESCAPE_QUOTES})->all($columnValue);
                }
                $stringBuffer->append($self->getValue($columnValue));
                $stringBuffer->append($self->{sqlStrings}->{CLOSE_QUOTE});
                if ($i < (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
                    $stringBuffer->append($self->{commonSeps}->{COMMA});
                }
            }
            $stringBuffer->append($self->{sqlStrings}->{WHERE});
            my $set = $whereKeyValuePairs->keySet();
            my $keyArray2 = $set->toArray();
            my $size2 = scalar(@{$keyArray2});
            for (my $i = 0; $i < $size2; $i++) {
                my $key = $keyArray2->[$i];
                my $value = $whereKeyValuePairs->get($key);
                {;
                    $stringBuffer->append($key);
                    $stringBuffer->append($self->{sqlStrings}->{EQUAL_QUOTE});
                    $stringBuffer->append($self->getValue($value));
                    $stringBuffer->append($self->{sqlStrings}->{CLOSE_QUOTE});
                    if ($i < (((($size2 - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
                        $stringBuffer->append($self->{sqlStrings}->{AND});
                    }
                }
            }
            my $sqlStatement = java::lang::Object::jstring($stringBuffer);
            $self->executeSQLStatement($sqlStatement);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF(($self->{SUCCESS_SQL_STATEMENT} // 'null') . ($sqlStatement // 'null'), $self, $self->{METHOD_UPDATE_WHERE});
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put(($self->{FAILED_SQL_STATEMENT} // 'null') . ($stringBuffer // 'null'), $self, $self->{METHOD_UPDATE_WHERE}, $e);
            }
            die $e;
            } else { die $jexception; }}
}

sub updateWhere {
    my ($invocant, @arguments) = @_;
    return updateWhere_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return updateWhere_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::updateWhere(@arguments) if __PACKAGE__->can('SUPER::updateWhere');
    die "No method updateWhere takes " . scalar(@arguments) . " arguments";
}


sub deleteWhere_j2 {
    my ($self, $key, $value) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{DELETE});
        $stringBuffer->append($self->{sqlStrings}->{FROM});
        $stringBuffer->append($self->getTableName());
        $stringBuffer->append($self->{sqlStrings}->{WHERE});
        $stringBuffer->append($key);
        $stringBuffer->append($self->{sqlStrings}->{EQUAL_QUOTE});
        $stringBuffer->append($value);
        $stringBuffer->append($self->{sqlStrings}->{CLOSE_QUOTE});
        try {
            my $sqlStatement = java::lang::Object::jstring($stringBuffer);
            $self->executeSQLStatement($sqlStatement);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF(($self->{SUCCESS_SQL_STATEMENT} // 'null') . ($sqlStatement // 'null'), $self, $self->{METHOD_DELETE_WHERE});
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put(($self->{FAILED_SQL_STATEMENT} // 'null') . (java::lang::Object::jstring($stringBuffer) // 'null'), $self, $self->{METHOD_DELETE_WHERE}, $e);
            }
            } else { die $jexception; }}
}


sub deleteWhere_j1 {
    my ($self, $keysAndValues) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{DELETE});
        $stringBuffer->append($self->{sqlStrings}->{FROM});
        $stringBuffer->append($self->getTableName());
        $stringBuffer->append($self->{sqlStrings}->{WHERE});
        try {
            my $set = $keysAndValues->keySet();
            my $keyArray = $set->toArray();
            my $size = scalar(@{$keyArray});
            for (my $i = 0; $i < $size; $i++) {
                my $key = $keyArray->[$i];
                my $value = ("" . $keysAndValues->get($key));
                $stringBuffer->append($key);
                $stringBuffer->append($self->{sqlStrings}->{EQUAL_QUOTE});
                $stringBuffer->append($self->getValue($value));
                $stringBuffer->append($self->{sqlStrings}->{CLOSE_QUOTE});
                if ($i < (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
                    $stringBuffer->append($self->{sqlStrings}->{AND});
                }
            }
            my $sqlStatement = java::lang::Object::jstring($stringBuffer);
            $self->executeSQLStatement($sqlStatement);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF(($self->{SUCCESS_SQL_STATEMENT} // 'null') . ($sqlStatement // 'null'), $self, $self->{METHOD_DELETE_WHERE});
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put(($self->{FAILED_SQL_STATEMENT} // 'null') . (java::lang::Object::jstring($stringBuffer) // 'null'), $self, $self->{METHOD_DELETE_WHERE}, $e);
            }
            } else { die $jexception; }}
}

sub deleteWhere {
    my ($invocant, @arguments) = @_;
    return deleteWhere_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return deleteWhere_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::deleteWhere(@arguments) if __PACKAGE__->can('SUPER::deleteWhere');
    die "No method deleteWhere takes " . scalar(@arguments) . " arguments";
}


sub insert {
    my ($self, $values) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::insert');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{INSERT_INTO});
        $stringBuffer->append($self->getTableName());
        $stringBuffer->append($self->{sqlStrings}->{VALUES});
        try {
            for (my $i = 0; $i < (((($values->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $i++) {
                my $value = $self->getValue($values->get($i));
                $value = ($java::lang::Object::jloaded{'org::allbinary::logic::string::regex::replace::Replace'} // java::lang::Object::jload('org::allbinary::logic::string::regex::replace::Replace'))->new($self->{sqlStrings}->{ESCAPE}, $self->{sqlStrings}->{DOUBLE_ESCAPE})->all($value);
                $stringBuffer->append($value);
                $stringBuffer->append($self->{sqlStrings}->{SINGLE_QUOTE_COMMA_SEP});
            }
            my $value = $self->getValue($values->get((((($values->size() - 1) & 4294967295) ^ 2147483648) - 2147483648)));
            $value = ($java::lang::Object::jloaded{'org::allbinary::logic::string::regex::replace::Replace'} // java::lang::Object::jload('org::allbinary::logic::string::regex::replace::Replace'))->new($self->{sqlStrings}->{ESCAPE}, $self->{sqlStrings}->{DOUBLE_ESCAPE})->all($value);
            $stringBuffer->append($value);
            $stringBuffer->append($self->{INSERT_END});
            my $sqlStatement = java::lang::Object::jstring($stringBuffer);
            $self->executeSQLStatement($sqlStatement);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF(($self->{SUCCESS_SQL_STATEMENT} // 'null') . ($sqlStatement // 'null'), $self, $self->{INSERT});
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put(($self->{FAILED_SQL_STATEMENT} // 'null') . (java::lang::Object::jstring($stringBuffer) // 'null'), $self, java::lang::Object::jstatic('org::allbinary::logic::communication::sql::AbSqlRow', 'INSERT'), $e);
            }
            } else { die $jexception; }}
}


sub getRow {
    my ($self, $keysAndValues) = @_;
    return $self->SUPER::getRow(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getRow');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{SELECT_ALL_FROM});
        $stringBuffer->append($self->getTableName());
        $stringBuffer->append($self->{sqlStrings}->{WHERE});
        try {
            my $result = undef;
            my $set = $keysAndValues->keySet();
            my $keyArray = $set->toArray();
            my $size = scalar(@{$keyArray});
            for (my $index = 0; $index < $size; $index++) {
                my $key = $keyArray->[$index];
                my $value = ("" . $keysAndValues->get($key));
                $stringBuffer->append($key);
                $stringBuffer->append($self->{sqlStrings}->{EQUAL_QUOTE});
                $stringBuffer->append($self->getValue($value));
                $stringBuffer->append($self->{sqlStrings}->{CLOSE_QUOTE});
                if ($index < (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
                    $stringBuffer->append($self->{sqlStrings}->{AND});
                }
            }
            my $sqlStatement = java::lang::Object::jstring($stringBuffer);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF(($self->{sqlStrings}->{SQL_STATEMENT_LABEL} // 'null') . ($sqlStatement // 'null'), $self, $self->{METHOD_GET_ROW});
            }
            my $rset = $self->executeSQLStatement($sqlStatement);
            my $resultSetMetaData = $rset->getMetaData();
            while ($rset->next()) {
                $result = $self->{stdUtil}->createHashMap();
                my $columnCount = $resultSetMetaData->getColumnCount();
                for (my $index = 1; $index <= $columnCount; $index++) {
                    my $columnName = $resultSetMetaData->getColumnName($index);
                    my $field = $rset->getString($columnName);
                    $result->put($columnName, $field);
                }
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                    $self->{logUtil}->putF(($self->{ROW_VALUE_LABEL} // 'null') . (java::lang::Object::jstring($result) // 'null'), $self, $self->{METHOD_GET_ROW});
                }
                return $result;
            }
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->putF($self->{NO_RESULTS_IN_RESULT_SET}, $self, $self->{METHOD_GET_ROW});
            }
            return undef;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put(($self->{FAILED_SQL_STATEMENT} // 'null') . ($stringBuffer // 'null'), $self, $self->{METHOD_GET_ROW}, $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub getRows_j1 {
    my ($self, $keysAndValues) = @_;
        return $self->getRows($keysAndValues, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
}


sub getRows_j2 {
    my ($self, $keysAndValues, $more) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{SELECT_ALL_FROM});
        $stringBuffer->append($self->getTableName());
        $stringBuffer->append($self->{sqlStrings}->{WHERE});
        try {
            my $rows = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            my $set = $keysAndValues->keySet();
            my $keyArray = $set->toArray();
            my $size = scalar(@{$keyArray});
            for (my $index = 0; $index < $size; $index++) {
                my $key = $keyArray->[$index];
                my $value = ("" . $keysAndValues->get($key));
                $stringBuffer->append($key);
                $stringBuffer->append($self->{sqlStrings}->{EQUAL_QUOTE});
                $stringBuffer->append($self->getValue($value));
                $stringBuffer->append($self->{sqlStrings}->{CLOSE_QUOTE});
                if ($index < (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
                    $stringBuffer->append($self->{sqlStrings}->{AND});
                }
            }
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF(($self->{sqlStrings}->{SQL_STATEMENT_LABEL} // 'null') . ($stringBuffer // 'null'), $self, $self->{METHOD_GET_ROWS});
            }
            $stringBuffer->append($more);
            my $sqlStatement = java::lang::Object::jstring($stringBuffer);
            my $rset = $self->executeSQLStatement($sqlStatement);
            my $resultSetMetaData = $rset->getMetaData();
            while ($rset->next()) {
                my $result = $self->{stdUtil}->createHashMap();
                my $columnCount = $resultSetMetaData->getColumnCount();
                for (my $index = 1; $index <= $columnCount; $index++) {
                    my $columnName = $resultSetMetaData->getColumnName($index);
                    my $field = $rset->getString($columnName);
                    $result->put($columnName, $field);
                }
                my $resultAsString = java::lang::Object::jstring($result);
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                    $self->{logUtil}->putF(($self->{GET_ROW} // 'null') . ($resultAsString // 'null'), $self, $self->{METHOD_GET_ROWS});
                }
                $rows->add($result);
            }
            return $rows;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put(($self->{FAILED_SQL_STATEMENT} // 'null') . ($stringBuffer // 'null'), $self, $self->{METHOD_GET_ROWS}, $e);
            }
            return undef;
            } else { die $jexception; }}
}

sub getRows {
    my ($invocant, @arguments) = @_;
    return getRows_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return getRows_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::getRows(@arguments) if __PACKAGE__->can('SUPER::getRows');
    die "No method getRows takes " . scalar(@arguments) . " arguments";
}


sub getAllRows {
    my ($self) = @_;
    return $self->SUPER::getAllRows(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getAllRows');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{SELECT_ALL_FROM});
        $stringBuffer->append($self->getTableName());
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF(($self->{sqlStrings}->{SQL_STATEMENT_LABEL} // 'null') . ($stringBuffer // 'null'), $self, $self->{METHOD_GET_ALL_ROWS});
            }
            my $rows = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            my $sqlStatement = java::lang::Object::jstring($stringBuffer);
            my $rset = $self->executeSQLStatement($sqlStatement);
            my $resultSetMetaData = $rset->getMetaData();
            while ($rset->next()) {
                my $result = $self->{stdUtil}->createHashMap();
                my $columnCount = $resultSetMetaData->getColumnCount();
                for (my $index = 1; $index <= $columnCount; $index++) {
                    my $columnName = $resultSetMetaData->getColumnName($index);
                    my $field = $rset->getString($columnName);
                    $result->put($columnName, $field);
                }
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                    $self->{logUtil}->putF(($self->{ROW_VALUES_LABEL} // 'null') . (java::lang::Object::jstring($result) // 'null'), $self, $self->{METHOD_GET_ALL_ROWS});
                }
                $rows->add($result);
            }
            return $rows;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put(($self->{FAILED_SQL_STATEMENT} // 'null') . ($stringBuffer // 'null'), $self, $self->{METHOD_GET_ALL_ROWS}, $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub getRowsWhereBetween_j4 {
    my ($self, $whereKeyValuePairs, $betweenColumn, $smallest, $largest) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{SELECT_ALL_FROM});
        $stringBuffer->append($self->getTableName());
        try {
            my $rows = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $stringBuffer->append($self->{sqlStrings}->{WHERE});
            my $set = $whereKeyValuePairs->keySet();
            my $key = undef;
            my $value = undef;
            my $keyArray = $set->toArray();
            my $size = scalar(@{$keyArray});
            for (my $index = 0; $index < $size; $index++) {
                $key = $keyArray->[$index];
                $value = $whereKeyValuePairs->get($key);
                $stringBuffer->append($key);
                $stringBuffer->append($self->{sqlStrings}->{EQUAL_QUOTE});
                $stringBuffer->append($self->getValue($value));
                $stringBuffer->append($self->{sqlStrings}->{CLOSE_QUOTE});
                $stringBuffer->append($self->{sqlStrings}->{AND});
            }
            $stringBuffer->append($betweenColumn);
            $stringBuffer->append($self->{sqlStrings}->{MORE_THAN_QUOTE});
            $stringBuffer->append($smallest);
            $stringBuffer->append($self->{sqlStrings}->{CLOSE_QUOTE});
            $stringBuffer->append($self->{sqlStrings}->{AND});
            $stringBuffer->append($betweenColumn);
            $stringBuffer->append($self->{sqlStrings}->{LESS_THAN_QUOTE});
            $stringBuffer->append($largest);
            $stringBuffer->append($self->{sqlStrings}->{CLOSE_QUOTE});
            my $sqlStatement = java::lang::Object::jstring($stringBuffer);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF(($self->{sqlStrings}->{SQL_STATEMENT_LABEL} // 'null') . ($sqlStatement // 'null'), $self, $self->{METHOD_GET_ROWS_WHERE_BETWEEN});
            }
            my $rset = $self->executeSQLStatement($sqlStatement);
            my $resultSetMetaData = $rset->getMetaData();
            my $result = undef;
            my $columnNames = undef;
            my $columnCount = 0;
            my $columnName = undef;
            my $field = undef;
            while ($rset->next()) {
                $result = $self->{stdUtil}->createHashMap();
                $columnNames = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
                $columnCount = $resultSetMetaData->getColumnCount();
                for (my $index = 1; $index <= $columnCount; $index++) {
                    $columnName = $resultSetMetaData->getColumnName($index);
                    $field = $rset->getString($columnName);
                    $result->put($columnName, $field);
                }
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                    $self->{logUtil}->putF(($self->{ROW_VALUE_LABEL} // 'null') . (java::lang::Object::jstring($result) // 'null'), $self, $self->{METHOD_GET_ROWS_WHERE_BETWEEN});
                }
                $rows->add($result);
            }
            return $rows;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put(($self->{FAILED_SQL_STATEMENT} // 'null') . ($stringBuffer // 'null'), $self, $self->{METHOD_GET_ROWS_WHERE_BETWEEN}, $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub getRowsWhereBetween_j3 {
    my ($self, $betweenColumn, $smallest, $largest) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{SELECT_ALL_FROM});
        $stringBuffer->append($self->getTableName());
        try {
            my $rows = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $stringBuffer->append($self->{sqlStrings}->{WHERE});
            $stringBuffer->append($betweenColumn);
            $stringBuffer->append($self->{sqlStrings}->{MORE_THAN_QUOTE});
            $stringBuffer->append($smallest);
            $stringBuffer->append($self->{sqlStrings}->{CLOSE_QUOTE});
            $stringBuffer->append($self->{sqlStrings}->{AND});
            $stringBuffer->append($betweenColumn);
            $stringBuffer->append($self->{sqlStrings}->{LESS_THAN_QUOTE});
            $stringBuffer->append($largest);
            $stringBuffer->append($self->{sqlStrings}->{CLOSE_QUOTE});
            my $sqlStatement = java::lang::Object::jstring($stringBuffer);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF(($self->{sqlStrings}->{SQL_STATEMENT_LABEL} // 'null') . ($sqlStatement // 'null'), $self, $self->{METHOD_GET_ROWS_WHERE_BETWEEN});
            }
            my $rset = $self->executeSQLStatement($sqlStatement);
            my $resultSetMetaData = $rset->getMetaData();
            my $columnName = undef;
            my $field = undef;
            my $result = undef;
            my $columnNames = undef;
            my $columnCount = 0;
            while ($rset->next()) {
                $result = $self->{stdUtil}->createHashMap();
                $columnNames = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
                $columnCount = $resultSetMetaData->getColumnCount();
                for (my $index = 1; $index <= $columnCount; $index++) {
                    $columnName = $resultSetMetaData->getColumnName($index);
                    $field = $rset->getString($columnName);
                    $result->put($columnName, $field);
                }
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                    $self->{logUtil}->putF(($self->{ROW_VALUE_LABEL} // 'null') . (java::lang::Object::jstring($result) // 'null'), $self, $self->{METHOD_GET_ROWS_WHERE_BETWEEN});
                }
                $rows->add($result);
            }
            return $rows;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put(($self->{FAILED_SQL_STATEMENT} // 'null') . ($stringBuffer // 'null'), $self, $self->{METHOD_GET_ROWS_WHERE_BETWEEN}, $e);
            }
            return undef;
            } else { die $jexception; }}
}

sub getRowsWhereBetween {
    my ($invocant, @arguments) = @_;
    return getRowsWhereBetween_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return getRowsWhereBetween_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::getRowsWhereBetween(@arguments) if __PACKAGE__->can('SUPER::getRowsWhereBetween');
    die "No method getRowsWhereBetween takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
# use java::sql::ResultSet ();
# use java::sql::ResultSetMetaData ();
use java::util::HashMap ();
use java::util::Set ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::init::db::DbConnectionInfo ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::logic::string::regex::replace::Replace ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::logic::communication::sql::AbSqlColumn ();

1;

