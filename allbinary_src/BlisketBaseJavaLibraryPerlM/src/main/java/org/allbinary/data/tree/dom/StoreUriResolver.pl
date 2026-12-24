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

package org::allbinary::data::tree::dom::StoreUriResolver;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{uriResolverStrings} = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::URIResolverStrings'} // java::lang::Object::jload('org::allbinary::data::tree::dom::URIResolverStrings'))->getInstance();
    $self->{basicURIResolver} = undef unless exists $self->{basicURIResolver};
    $self->{parentTransformInfoInterface} = undef unless exists $self->{parentTransformInfoInterface};
}


sub new {
    my ($class, $parentTransformInfoInterface, $basicURIResolver) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{parentTransformInfoInterface} = $parentTransformInfoInterface;
        $self->{basicURIResolver} = $basicURIResolver;
    return $self;
}


# throws TransformerException
sub resolve {
    my ($self, $href, $base) = @_;
        try {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            my $transformInfoHttpStoreInterface = $self->{parentTransformInfoInterface};
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getMainPath())->append(($java::lang::Object::jloaded{'org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'))->getInstance()->{XSLPATH})->append($transformInfoHttpStoreInterface->getStoreName())->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR})->append($href);
            my $fileAbPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbFilePath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbFilePath'))->new(java::lang::Object::jstring($stringBuffer));
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{XMLLOGGING})) {
                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                $stringBuffer->append($self->{uriResolverStrings}->{ATTEMPT});
                $stringBuffer->append($href);
                $stringBuffer->append($self->{uriResolverStrings}->{BASE});
                $stringBuffer->append($base);
                $stringBuffer->append($self->{uriResolverStrings}->{NEW_PATH});
                $stringBuffer->append(java::lang::Object::jstring($fileAbPath));
                $stringBuffer->append($self->{uriResolverStrings}->{NOTE});
                $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'))->getInstance()->{XSLPATH});
                $stringBuffer->append($self->{uriResolverStrings}->{URL_GLOBAL});
                $stringBuffer->append($self->{uriResolverStrings}->{REQUIRED_EXTENSION});
                $stringBuffer->append($self->{basicURIResolver}->getExtension());
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{uriResolverStrings}->{RESOLVE});
            }
            return 'javax::xml::transform::stream::StreamSource'->new(($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::file::CryptFileReader'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::file::CryptFileReader'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData'))->getInstance()->{UNCRYPTED_EXTENSION}, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData'))->getInstance()->{ENCRYPTED_EXTENSION})->getInputStream($fileAbPath));
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('javax::xml::transform::TransformerException')) { my $e = $jexception;
            die $e;
            }
            elsif ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die java::lang::Throwable::jnew('javax::xml::transform::TransformerException', $e);
            } else { die $jexception; }}
}


sub toString {
    my ($self) = @_;
        try {
            return (($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getMainPath() // 'null') . (($java::lang::Object::jloaded{'org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'))->getInstance()->{XSLPATH} // 'null') . "{Store Name if Any}/{import url}";
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            return "StoreUriResolver - Does not work without webapp path should be changed";
            } else { die $jexception; }}
}

use java::lang::Object ();
# use javax::xml::transform::Source ();
# use javax::xml::transform::TransformerException ();
# use javax::xml::transform::URIResolver ();
# use javax::xml::transform::stream::StreamSource ();
# lazy: use org::allbinary::globals::FREEBLISKET_PATH_GLOBALS ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::control::crypt::file::CryptFileReader ();
# lazy: use org::allbinary::logic::io::path::AbFilePath ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoHttpStoreInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
# lazy: use org::allbinary::data::tree::dom::URIResolverStrings ();

1;

