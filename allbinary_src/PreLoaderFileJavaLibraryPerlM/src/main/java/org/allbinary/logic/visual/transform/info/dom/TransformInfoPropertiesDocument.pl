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

package org::allbinary::logic::visual::transform::info::dom::TransformInfoPropertiesDocument;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{document} = undef unless exists $self->{document};
}


sub new {
    my ($class, $filePath) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $xmlFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($filePath);
        $self->{document} = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentFileHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentFileHelper'))->createDocument($xmlFile);
    return $self;
}


sub toTransformInfoPropertiesHashMap {
    my ($self) = @_;
        try {
            my $transformInfoPropertiesHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            my $transformInfosNode = $self->{document}->getElementsByTagName(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfosData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfosData'))->getInstance()->{NAME})->item(0);
            my $transformInfosChildNodeList = $transformInfosNode->getChildNodes();
            my $transformInfoNodeVector = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getAllNodes(($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoData'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoData'))->getInstance()->{NAME}, $transformInfosChildNodeList);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->putF("Size: " . $transformInfoNodeVector->size(), $self, "toTransformInfoPropertiesHashMap()");
            }
            my $size = $transformInfoNodeVector->size();
            my $node = undef;
            my $transformInfoProperties = undef;
            for (my $index = 0; $index < $size; $index++) {
                $node = $transformInfoNodeVector->get($index);
                $transformInfoProperties = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoPropertiesFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoPropertiesFactory'))->getInstance()->getInstance($node);
                $transformInfoPropertiesHashMap->put($transformInfoProperties->getName(), $transformInfoProperties);
            }
            return $transformInfoPropertiesHashMap;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
                $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, "toTransformInfoPropertiesHashMap()", $e);
            }
            return undef;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentFileHelper ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoData ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoProperties ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoPropertiesFactory ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfosData ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

