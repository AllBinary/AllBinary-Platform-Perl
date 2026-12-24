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

package org::allbinary::logic::communication::sql::connection::pool::SqlConnectionPool;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::communication::sql::connection::pool::SqlConnectionPool'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{stdUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance();
    $self->{connectionHashMap} = undef;
    $self->{FIRST_NEW_CONNECTION_CREATED} = "First New Connection Created: ";
    $self->{FIRST} = "First ";
    $self->{NEW_CONNECTION_FOR} = "New Connection For ";
    $self->{CREATED} = " Created";
    $self->{NUMBER_OF_SQL_CONNECTIONS_FOR} = "Number Of Sql Connections for: ";
    $self->{NUMBER_OF_SQL_CONNECTION_VECTORS} = "Number Of Sql Connection Vectors: ";
    $self->{IS} = " is ";
    $self->{CONNECTION_ALLREADY_CLOSED} = "Connection AllReady Closed";
    $self->{METHOD_GET} = "get()";
    $self->{METHOD_ADD} = "add()";
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::logic::communication::sql::connection::pool::SqlConnectionPool::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws SQLException
sub get {
    my ($self, $url) = @_;
        if (!defined($self->{connectionHashMap})) {
            $self->{connectionHashMap} = $self->{stdUtil}->createHashMap();
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGPOOL})) {
                $self->{logUtil}->putF(($self->{FIRST_NEW_CONNECTION_CREATED} // 'null') . ($url // 'null'), $self, $self->{METHOD_GET});
            }
            return 'java::sql::DriverManager'->getConnection($url);
        } else {
            my $connectionVector = $self->{connectionHashMap}->get($url);
            if (!defined($connectionVector)) {
                $connectionVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGPOOL})) {
                    my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                    $stringBuffer->append($self->{FIRST});
                    $stringBuffer->append($self->{NEW_CONNECTION_FOR});
                    $stringBuffer->append($url);
                    $stringBuffer->append($self->{CREATED});
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{METHOD_GET});
                }
                return 'java::sql::DriverManager'->getConnection($url);
            } elsif ($connectionVector->size() == 0) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGPOOL})) {
                    $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{NEW_CONNECTION_FOR})->append($url)->append($self->{CREATED})), $self, $self->{METHOD_GET});
                }
                return 'java::sql::DriverManager'->getConnection($url);
            } else {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                my $size = $connectionVector->size();
                for (my $i = 0; $i < $size; $i++) {
                    my $sqlConnection = $connectionVector->get($i);
                    if (!($sqlConnection->isClosed())) {
                        $connectionVector->remove($sqlConnection);
                        $self->{connectionHashMap}->put($url, $connectionVector);
                        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGPOOL})) {
                            $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                            $stringBuffer->append($self->{NUMBER_OF_SQL_CONNECTIONS_FOR});
                            $stringBuffer->append($url);
                            $stringBuffer->append($self->{IS});
                            $stringBuffer->appendint($connectionVector->size());
                            $self->{logUtil}->putF(($self->{NUMBER_OF_SQL_CONNECTION_VECTORS} // 'null') . $self->{connectionHashMap}->size(), $self, $self->{METHOD_GET});
                            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{METHOD_GET});
                        }
                        return $sqlConnection;
                    }
                }
            }
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGPOOL})) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append($self->{NEW_CONNECTION_FOR});
            $stringBuffer->append($url);
            $stringBuffer->append($self->{CREATED});
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{METHOD_GET});
        }
        return 'java::sql::DriverManager'->getConnection($url);
}


# throws SQLException
sub add {
    my ($self, $url, $sqlConnection) = @_;
        if (!($sqlConnection->isClosed())) {
            my $connectionVector = undef;
            if (!defined($self->{connectionHashMap})) {
                $self->{connectionHashMap} = $self->{stdUtil}->createHashMap();
                $connectionVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
                $connectionVector->add($sqlConnection);
            } else {
                $connectionVector = $self->{connectionHashMap}->get($url);
                if (!defined($connectionVector)) {
                    $connectionVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
                }
                $connectionVector->add($sqlConnection);
                $self->{connectionHashMap}->put($url, $connectionVector);
            }
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGPOOL})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append($self->{NUMBER_OF_SQL_CONNECTIONS_FOR});
                $stringBuffer->append($url);
                $stringBuffer->append($self->{IS});
                $stringBuffer->appendint($connectionVector->size());
                $self->{logUtil}->putF(($self->{NUMBER_OF_SQL_CONNECTION_VECTORS} // 'null') . $self->{connectionHashMap}->size(), $self, $self->{METHOD_ADD});
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{METHOD_ADD});
            }
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGINGPOOL})) {
            $self->{logUtil}->putF($self->{CONNECTION_ALLREADY_CLOSED}, $self, $self->{METHOD_ADD});
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::sql::Connection ();
# use java::sql::DriverManager ();
# use java::sql::SQLException ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

