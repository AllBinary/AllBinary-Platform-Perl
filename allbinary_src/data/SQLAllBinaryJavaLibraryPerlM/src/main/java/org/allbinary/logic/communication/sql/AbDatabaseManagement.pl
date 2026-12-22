# 
# To change this license header, choose License Headers in Project Properties. 
# To change this template file, choose Tools | Templates 
# and open the template in the editor.  
# Generated Code Do Not Modify

package org::allbinary::logic::communication::sql::AbDatabaseManagement;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::communication::sql::AbSqlBean';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{sqlCommandLog} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
    $self->{GRANT_ALL} = "GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, INDEX, ALTER ON ";
    $self->{DOT_STAR} = ".*";
    $self->{TO} = " TO ";
    $self->{AT_LOCALHOST} = "\@localhost";
    $self->{IDENTIFIED_BY} = " IDENTIFIED BY '";
    $self->{WITH_GRANT_OPTION} = "' WITH GRANT OPTION";
    $self->{FAILED} = "Failed";
    $self->{GET_HOST_NAME} = "getHostName()";
    $self->{METHOD_ADD_USER} = "addUser()";
    $self->{METHOD_ADD_USERS} = "addUsers()";
    $self->{METHOD_ADD_DB} = "addDb()";
    $self->{METHOD_ADD_DATABASES} = "addDatabases()";
    $self->{METHOD_ADD_TABLES} = "addTables()";
    $self->{UNABLE_TO_CREATE_USER} = "Unable to Create User: ";
    $self->{UNABLE_TO_CREATE_DATABASE} = "Unable to Create Database: ";
    $self->{UNABLE_TO_CREATE_TABLES} = "Unable to Create Tables";
    $self->{ADD_TABLES_RESULTS_LABEL} = "Add Table Results: ";
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of AbDatabaseManagement takes " . scalar(@arguments) . " arguments";
}

sub _new1 {
    my ($class, @arguments) = @_;
    return _new1_1($class, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::business::init::db::DatabaseConnectionInfoInterface'));
    return _new1_2($class, @arguments);
}


sub _new1_1 {
    my ($class, $databaseConnectionInfoInterface) = @_;
    my $self = $class->SUPER::new($databaseConnectionInfoInterface);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub _new1_2 {
    my ($class, $connectionInfo) = @_;
    my $self = $class->SUPER::new($connectionInfo);
    _init_fields($self);
        # super(...) made $self above
    return $self;
}


sub getHostName {
    my ($self) = @_;
    return $self->SUPER::getHostName(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHostName');
        try {
            my $addr = 'java::net::InetAddress'->getLocalHost();
            return $addr->getHostName();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put($self->{FAILED}, $self, $self->{GET_HOST_NAME}, $e);
            return undef;
            } else { die $jexception; }}
}


# throws Exception
sub addDbUser_j4 {
    my ($self, $hostName, $db, $userName, $password) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{GRANT_ALL});
        $stringBuffer->append($db);
        $stringBuffer->append($self->{DOT_STAR});
        $stringBuffer->append($self->{TO});
        $stringBuffer->append($userName);
        $stringBuffer->append($hostName);
        $stringBuffer->append($self->{IDENTIFIED_BY});
        $stringBuffer->append($password);
        $stringBuffer->append($self->{WITH_GRANT_OPTION});
        my $sqlStatement = java::lang::Object::jstring($stringBuffer);
        $self->{sqlCommandLog}->append($sqlStatement);
        $self->{sqlCommandLog}->append($self->{commonSeps}->{NEW_LINE});
        $self->SUPER::executeSQLStatement($sqlStatement);
        return 1;
}


sub addDbUser_j3 {
    my ($self, $db, $userName, $password) = @_;
        try {
            $self->addDbUser($self->{AT_LOCALHOST}, $db, $userName, $password);
            my $hostName = $self->getHostName();
            if (defined($hostName)) {
                $self->addDbUser($hostName, $db, $userName, $password);
            }
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put(($self->{UNABLE_TO_CREATE_USER} // 'null') . ($userName // 'null'), $self, $self->{METHOD_ADD_USER}, $e);
            return 0;
            } else { die $jexception; }}
}

sub addDbUser {
    my ($invocant, @arguments) = @_;
    return addDbUser_j4($invocant, @arguments) if scalar(@arguments) == 4;
    return addDbUser_j3($invocant, @arguments) if scalar(@arguments) == 3;
    return $invocant->SUPER::addDbUser(@arguments) if __PACKAGE__->can('SUPER::addDbUser');
    die "No method addDbUser takes " . scalar(@arguments) . " arguments";
}


sub addDb {
    my ($self, $db) = @_;
    return $self->SUPER::addDb(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addDb');
        try {
            my $sqlStatement = ($self->{sqlStrings}->{CREATE_DATABASE} // 'null') . ($db // 'null');
            $self->{sqlCommandLog}->append($sqlStatement);
            $self->{sqlCommandLog}->append($self->{commonSeps}->{NEW_LINE});
            $self->SUPER::executeSQLStatement($sqlStatement);
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            $self->{logUtil}->put(($self->{UNABLE_TO_CREATE_DATABASE} // 'null') . ($db // 'null'), $self, $self->{METHOD_ADD_DB}, $e);
            return 0;
            } else { die $jexception; }}
}

use java::lang::Object ();
# use java::net::InetAddress ();
# lazy: use org::allbinary::business::init::db::DatabaseConnectionInfoInterface ();
# lazy: use org::allbinary::business::init::db::DbConnectionInfo ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::logic::communication::sql::AbSqlBean ();

1;

