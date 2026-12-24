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

package org::allbinary::business::init::InitSql;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
    $self->{commonSeps} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
    $self->{sqlTypeStrings} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::sql::SqlTypeStrings'} // java::lang::Object::jload('org::allbinary::logic::communication::sql::SqlTypeStrings'))->getInstance();
    $self->{sqlStrings} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::sql::SqlStrings'} // java::lang::Object::jload('org::allbinary::logic::communication::sql::SqlStrings'))->getInstance();
    $self->{stdUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance();
    $self->{INSERT} = "insert";
    $self->{UPDATE} = "update";
    $self->{databaseConnectionInfoInterface} = undef unless exists $self->{databaseConnectionInfoInterface};
    $self->{userid} = undef unless exists $self->{userid};
    $self->{password} = undef unless exists $self->{password};
    $self->{tableName} = undef unless exists $self->{tableName};
    $self->{conn} = undef unless exists $self->{conn};
    $self->{useridAndPassword} = 0 unless exists $self->{useridAndPassword};
    $self->{SUCCESS_SQL_STATEMENT} = "Success\nSQL Statement: ";
    $self->{FAILED_SQL_STATEMENT} = "Failed\nSQL Statement: ";
    $self->{INIT_SQL} = "InitSql";
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{EQUAL_QUOTE} = "=\"";
    $self->{METHOD_GET_ROW} = "getRow()";
    $self->{METHOD_UPDATE_WHERE} = "updateWhere()";
    $self->{ROW_VALUE_LABEL} = "Row Value: ";
    $self->{NO_RESULTS_IN_RESULT_SET} = "No Results in ResultSet";
    $self->{INSERT_END} = "')";
}


