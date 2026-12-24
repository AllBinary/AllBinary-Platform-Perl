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

package org::allbinary::business::user::commerce::shipping::ShippingMethodsFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $SHIPPINGMETHODSFILEPATHSTRING, 'java::lang::LazyStatic', sub { undef }, sub { __PACKAGE__->_static_initializer1(); }, \$org::allbinary::business::user::commerce::shipping::ShippingMethodsFactory::SHIPPINGMETHODSFILEPATHSTRING;
our $SHIPPINGMETHODSFILENAME = "shippingMethods.xml";

sub _init_fields {
    my ($self) = @_;
    $self->{defaultShippingMethodInterface} = undef unless exists $self->{defaultShippingMethodInterface};
    $self->{document} = undef unless exists $self->{document};
    $self->{shippingVector} = undef unless exists $self->{shippingVector};
}


# Java static initializer
sub _static_initializer1 {
    our $_static_initialized1;
    return if $_static_initialized1;
    $_static_initialized1 = 1;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $sep = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR};
        $stringBuffer->append($sep);
        $stringBuffer->append("generic");
        $stringBuffer->append($sep);
        $stringBuffer->append("shipping");
        $stringBuffer->append($sep);
        $SHIPPINGMETHODSFILEPATHSTRING = java::lang::Object::jstring($stringBuffer);
}


sub new {
    my ($class, $abeClientInformation, $storeFrontInterface) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $sep = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR};
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getMainPath());
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'} // java::lang::Object::jload('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS'))->getInstance()->{XSLPATH});
        $stringBuffer->append($storeFrontInterface->getName());
        $stringBuffer->append($sep);
        $stringBuffer->append($org::allbinary::business::user::commerce::shipping::ShippingMethodsFactory::SHIPPINGMETHODSFILEPATHSTRING);
        my $abPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(java::lang::Object::jstring($stringBuffer), $org::allbinary::business::user::commerce::shipping::ShippingMethodsFactory::SHIPPINGMETHODSFILENAME);
        my $data = ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::file::CryptFileReader'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::file::CryptFileReader'))->new(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'))->getInstance()->{UNCRYPTED_EXTENSION}, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData'))->getInstance()->{ENCRYPTED_EXTENSION})->get($abPath);
        $self->{document} = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create($data);
        $self->{shippingVector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $nodeList = $self->{document}->getElementsByTagName(($org::allbinary::business::user::commerce::shipping::ShippingMethodsData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodsData', 'NAME')));
        for (my $index = 0; $index < $nodeList->getLength(); $index++) {
            my $node = $nodeList->item($index);
            my $shippingMethodNodeChildren = $node->getChildNodes();
            my $shippingMethodNameNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::business::user::commerce::shipping::ShippingMethodData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodData', 'NAME')), $shippingMethodNodeChildren);
            my $classNameNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::business::DynamicObjectData::NAME // java::lang::Object::jstatic('org::allbinary::business::DynamicObjectData', 'NAME')), $shippingMethodNameNode->getChildNodes());
            my $shippingMethodClassName = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($classNameNode);
            my $shippingMethodInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::system::loader::AbeFactory'} // java::lang::Object::jload('org::allbinary::logic::system::loader::AbeFactory'))->getInstance()->getInstance($abeClientInformation, $shippingMethodClassName);
            $self->{shippingVector}->add($shippingMethodInterface);
            my $defaultShippingMethodNameNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($org::allbinary::business::user::commerce::shipping::ShippingMethodData::DEFAULT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodData', 'DEFAULT')), $shippingMethodNameNode->getChildNodes());
            my $defaultShippingMethodNameNodeValue = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($defaultShippingMethodNameNode);
            if (defined($defaultShippingMethodNameNodeValue) && ($defaultShippingMethodNameNodeValue cmp ($org::allbinary::business::user::commerce::shipping::ShippingMethodData::DEFAULT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::shipping::ShippingMethodData', 'DEFAULT'))) == 0) {
                $self->{defaultShippingMethodInterface} = $shippingMethodInterface;
            }
        }
        if ($self->{shippingVector}->size() < 1) {
            $self->{defaultShippingMethodInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::shipping::modules::BasicWeightShippingModuleView'} // java::lang::Object::jload('org::allbinary::business::user::commerce::shipping::modules::BasicWeightShippingModuleView'))->new();
            $self->{shippingVector}->add($self->{defaultShippingMethodInterface});
            $self->{shippingVector}->add(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::shipping::modules::NoShippingModuleView'} // java::lang::Object::jload('org::allbinary::business::user::commerce::shipping::modules::NoShippingModuleView'))->new());
        }
    return $self;
}


# throws Exception
sub getInstance {
    my ($self) = @_;
        return $self->{shippingVector};
}


sub getDefaultInstance {
    my ($self) = @_;
        return $self->{defaultShippingMethodInterface};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::business::DynamicObjectData ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::user::commerce::shipping::modules::BasicWeightShippingModuleView ();
# lazy: use org::allbinary::business::user::commerce::shipping::modules::NoShippingModuleView ();
# lazy: use org::allbinary::business::user::commerce::shipping::modules::ShippingInterface ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::allbinary::globals::FREEBLISKET_PATH_GLOBALS ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::control::crypt::file::CryptFileReader ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::system::loader::AbeFactory ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigData ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
use org::allbinary::business::user::commerce::shipping::ShippingMethodsData ();
use org::allbinary::business::user::commerce::shipping::ShippingMethodData ();

1;

