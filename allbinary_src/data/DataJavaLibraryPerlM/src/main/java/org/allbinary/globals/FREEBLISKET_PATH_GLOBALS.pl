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

package org::allbinary::globals::FREEBLISKET_PATH_GLOBALS;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{INSTALLPATH} = undef unless exists $self->{INSTALLPATH};
    $self->{XSLPATH} = undef unless exists $self->{XSLPATH};
    $self->{TEMPLATEPATH} = "template" . (($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR} // 'null');
    $self->{STYLEPATH} = ($self->{TEMPLATEPATH} // 'null') . "style" . (($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR} // 'null');
    $self->{THEMEPATH} = ($self->{STYLEPATH} // 'null') . "theme" . (($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR} // 'null');
    $self->{DBINITPATH} = (($java::lang::Object::jloaded{'org::allbinary::globals::PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::PATH_GLOBALS'))->getInstance()->{INIT_PATH} // 'null') . "db" . (($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR} // 'null');
    $self->{LINEDATAPATH} = (($java::lang::Object::jloaded{'org::allbinary::globals::PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::PATH_GLOBALS'))->getInstance()->{INIT_PATH} // 'null') . "lineData" . (($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR} // 'null');
    $self->{CONFIGURATIONPATH} = undef unless exists $self->{CONFIGURATIONPATH};
    $self->{USERCONFIGURATIONPATH} = undef unless exists $self->{USERCONFIGURATIONPATH};
    $self->{CONTEXTCONFIGURATIONPATH} = undef unless exists $self->{CONTEXTCONFIGURATIONPATH};
    $self->{LICENSEERRORPAGE} = "LicensingError.jsp";
    $self->{ERRORPAGE} = "Error.jsp";
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::globals::FREEBLISKET_PATH_GLOBALS::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("install");
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR});
        $self->{INSTALLPATH} = java::lang::Object::jstring($stringBuffer);
        $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::PATH_GLOBALS'))->getInstance()->{INIT_PATH});
        $stringBuffer->append("views");
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR});
        $self->{XSLPATH} = java::lang::Object::jstring($stringBuffer);
        $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
        $stringBuffer->append($self->{XSLPATH});
        $stringBuffer->append("configuration");
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR});
        $self->{CONFIGURATIONPATH} = java::lang::Object::jstring($stringBuffer);
        $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
        $stringBuffer->append($self->{CONFIGURATIONPATH});
        $stringBuffer->append("user");
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR});
        $self->{USERCONFIGURATIONPATH} = java::lang::Object::jstring($stringBuffer);
        $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
        $stringBuffer->append($self->{CONFIGURATIONPATH});
        $stringBuffer->append("context");
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR});
        $self->{CONTEXTCONFIGURATIONPATH} = java::lang::Object::jstring($stringBuffer);
        $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
    return $self;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::globals::PATH_GLOBALS ();

1;