sub new {
    my ($class, $databaseConnectionInfoInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->setDatabaseConnectionInfoInterface($databaseConnectionInfoInterface);
    return $self;
}


sub setTable {
    my ($self, $tableName) = @_;
        $self->{tableName} = $tableName;
}


sub setDatabaseConnectionInfoInterface {
    my ($self, $databaseConnectionInfoInterface) = @_;
        $self->{databaseConnectionInfoInterface} = $databaseConnectionInfoInterface;
}


sub createTable {
    my ($self, $tableData) = @_;
        try {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append("Creating Table: ");
            $stringBuffer->append($tableData);
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring($stringBuffer), $self->{INIT_SQL}, "createTable()");
            $self->executeSQLStatement($tableData);
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($self->{commonStrings}->{EXCEPTION}, $self->{INIT_SQL}, "createTable()", $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub dropTable {
    my ($self) = @_;
        my $sqlStatement = ($self->{sqlStrings}->{DROP_TABLE} // 'null') . ($self->{tableName} // 'null');
        try {
            $self->executeSQLStatement($sqlStatement);
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($self->{commonStrings}->{EXCEPTION}, $self->{INIT_SQL}, "dropTables()", $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub getRow {
    my ($self, $keysAndValues) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{SELECT_ALL_FROM});
        $stringBuffer->append($self->{tableName});
        $stringBuffer->append($self->{sqlStrings}->{WHERE});
        try {
            my $result = undef;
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
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(($self->{sqlStrings}->{SQL_STATEMENT_LABEL} // 'null') . ($sqlStatement // 'null'), $self->{INIT_SQL}, $self->{METHOD_GET_ROW});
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
                    ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(($self->{ROW_VALUE_LABEL} // 'null') . (java::lang::Object::jstring($result) // 'null'), $self->{INIT_SQL}, $self->{METHOD_GET_ROW});
                }
                return $result;
            }
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put($self->{NO_RESULTS_IN_RESULT_SET}, $self->{INIT_SQL}, $self->{METHOD_GET_ROW});
            }
            return undef;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE(($self->{FAILED_SQL_STATEMENT} // 'null') . ($stringBuffer // 'null'), $self->{INIT_SQL}, $self->{METHOD_GET_ROW}, $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub updateWhere {
    my ($self, $key, $value, $updatedKeyValuePairs) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{UPDATE});
        $stringBuffer->append($self->{tableName});
        $stringBuffer->append($self->{sqlStrings}->{SET});
        try {
            my $columnArray = $updatedKeyValuePairs->keySet()->toArray();
            my $size = scalar(@{$columnArray});
            for (my $i = 0; $i < $size; $i++) {
                my $columnName = java::lang::Object::jstring($columnArray->[$i]);
                $stringBuffer->append($self->{commonSeps}->{SPACE});
                $stringBuffer->append($columnName);
                $stringBuffer->append($self->{EQUAL_QUOTE});
                my $columnValue = $updatedKeyValuePairs->get($columnName);
                if (!defined($columnValue)) {
                    $columnValue = $self->{stringUtil}->{EMPTY_STRING};
                } else {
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
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(($self->{SUCCESS_SQL_STATEMENT} // 'null') . ($sqlStatement // 'null'), $self->{INIT_SQL}, $self->{METHOD_UPDATE_WHERE});
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE(($self->{FAILED_SQL_STATEMENT} // 'null') . ($stringBuffer // 'null'), $self->{INIT_SQL}, $self->{METHOD_UPDATE_WHERE}, $e);
            }
            } else { die $jexception; }}
}


sub insert {
    my ($self, $values) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{sqlStrings}->{INSERT_INTO});
        $stringBuffer->append($self->{tableName});
        $stringBuffer->append($self->{sqlStrings}->{VALUES});
        try {
            my $size = $values->size();
            for (my $i = 0; $i < (((($size - 1) & 4294967295) ^ 2147483648) - 2147483648); $i++) {
                my $value = $self->getValue($values->get($i));
                $stringBuffer->append($value);
                $stringBuffer->append($self->{sqlStrings}->{SINGLE_QUOTE_COMMA_SEP});
            }
            my $value = $self->getValue($values->get((((($values->size() - 1) & 4294967295) ^ 2147483648) - 2147483648)));
            $stringBuffer->append($value);
            $stringBuffer->append($self->{INSERT_END});
            my $sqlStatement = java::lang::Object::jstring($stringBuffer);
            $self->executeSQLStatement($sqlStatement);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(($self->{SUCCESS_SQL_STATEMENT} // 'null') . ($sqlStatement // 'null'), $self->{INIT_SQL}, $self->{INSERT});
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE(($self->{FAILED_SQL_STATEMENT} // 'null') . (java::lang::Object::jstring($stringBuffer) // 'null'), $self->{INIT_SQL}, $self->{INSERT}, $e);
            }
            } else { die $jexception; }}
}


sub getValue {
    my ($self, $value) = @_;
        if (($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($value)) {
            return $self->{stringUtil}->{EMPTY_STRING};
        } else {
            return $value;
        }
}


# throws Exception, SQLException
sub executeSQLStatement {
    my ($self, $statement) = @_;
        try {
            if (!defined($self->{conn})) {
                $self->initialize();
            }
            my $stmt = $self->{conn}->createStatement();
            $stmt->execute($statement);
            my $rset = $stmt->getResultSet();
            $stmt->close();
            return $rset;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::sql::SQLException')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($self->{commonStrings}->{EXCEPTION}, $self->{INIT_SQL}, "executeSQLStatement()", $e);
            }
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($self->{commonStrings}->{EXCEPTION}, $self->{INIT_SQL}, "executeSQLStatement()", $e);
            }
            die $e;
            } else { die $jexception; }}
}


# throws SQLException
sub createConnection {
    my ($self) = @_;
        try {
            if ($self->{useridAndPassword} == 1) {
                $self->{conn} = 'java::sql::DriverManager'->getConnection($self->{databaseConnectionInfoInterface}->getUrl(), $self->{userid}, $self->{password});
            } else {
                $self->{conn} = 'java::sql::DriverManager'->getConnection($self->{databaseConnectionInfoInterface}->getUrl());
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::sql::SQLException')) { my $se = $jexception;
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($self->{commonStrings}->{EXCEPTION}, $self->{INIT_SQL}, "createConnection()", $se);
            die $se;
            } else { die $jexception; }}
}


# throws Exception
sub initialize {
    my ($self) = @_;
        try {
            try {
                my $jdbcDriver = $self->{databaseConnectionInfoInterface}->getJdbcDriver();
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->put(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("Loading DbConnnectionInfo: ")->append(ref($self->{databaseConnectionInfoInterface}))->append(" Driver: ")->append($jdbcDriver)), $self->{INIT_SQL}, "initialize()");
                do { my $jclass = ($jdbcDriver) =~ s/\./::/gr; eval "require $jclass; 1" or die "ClassNotFoundException: $jclass\n"; $jclass }->newInstance();
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                    ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE("LoadDriver Failed: " . ($self->{databaseConnectionInfoInterface}->getJdbcDriver() // 'null'), $self->{INIT_SQL}, "initialize()", $e);
                }
                die $e;
                } else { die $jexception; }
        }
            if (!defined($self->{userid}) && !defined($self->{password})) {
                $self->{useridAndPassword} = 1;
            }
            $self->createConnection();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $se = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE($self->{commonStrings}->{EXCEPTION}, $self->{INIT_SQL}, "initialize()", $se);
            }
            die $se;
            } else { die $jexception; }}
}


sub getDatabaseConnectionInfoInterface {
    my ($self) = @_;
        return $self->{databaseConnectionInfoInterface};
}

use java::lang::Object ();
# use java::sql::Connection ();
# use java::sql::DriverManager ();
# use java::sql::ResultSet ();
# use java::sql::ResultSetMetaData ();
# use java::sql::SQLException ();
# use java::sql::Statement ();
use java::util::HashMap ();
use java::util::Set ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::init::db::DatabaseConnectionInfoInterface ();
# lazy: use org::allbinary::business::init::db::DbConnectionInfo ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::communication::sql::SqlStrings ();
# lazy: use org::allbinary::logic::communication::sql::SqlTypeStrings ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

