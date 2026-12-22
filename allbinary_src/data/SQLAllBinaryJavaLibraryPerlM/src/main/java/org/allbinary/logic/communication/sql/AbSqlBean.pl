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

package org::allbinary::logic::communication::sql::AbSqlBean;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::communication::sql::AbSqlRow';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{METHOD_GET_FIELD} = "getField";
    $self->{METHOD_IS_SUBSET_OF_ENTRY} = "isSubsetOfEntry";
}


sub new {
    my ($class, $databaseConnectionInfoInterface) = @_;
    my $self = $class->SUPER::new($databaseConnectionInfoInterface);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub getField_j3 {
    my ($self, $key, $value, $requestedField) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{SELECT});
        $stringBuffer->append($requestedField);
        $stringBuffer->append($self->{sqlStrings}->{FROM});
        $stringBuffer->append($self->getTableName());
        $stringBuffer->append($self->{sqlStrings}->{WHERE});
        $stringBuffer->append($key);
        $stringBuffer->append($self->{sqlStrings}->{EQUAL_QUOTE});
        $stringBuffer->append($value);
        $stringBuffer->append($self->{sqlStrings}->{CLOSE_QUOTE});
        my $sqlStatement = java::lang::Object::jstring($stringBuffer);
        try {
            my $field = $self->{stringUtil}->{EMPTY_STRING};
            my $rset = $self->executeSQLStatement($sqlStatement);
            while ($rset->next()) {
                $field = $rset->getString($requestedField);
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                    $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                    $stringBuffer->append($self->{sqlStrings}->{SQL_STATEMENT_LABEL});
                    $stringBuffer->append($sqlStatement);
                    $stringBuffer->append($self->{sqlStrings}->{FIELD_VALUE});
                    $stringBuffer->append($field);
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{METHOD_GET_FIELD});
                }
                return $field;
            }
            return undef;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put(($self->{FAILED_SQL_STATEMENT} // 'null') . ($sqlStatement // 'null'), $self, $self->{METHOD_GET_FIELD}, $e);
            }
            return ($self->{FAILED_SQL_STATEMENT} // 'null') . ($sqlStatement // 'null');
            } else { die $jexception; }}
}


sub getField_j2 {
    my ($self, $keysAndValues, $requestedField) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{SELECT});
        $stringBuffer->append($requestedField);
        $stringBuffer->append($self->{sqlStrings}->{FROM});
        $stringBuffer->append($self->getTableName());
        $stringBuffer->append($self->{sqlStrings}->{WHERE});
        try {
            my $field = $self->{stringUtil}->{EMPTY_STRING};
            my $set = $keysAndValues->keySet();
            my $keyArray = $set->toArray();
            my $size = scalar(@{$keyArray});
            my $key = undef;
            my $value = undef;
            for (my $i = 0; $i < $size; $i++) {
                $key = $keyArray->[$i];
                $value = ("" . $keysAndValues->get($key));
                $stringBuffer->append($key);
                $stringBuffer->append($self->{sqlStrings}->{EQUAL_QUOTE});
                $stringBuffer->append($value);
                $stringBuffer->append($self->{sqlStrings}->{CLOSE_QUOTE});
                if ($i < (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
                    $stringBuffer->append($self->{sqlStrings}->{AND});
                }
            }
            my $sqlStatement = java::lang::Object::jstring($stringBuffer);
            my $rset = $self->executeSQLStatement($sqlStatement);
            while ($rset->next()) {
                $field = $rset->getString($requestedField);
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                    $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                    $stringBuffer->append($self->{sqlStrings}->{SQL_STATEMENT_LABEL});
                    $stringBuffer->append($sqlStatement);
                    $stringBuffer->append($self->{sqlStrings}->{FIELD_VALUE});
                    $stringBuffer->append($field);
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{METHOD_GET_FIELD});
                }
                return $field;
            }
            return undef;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $sqlStatement = java::lang::Object::jstring($stringBuffer);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put(($self->{FAILED_SQL_STATEMENT} // 'null') . ($sqlStatement // 'null'), $self, $self->{METHOD_GET_FIELD}, $e);
            }
            return ($self->{FAILED_SQL_STATEMENT} // 'null') . ($sqlStatement // 'null');
            } else { die $jexception; }}
}

sub getField {
    my ($invocant, @arguments) = @_;
    return getField_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return getField_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::getField(@arguments) if __PACKAGE__->can('SUPER::getField');
    die "No method getField takes " . scalar(@arguments) . " arguments";
}


sub isSubsetOfEntry {
    my ($self, $key, $value, $columnsAndValues) = @_;
    return $self->SUPER::isSubsetOfEntry(@_[1..$#_]) if (@_ != 4) && __PACKAGE__->can('SUPER::isSubsetOfEntry');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{SELECT});
        try {
            my $keyArray = $columnsAndValues->keySet()->toArray();
            my $size = scalar(@{$keyArray});
            $stringBuffer->append($self->{commonSeps}->{SPACE});
            $stringBuffer->append($key);
            for (my $i = 0; $i < $size; $i++) {
                $stringBuffer->append($self->{commonSeps}->{SPACE});
                $stringBuffer->append(java::lang::Object::jstring($keyArray->[$i]));
            }
            $stringBuffer->append($self->{sqlStrings}->{FROM});
            $stringBuffer->append($self->getTableName());
            $stringBuffer->append($self->{sqlStrings}->{WHERE});
            $stringBuffer->append($key);
            $stringBuffer->append($self->{sqlStrings}->{EQUAL_QUOTE});
            $stringBuffer->append($value);
            $stringBuffer->append($self->{sqlStrings}->{CLOSE_QUOTE});
            my $sqlStatement = java::lang::Object::jstring($stringBuffer);
            my $rset = $self->executeSQLStatement($sqlStatement);
            my $columnName = undef;
            my $field = undef;
            while ($rset->next()) {
                my $keyArray2 = $columnsAndValues->keySet()->toArray();
                my $size2 = scalar(@{$keyArray2});
                for (my $i = 0; $i < $size2; $i++) {
                    $columnName = java::lang::Object::jstring($keyArray2->[$i]);
                    $field = java::lang::Object::jstring($rset->getObject($columnName));
                    if (($field cmp $columnsAndValues->get($columnName)) != 0) {
                        return ($org::allbinary::globals::GLOBALS2::NOTASUBSET // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'NOTASUBSET'));
                    }
                }
            }
            if ($rset->getRow() != 1) {
                return ($org::allbinary::globals::GLOBALS2::NOTASUBSET // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'NOTASUBSET'));
            } else {
                return ($org::allbinary::globals::GLOBALS2::ISASUBSET // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'ISASUBSET'));
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $sqlStatement = java::lang::Object::jstring($stringBuffer);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put(($self->{FAILED_SQL_STATEMENT} // 'null') . ($sqlStatement // 'null'), $self, $self->{METHOD_IS_SUBSET_OF_ENTRY}, $e);
            }
            return ($self->{FAILED_SQL_STATEMENT} // 'null') . ($sqlStatement // 'null');
            } else { die $jexception; }}
}

use java::lang::Object ();
# use java::sql::ResultSet ();
use java::util::HashMap ();
use java::util::Set ();
# lazy: use org::allbinary::business::init::db::DbConnectionInfo ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::globals::GLOBALS2 ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::logic::communication::sql::AbSqlRow ();

1;

