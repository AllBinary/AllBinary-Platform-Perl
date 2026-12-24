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

package org::allbinary::business::user::modules::admin::configuration::AdminConfiguration;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::user::modules::admin::configuration::AdminConfigurationInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{contextConfigurationInterface} = undef unless exists $self->{contextConfigurationInterface};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of AdminConfiguration takes " . scalar(@arguments) . " arguments";
}

sub _new1 {
    my ($class, @arguments) = @_;
    return _new1_1($class, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY'));
    return _new1_2($class, @arguments);
}


sub _new0 {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->{contextConfigurationInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::context::configuration::ContextConfigurationInterfaceFactory'} // java::lang::Object::jload('org::allbinary::business::context::configuration::ContextConfigurationInterfaceFactory'))->getInstance()->getInstance_jsig_String(($org::allbinary::business::user::modules::admin::configuration::AdminConfigurationData::CONTEXTNAME // java::lang::Object::jstatic('org::allbinary::business::user::modules::admin::configuration::AdminConfigurationData', 'CONTEXTNAME')));
    return $self;
}


sub _new1_1 {
    my ($class, $request) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->getFormData(($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::request::RequestParams'} // java::lang::Object::jload('org::allbinary::logic::communication::http::request::RequestParams'))->_new1_1($request)->toHashMap());
    return $self;
}


sub _new1_2 {
    my ($class, $storeHashMap) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->getFormData($storeHashMap);
    return $self;
}


# throws Exception
sub getFormData {
    my ($self, $storeHashMap) = @_;
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "getFormData");
        $self->setContextConfigurationInterface(($java::lang::Object::jloaded{'org::allbinary::business::context::configuration::ContextConfiguration'} // java::lang::Object::jload('org::allbinary::business::context::configuration::ContextConfiguration'))->new($storeHashMap));
}


# throws Exception
sub write {
    my ($self) = @_;
        my $contextConfigurationDomDocumentMapping = ($java::lang::Object::jloaded{'org::allbinary::business::context::configuration::ContextConfigurationDomDocumentMapping'} // java::lang::Object::jload('org::allbinary::business::context::configuration::ContextConfigurationDomDocumentMapping'))->new($self->getContextConfigurationInterface());
        my $cryptFileWriter = ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::file::CryptFileWriter'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::file::CryptFileWriter'))->new(($java::lang::Object::jloaded{'org::allbinary::business::context::configuration::ContextConfigurationData'} // java::lang::Object::jload('org::allbinary::business::context::configuration::ContextConfigurationData'))->getInstance()->{UNCRYPTED_EXTENSION}, ($java::lang::Object::jloaded{'org::allbinary::business::context::configuration::ContextConfigurationData'} // java::lang::Object::jload('org::allbinary::business::context::configuration::ContextConfigurationData'))->getInstance()->{ENCRYPTED_EXTENSION});
        $cryptFileWriter->write(($java::lang::Object::jloaded{'org::allbinary::business::context::configuration::ContextConfigurationPathUtil'} // java::lang::Object::jload('org::allbinary::business::context::configuration::ContextConfigurationPathUtil'))->getAbPath(($org::allbinary::business::user::modules::admin::configuration::AdminConfigurationData::CONTEXTNAME // java::lang::Object::jstatic('org::allbinary::business::user::modules::admin::configuration::AdminConfigurationData', 'CONTEXTNAME'))), $contextConfigurationDomDocumentMapping->toXmlDoc());
}


sub getContextConfigurationInterface {
    my ($self) = @_;
        return $self->{contextConfigurationInterface};
}


sub setContextConfigurationInterface {
    my ($self, $contextConfigurationInterface) = @_;
        $self->{contextConfigurationInterface} = $contextConfigurationInterface;
}

use java::lang::Object ();
use java::util::HashMap ();
# use javax::servlet::http::HttpServletRequest ();
# lazy: use org::allbinary::business::context::configuration::ContextConfiguration ();
# lazy: use org::allbinary::business::context::configuration::ContextConfigurationData ();
# lazy: use org::allbinary::business::context::configuration::ContextConfigurationDomDocumentMapping ();
# lazy: use org::allbinary::business::context::configuration::ContextConfigurationInterface ();
# lazy: use org::allbinary::business::context::configuration::ContextConfigurationInterfaceFactory ();
# lazy: use org::allbinary::business::context::configuration::ContextConfigurationPathUtil ();
# lazy: use org::allbinary::logic::communication::http::request::RequestParams ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::control::crypt::file::CryptFileWriter ();
# lazy: use org::allbinary::string::CommonStrings ();
use org::allbinary::business::user::modules::admin::configuration::AdminConfigurationInterface ();
use org::allbinary::business::user::modules::admin::configuration::AdminConfigurationData ();

1;

