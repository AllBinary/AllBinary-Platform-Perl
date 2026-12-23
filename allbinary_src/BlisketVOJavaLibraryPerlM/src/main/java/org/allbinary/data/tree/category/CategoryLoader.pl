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

package org::allbinary::data::tree::category::CategoryLoader;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::data::tree::category::CategoryModifierTree','org::allbinary::data::tree::category::CategoryLoaderInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub new {
    my ($class, $categoryFactoryInterface) = @_;
    my $self = $class->SUPER::new($categoryFactoryInterface);
    _init_fields($self);
        # super(...) made $self above
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{CATEGORY})) {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)");
        }
    return $self;
}


sub getDoc {
    my ($self, $categoryInterface) = @_;
    return $self->SUPER::getDoc(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::category::CategoryInterface'))) && __PACKAGE__->can('SUPER::getDoc');
        try {
            if (defined($categoryInterface->getProperties()->getPath($categoryInterface->getHierarchy()))) {
                if ($categoryInterface->getHierarchy()->getLevel() == 1) {
                    my $rootAbFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFileFromAbPath($categoryInterface->getRootFilePath());
                    if (!($rootAbFile->isDirectory())) {
                        $rootAbFile->mkdirs();
                        if (!($rootAbFile->isDirectory())) {
                            die java::lang::Throwable::jnew('java::lang::Exception', "Could Not Create Directory");
                        }
                        $self->save($categoryInterface);
                    }
                }
                my $fileAbPath = $categoryInterface->getFilePath();
                my $cryptFileReader = ($java::lang::Object::jloaded{'org::allbinary::logic::control::crypt::file::CryptFileReader'} // java::lang::Object::jload('org::allbinary::logic::control::crypt::file::CryptFileReader'))->new(($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{UNCRYPTED_EXTENSION}, ($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{ENCRYPTED_EXTENSION});
                my $document = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create($cryptFileReader->get($fileAbPath));
                return $document;
            } else {
                die java::lang::Throwable::jnew('java::lang::Exception', "Null Category");
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                try {
                    $categoryInterface->log();
                } catch ($jexception) {
                    $jexception = java::lang::Throwable::jwrap($jexception);
                    if ($jexception->isa('java::lang::Exception')) { my $e2 = $jexception;
                    $self->{logUtil}->put("Could Not Log Category", $self, "getDoc", $e);
                    } else { die $jexception; }
            }
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "getDoc", $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub get_j1_1 {
    my ($self, $categoryInterface) = @_;
        try {
            my $document = $self->getDoc($categoryInterface);
            my $categoryNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{NAME}, $document->getChildNodes());
            return $self->addProperties($categoryInterface, $categoryNode->getChildNodes());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, $self->{commonStrings}->{GET}, $e);
            }
            return undef;
            } else { die $jexception; }}
}
BEGIN { *get_jsig_CategoryInterface = \&get_j1_1; }


sub get_j1_2 {
    my ($self, $document) = @_;
        try {
            my $categoryNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{NAME}, $document->getChildNodes());
            my $loadedCategoryInterface = $self->{categoryFactoryInterface}->getRootInstanceFromNode($categoryNode);
            return $self->addProperties($loadedCategoryInterface, $categoryNode->getChildNodes());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, $self->{commonStrings}->{GET}, $e);
            }
            return undef;
            } else { die $jexception; }}
}
BEGIN { *get_jsig_Document = \&get_j1_2; }

sub get {
    my ($invocant, @arguments) = @_;
    return get_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return $invocant->SUPER::get(@arguments) if __PACKAGE__->can('SUPER::get');
    die "No method get takes " . scalar(@arguments) . " arguments";
}

sub get_j1 {
    my ($invocant, @arguments) = @_;
    return get_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::business::category::CategoryInterface'));
    return get_j1_2($invocant, @arguments);
}


