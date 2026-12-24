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

package org::allbinary::globals::PATH_GLOBALS;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::globals::PATH_GLOBALS'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{DATA_PATH} = undef unless exists $self->{DATA_PATH};
    $self->{INIT_PATH} = undef unless exists $self->{INIT_PATH};
    $self->{VIEWS_PATH} = undef unless exists $self->{VIEWS_PATH};
    $self->{LOG_PATH} = undef unless exists $self->{LOG_PATH};
    $self->{BACKUP_PATH} = undef unless exists $self->{BACKUP_PATH};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::globals::PATH_GLOBALS::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $abPathData = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance();
        $stringBuffer->append("data");
        $stringBuffer->append($abPathData->{SEPARATOR});
        $self->{DATA_PATH} = java::lang::Object::jstring($stringBuffer);
        $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
        $stringBuffer->append($self->{DATA_PATH});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{INIT});
        $stringBuffer->append($abPathData->{SEPARATOR});
        $self->{INIT_PATH} = java::lang::Object::jstring($stringBuffer);
        $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
        $stringBuffer->append($self->{DATA_PATH});
        $stringBuffer->append("log");
        $stringBuffer->append($abPathData->{SEPARATOR});
        $self->{LOG_PATH} = java::lang::Object::jstring($stringBuffer);
        $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
        $stringBuffer->append($self->{DATA_PATH});
        $stringBuffer->append("backup");
        $stringBuffer->append($abPathData->{SEPARATOR});
        $self->{BACKUP_PATH} = java::lang::Object::jstring($stringBuffer);
        $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
        $stringBuffer->append($self->{INIT_PATH});
        $stringBuffer->append("views");
        $stringBuffer->append($abPathData->{SEPARATOR});
        $self->{VIEWS_PATH} = java::lang::Object::jstring($stringBuffer);
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonStrings ();

1;

