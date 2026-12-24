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

package org::allbinary::logic::communication::sql::AbSqlBasic;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use Time::HiRes ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{sqlConnectionPool} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::sql::connection::pool::SqlConnectionPool'} // java::lang::Object::jload('org::allbinary::logic::communication::sql::connection::pool::SqlConnectionPool'))->getInstance();
    $self->{databaseConnectionInfoInterface} = undef unless exists $self->{databaseConnectionInfoInterface};
    $self->{connectAttemptCounter} = 0 unless exists $self->{connectAttemptCounter};
    $self->{conn} = undef unless exists $self->{conn};
    $self->{stringUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{commonSeps} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
    $self->{stdUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance();
    $self->{sqlTypeStrings} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::sql::SqlTypeStrings'} // java::lang::Object::jload('org::allbinary::logic::communication::sql::SqlTypeStrings'))->getInstance();
    $self->{sqlStrings} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::sql::SqlStrings'} // java::lang::Object::jload('org::allbinary::logic::communication::sql::SqlStrings'))->getInstance();
    $self->{INSERT} = "insert";
    $self->{UPDATE} = "update";
    $self->{FAILED_SQL_STATEMENT} = "Failed\nSQL Statement: ";
    $self->{SUCCESS_SQL_STATEMENT} = "Success\nSQL Statement: ";
    $self->{METHOD_EXECUTED_SQL_STATEMENT} = "executedSQLStatement";
    $self->{METHOD_CREATE} = "create";
    $self->{DATABASE_CREATED_LABEL} = "Database Created: ";
    $self->{DATABASE_CREATION_FAILED_LABEL} = "Database Creation Failed: ";
    $self->{SQL_CONNECTION_FAILED} = "SQL Connection Failed";
    $self->{SQL_CONNECTION_RETRYING} = "SQL Connection Retrying";
    $self->{SQL_CONNECTION_RETRY} = "SQL Connection Retry";
    $self->{METHOD_CREATE_CONNECTION} = "createConnection()";
    $self->{METHOD_INITIALIZE} = "initialize";
    $self->{LOAD_JDBC_DRIVER_FAILED_LABEL} = "Load JDBC Driver Failed: ";
}


sub new {
    my ($class, $databaseConnectionInfoInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{databaseConnectionInfoInterface} = $databaseConnectionInfoInterface;
        $self->{connectAttemptCounter} = 0;
        $self->{conn} = undef;
    return $self;
}


# throws SQLException
sub executeSQLStatement {
    my ($self, $statement) = @_;
        try {
            $self->initialize();
            my $stmt = $self->{conn}->createStatement();
            $stmt->execute($statement);
            my $rset = $stmt->getResultSet();
            $stmt->close();
            my $tempConnection = $self->{conn};
            $self->{conn} = undef;
            $self->{sqlConnectionPool}->add($self->getDatabaseConnectionInfoInterface()->getUrl(), $tempConnection);
            return $rset;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::sql::SQLException')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put(($self->{FAILED_SQL_STATEMENT} // 'null') . ($statement // 'null'), $self, $self->{METHOD_EXECUTED_SQL_STATEMENT}, $e);
            }
            $self->{conn}->close();
            $self->{conn} = undef;
            die $e;
            } else { die $jexception; }}
}


sub create {
    my ($self, $databaseName) = @_;
        try {
            $self->executeSQLStatement(($self->{sqlStrings}->{CREATE_DATABASE} // 'null') . ($databaseName // 'null'));
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->putF(($self->{DATABASE_CREATED_LABEL} // 'null') . ($databaseName // 'null'), $self, $self->{METHOD_CREATE});
            }
            return ($databaseName // 'null') . ($self->{sqlStrings}->{CREATE_RETURN} // 'null');
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put(($self->{DATABASE_CREATION_FAILED_LABEL} // 'null') . ($databaseName // 'null'), $self, $self->{METHOD_CREATE}, $e);
            }
            return ($self->{DATABASE_CREATION_FAILED_LABEL} // 'null') . ($databaseName // 'null');
            } else { die $jexception; }}
}


sub createConnection {
    my ($self) = @_;
        try {
            $self->{conn} = $self->{sqlConnectionPool}->get($self->getDatabaseConnectionInfoInterface()->getUrl());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::sql::SQLException')) { my $se = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put($self->{SQL_CONNECTION_RETRYING}, $self, $self->{METHOD_CREATE_CONNECTION}, $se);
            }
            try {
                'java::lang::Thread'->currentThread()->sleep(2000);
                if ($self->{connectAttemptCounter} < 10) {
                    (++$self->{connectAttemptCounter} > 2147483647 && ($self->{connectAttemptCounter} = -2147483648));
                    $self->initialize();
                }
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                    $self->{logUtil}->put(($self->{SQL_CONNECTION_RETRY} // 'null') . (java::lang::Object::jmessage($se) // 'null'), $self, $self->{METHOD_CREATE_CONNECTION}, $e);
                }
                } else { die $jexception; }
        }
            } else { die $jexception; }}
}


sub initialize {
    my ($self) = @_;
        try {
            {;
                try {
                    my $loader = 'java::lang::Thread'->currentThread()->getContextClassLoader();
                    my $jdbcDriverClass = $loader->loadClass($self->getDatabaseConnectionInfoInterface()->getJdbcDriver());
                    $jdbcDriverClass->newInstance();
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                        $self->{logUtil}->put(($self->{LOAD_JDBC_DRIVER_FAILED_LABEL} // 'null') . ($self->getDatabaseConnectionInfoInterface()->getJdbcDriver() // 'null'), $self, $self->{METHOD_INITIALIZE}, $e);
                    }
                    } else { die $jexception; }
            }
            }
            $self->createConnection();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $se = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGERROR})) {
                $self->{logUtil}->put($self->{SQL_CONNECTION_FAILED}, $self, $self->{METHOD_INITIALIZE}, $se);
            }
            } else { die $jexception; }}
}


sub getDatabaseConnectionInfoInterface {
    my ($self) = @_;
        return $self->{databaseConnectionInfoInterface};
}


sub setDatabaseConnectionInfoInterface {
    my ($self, $databaseConnectionInfoInterface) = @_;
        $self->{databaseConnectionInfoInterface} = $databaseConnectionInfoInterface;
}

use java::lang::Object ();
# use java::sql::Connection ();
# use java::sql::ResultSet ();
# use java::sql::SQLException ();
# use java::sql::Statement ();
# lazy: use org::allbinary::business::init::db::DatabaseConnectionInfoInterface ();
# lazy: use org::allbinary::business::init::db::DbConnectionInfo ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::sql::connection::pool::SqlConnectionPool ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::logic::communication::sql::SqlTypeStrings ();
# lazy: use org::allbinary::logic::communication::sql::SqlStrings ();
use java::lang::Thread ();

1;