sub getAll_j1_1 {
    my ($self, $categoryInterface) = @_;
        try {
            my $document = $self->getDoc($categoryInterface);
            return $self->getAll_jsig_Document($document);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, $self->{commonStrings}->{GET}, $e);
            }
            return undef;
            } else { die $jexception; }}
}
BEGIN { *getAll_jsig_CategoryInterface = \&getAll_j1_1; }


sub getAll_j1_2 {
    my ($self, $document) = @_;
        try {
            my $categoryNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{NAME}, $document->getChildNodes());
            my $loadedCategoryInterface = $self->{categoryFactoryInterface}->getRootInstanceFromNode($categoryNode);
            return $self->addProperties($loadedCategoryInterface, $categoryNode->getChildNodes());
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, $self->{commonStrings}->{GET}, $e);
            }
            return undef;
            } else { die $jexception; }}
}
BEGIN { *getAll_jsig_Document = \&getAll_j1_2; }


sub getAll_j2 {
    my ($self, $parentCategoryInterface, $categoryNodeList) = @_;
        try {
            if (defined($categoryNodeList)) {
                for (my $index = 0; $index < $categoryNodeList->getLength(); $index++) {
                    my $categoryNode = $categoryNodeList->item($index);
                    if (defined($categoryNode) && ($categoryNode->getNodeName() cmp ($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{NAME}) == 0) {
                        my $categoryInterface = $self->{categoryFactoryInterface}->getInstance($parentCategoryInterface->getHierarchy()->getRoot(), $parentCategoryInterface, $categoryNode);
                        $parentCategoryInterface->addChild($categoryInterface);
                    }
                }
            }
            return $parentCategoryInterface;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, $self->{commonStrings}->{GET}, $e);
            }
            return undef;
            } else { die $jexception; }}
}

sub getAll {
    my ($invocant, @arguments) = @_;
    return getAll_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return getAll_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::getAll(@arguments) if __PACKAGE__->can('SUPER::getAll');
    die "No method getAll takes " . scalar(@arguments) . " arguments";
}

sub getAll_j1 {
    my ($invocant, @arguments) = @_;
    return getAll_j1_1($invocant, @arguments) if 1 && (!defined($arguments[0]) || UNIVERSAL::isa($arguments[0], 'org::allbinary::business::category::CategoryInterface'));
    return getAll_j1_2($invocant, @arguments);
}


sub addProperties {
    my ($self, $loadedCategoryInterface, $categoryNodeList) = @_;
    return $self->SUPER::addProperties(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::business::category::CategoryInterface')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::w3c::dom::NodeList'))) && __PACKAGE__->can('SUPER::addProperties');
        try {
            if (defined($categoryNodeList)) {
                for (my $index = 0; $index < $categoryNodeList->getLength(); $index++) {
                    my $categoryNode = $categoryNodeList->item($index);
                    if (defined($categoryNode) && ($categoryNode->getNodeName() cmp ($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{NAME}) == 0) {
                        my $categoryPropertiesInterface = ($java::lang::Object::jloaded{'org::allbinary::business::category::properties::CategoryProperties'} // java::lang::Object::jload('org::allbinary::business::category::properties::CategoryProperties'))->new($categoryNode);
                        $loadedCategoryInterface->addChildProperty($categoryPropertiesInterface);
                    }
                }
            }
            return $loadedCategoryInterface;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLLOGGING})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, $self->{commonStrings}->{GET}, $e);
            }
            return undef;
            } else { die $jexception; }}
}

use java::lang::Object ();
# lazy: use org::allbinary::business::category::CategoryData ();
# lazy: use org::allbinary::business::category::CategoryFactoryInterface ();
# lazy: use org::allbinary::business::category::CategoryInterface ();
# lazy: use org::allbinary::business::category::properties::CategoryProperties ();
# lazy: use org::allbinary::business::category::properties::CategoryPropertiesInterface ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::control::crypt::file::CryptFileReader ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::data::tree::category::CategoryModifierTree ();
use org::allbinary::data::tree::category::CategoryLoaderInterface ();

1;

