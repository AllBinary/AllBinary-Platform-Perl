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

package views::business::context::modules::storefront::customizer::CustomizerUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'views::business::context::modules::storefront::customizer::CustomizerUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub getInstance {
    my ($class) = @_;
        return $views::business::context::modules::storefront::customizer::CustomizerUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub getTransformInfoInterfaceToCustomize {
    my ($self, $customizerTransformInfoInterface, $transformInfoInterface) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("View Name: " . ($customizerTransformInfoInterface->getName() // 'null'), $self, "getTransformInfoInterfaceToCustomize()");
        }
        my $transformInfoEntityInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'} // java::lang::Object::jload('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'))->getInstance();
        my $viewName = $transformInfoInterface->getName();
        my $httpTransformInfoInterface = $customizerTransformInfoInterface;
        my $customizedTransformInfoInterface = $transformInfoEntityInterface->get($viewName, $httpTransformInfoInterface->getPropertiesHashMap(), $httpTransformInfoInterface->getPageContext());
        return $customizedTransformInfoInterface;
}


# throws Exception
sub getTransformInfoObjectConfigComponentNodesToCustomize {
    my ($self, $customizerTransformInfoInterface, $transformInfoInterface) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("View Name: " . ($customizerTransformInfoInterface->getName() // 'null'), $self, "getTransformInfoObjectConfigComponentNodesToCustomize()");
        }
        my $transformInfoEntityInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'} // java::lang::Object::jload('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'))->getInstance();
        my $viewName = $transformInfoInterface->getName();
        my $httpTransformInfoInterface = $customizerTransformInfoInterface;
        my $customizedTransformInfoInterface = $transformInfoEntityInterface->get($viewName, $httpTransformInfoInterface->getPropertiesHashMap(), $httpTransformInfoInterface->getPageContext());
        return $self->getTransformInfoObjectConfigComponentNodes($customizedTransformInfoInterface);
}


# throws Exception
sub getTransformInfoObjectConfigComponentNodes {
    my ($self, $transformInfoInterface) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("View Name: " . ($transformInfoInterface->getName() // 'null'), $self, "getTransformInfoObjectConfigComponentNodes()");
        }
        my $transformInfoObjectConfigInterface = $transformInfoInterface->getObjectConfigInterface();
        return $transformInfoObjectConfigInterface->getTransforms();
}


# throws Exception
sub getTransformInfoObjectConfigGroupComponentNodes {
    my ($self, $transformInfoInterface) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("View Name: " . ($transformInfoInterface->getName() // 'null'), $self, "getTransformInfoObjectConfigComponentNodes()");
        }
        my $transformInfoObjectConfigInterface = $transformInfoInterface->getObjectConfigInterface();
        return $transformInfoObjectConfigInterface->getGroupTransforms();
}


# throws Exception
sub insert {
    my ($self, $transformInfoInterface, $domNodeInterface) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("View Name: " . ($transformInfoInterface->getName() // 'null'), $self, "insert()");
        }
        my $transformInfoEntityInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'} // java::lang::Object::jload('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'))->getInstance();
        my $allViewsToBeModified = $self->getTransformInfoObjectConfigGroupComponentNodes($transformInfoInterface);
        my $document = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create();
        $document->appendChild($domNodeInterface->toXmlNode($document));
        my $documentString = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString($document);
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $stringBuffer->append("Total Views For Modification: ");
            $stringBuffer->appendint($allViewsToBeModified->size());
            $stringBuffer->append(" New Xml/Data: ");
            $stringBuffer->append($documentString);
            $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "insert()");
        }
        $transformInfoInterface->setData($documentString);
        my $size = $allViewsToBeModified->size();
        for (my $index = 0; $index < $size; $index++) {
            my $transformInfo = $allViewsToBeModified->get($index);
            my $viewNameOfViewToBeModified = $transformInfo->getName();
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                $stringBuffer->append($transformInfoInterface->getName());
                $stringBuffer->append(" is modifying view: ");
                $stringBuffer->append($viewNameOfViewToBeModified);
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "insert()");
            }
            my $httpTransformInfoInterface = $transformInfoInterface;
            my $specifiedTransformInfoInterface = $transformInfoEntityInterface->get($viewNameOfViewToBeModified, $httpTransformInfoInterface->getPropertiesHashMap(), $httpTransformInfoInterface->getPageContext());
            if (!defined($specifiedTransformInfoInterface)) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                    $stringBuffer->append($transformInfoInterface->getName());
                    $stringBuffer->append(" is unable to add data to view: ");
                    $stringBuffer->append($viewNameOfViewToBeModified);
                    $stringBuffer->append(" since it does not exist");
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "insert()");
                }
            } else {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    $self->{logUtil}->putF(($transformInfoInterface->getName() // 'null') . " is adding data to view: " . ($viewNameOfViewToBeModified // 'null'), $self, "insert()");
                }
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                    $stringBuffer->append($viewNameOfViewToBeModified);
                    $stringBuffer->append(" is changing data in ");
                    $stringBuffer->append(java::lang::Object::jstring($specifiedTransformInfoInterface->getDataFilePath()));
                    $stringBuffer->append(" to the following data:\n");
                    $stringBuffer->append($documentString);
                    $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "insert()");
                }
                $self->write($specifiedTransformInfoInterface, $documentString);
            }
        }
}


# throws Exception
sub write {
    my ($self, $specifiedTransformInfoInterface, $documentString) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("View Name: " . ($specifiedTransformInfoInterface->getName() // 'null'), $self, "write()");
        }
        my $transformInfoEntityInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'} // java::lang::Object::jload('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'))->getInstance();
        $specifiedTransformInfoInterface->setData($documentString);
        $transformInfoEntityInterface->update($specifiedTransformInfoInterface->toHashMap());
}


# throws Exception
sub getViewDataForComponentsInObjectConfig {
    my ($self, $transformInfoInterface) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
            $self->{logUtil}->putF("View Name: " . ($transformInfoInterface->getName() // 'null'), $self, "getViewDataForComponentsInObjectConfig()");
        }
        my $transformInfoObjectConfigInterface = $transformInfoInterface->getObjectConfigInterface();
        my $allViewsToBeModified = $transformInfoObjectConfigInterface->getGroupTransforms();
        my $transformInfoEntityInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'} // java::lang::Object::jload('org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder'))->getInstance();
        my $size = $allViewsToBeModified->size();
        for (my $index = 0; $index < $size; $index++) {
            my $nextTransformInfoInterface = $allViewsToBeModified->get($index);
            my $viewNameOfViewToBeModified = $nextTransformInfoInterface->getName();
            my $httpTransformInfoInterface = $transformInfoInterface;
            my $specifiedTransformInfoInterface = $transformInfoEntityInterface->get($viewNameOfViewToBeModified, $httpTransformInfoInterface->getPropertiesHashMap(), $httpTransformInfoInterface->getPageContext());
            return $specifiedTransformInfoInterface->getDataDocument();
        }
        die java::lang::Throwable::jnew('java::lang::Exception', "No Components Specified in ObjectConfig");
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::data::tables::transform::info::TransformInfoEntity ();
# lazy: use org::allbinary::data::tables::transform::info::TransformInfoEntityBuilder ();
# lazy: use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::allbinary::data::tree::dom::document::XmlDocumentHelper ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfo ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoHttpInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigInterface ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

