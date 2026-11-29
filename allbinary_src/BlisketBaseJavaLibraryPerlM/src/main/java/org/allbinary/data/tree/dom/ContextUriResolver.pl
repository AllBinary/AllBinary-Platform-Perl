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

package org::allbinary::data::tree::dom::ContextUriResolver;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = 'org::allbinary::logic::communication::log::LogUtil'->getInstance();
    $self->{uriResolverStrings} = 'org::allbinary::data::tree::dom::URIResolverStrings'->getInstance();
    $self->{basicURIResolver} = undef unless exists $self->{basicURIResolver};
}


sub new {
    my ($class, $basicURIResolver) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{basicURIResolver} = $basicURIResolver;
    return $self;
}


# throws TransformerException
sub resolve {
    my ($self, $href, $base) = @_;
        try {
            my $stringBuffer = 'org::allbinary::logic::string::StringMaker'->new();
            $stringBuffer->append('org::allbinary::globals::URLGLOBALS'->getMainPath());
            $stringBuffer->append('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'->getInstance()->{XSLPATH});
            $stringBuffer->append('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'->getInstance()->{INSTALLPATH});
            $stringBuffer->append('org::allbinary::logic::io::path::AbPathData'->getInstance()->{SEPARATOR});
            $stringBuffer->append($href);
            my $fileAbPath = 'org::allbinary::logic::io::path::AbFilePath'->new(java::lang::Object::jstring($stringBuffer));
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'->getInstance()->{XMLLOGGING})) {
                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                $stringBuffer->append($self->{uriResolverStrings}->{ATTEMPT});
                $stringBuffer->append($href);
                $stringBuffer->append($self->{uriResolverStrings}->{BASE});
                $stringBuffer->append($base);
                $stringBuffer->append($self->{uriResolverStrings}->{NEW_PATH});
                $stringBuffer->append(java::lang::Object::jstring($fileAbPath));
                $stringBuffer->append($self->{uriResolverStrings}->{NOTE});
                $stringBuffer->append('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'->getInstance()->{XSLPATH});
                $stringBuffer->append($self->{uriResolverStrings}->{URL_GLOBAL});
                $stringBuffer->append($self->{uriResolverStrings}->{REQUIRED_EXTENSION});
                $stringBuffer->append($self->{basicURIResolver}->getExtension());
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{uriResolverStrings}->{RESOLVE});
            }
            return 'javax::xml::transform::stream::StreamSource'->new('org::allbinary::logic::control::crypt::file::CryptFileReader'->new('org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData'->getInstance()->{UNCRYPTED_EXTENSION}, 'org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData'->getInstance()->{ENCRYPTED_EXTENSION})->getInputStream($fileAbPath));
        } catch ($e) {
            die $e;
        }
}


sub toString {
    my ($self) = @_;
        try {
            return 'org::allbinary::globals::URLGLOBALS'->getMainPath() + 'org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'->getInstance()->{INSTALLPATH} + $self->{uriResolverStrings}->{IMPORT_URL};
        } catch ($e) {
            return "ContextUriResolver - Does not work without webapp path should be changed";
        }
}

use java::lang::Object ();
# use javax::xml::transform::Source ();
# use javax::xml::transform::TransformerException ();
# use javax::xml::transform::URIResolver ();
# use javax::xml::transform::stream::StreamSource ();
use org::allbinary::globals::FREEBLISKET_PATH_GLOBALS ();
use org::allbinary::globals::URLGLOBALS ();
use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::control::crypt::file::CryptFileReader ();
use org::allbinary::logic::io::path::AbFilePath ();
use org::allbinary::logic::io::path::AbPath ();
use org::allbinary::logic::io::path::AbPathData ();
use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::data::tree::dom::URIResolverStrings ();

1;

