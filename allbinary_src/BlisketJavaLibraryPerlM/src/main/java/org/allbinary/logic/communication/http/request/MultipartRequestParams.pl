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

package org::allbinary::logic::communication::http::request::MultipartRequestParams;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::communication::http::request::RequestParams';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{special} = 0;
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of MultipartRequestParams takes " . scalar(@arguments) . " arguments";
}

sub _new1 {
    my ($class, @arguments) = @_;
    return _new1_1($class, @arguments) if 1 && (!defined($arguments[0]) || (ref($arguments[0]) && ref($arguments[0]) ne 'ARRAY'));
    return _new1_2($class, @arguments);
}


sub _new1_1 {
    my ($class, $request) = @_;
    @{$java::lang::Object::jpre{$class}}{'special'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        # super(...) made $self above
        $self->processMultipartRequest($request);
    return $self;
}


sub _new1_2 {
    my ($class, $pageContext) = @_;
    @{$java::lang::Object::jpre{$class}}{'special'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        # super(...) made $self above
        $self->processMultipartRequest($pageContext->getRequest());
    return $self;
}


sub setSpecial {
    my ($self) = @_;
    return $self->SUPER::setSpecial(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::setSpecial');
        $self->{special} = 1;
}


sub processMultipartRequest {
    my ($self, $request) = @_;
    return $self->SUPER::processMultipartRequest(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::processMultipartRequest');
        try {
            my $specialRequest = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            my $multipartRequestList = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::http::file::upload::AbFileUploadFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::http::file::upload::AbFileUploadFactory'))->getInstance()->getFileItemStreamList($request);
            if (defined($multipartRequestList)) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{HTTPREQUEST})) {
                    $self->{logUtil}->putF("FileItem List Size: " . $multipartRequestList->size(), $self, "processMultipartRequest()");
                }
                my $fileItemArray = $multipartRequestList->toArray();
                my $size = scalar(@{$fileItemArray});
                for (my $index = 0; $index < $size; $index++) {
                    my $fileItem = $fileItemArray->[$index];
                    my $name = $fileItem->getName();
                    if (($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($name)) {
                        $specialRequest->put($fileItem->getFieldName(), $fileItem->getString());
                    } else {
                        $specialRequest->put($fileItem->getFieldName(), $fileItem);
                    }
                }
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{HTTPREQUEST})) {
                    $self->{logUtil}->putF("Special Request Data: " . (java::lang::Object::jstring($specialRequest) // 'null'), $self, "processMultipartRequest()");
                }
                $self->setSpecial();
                $self->setMap($specialRequest);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::apache::commons::fileupload::FileUploadBase::InvalidContentTypeException')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{HTTPREQUEST})) {
                $self->{logUtil}->putF("Using Normal RequestParams", $self, "processMultipartRequest()");
            }
            $self->SUPER::setMap($request->getParameterMap());
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{HTTPREQUESTERROR})) {
                $self->{logUtil}->putF("Should Not Occur", $self, "processMultipartRequest()");
            }
            $self->SUPER::setMap($request->getParameterMap());
            } else { die $jexception; }}
}


# throws Exception
sub toHashMap {
    my ($self) = @_;
    return $self->SUPER::toHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toHashMap');
        if ($self->{special}) {
            return $self->getMap();
        } else {
            return $self->SUPER::toHashMap();
        }
}

use java::lang::Object ();
use java::util::HashMap ();
# use java::util::List ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::jsp::PageContext ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::http::file::upload::AbFileUploadFactory ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::apache::commons::fileupload::FileItem ();
# lazy: use org::apache::commons::fileupload::FileUploadBase ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::logic::communication::http::request::RequestParams ();

1;

