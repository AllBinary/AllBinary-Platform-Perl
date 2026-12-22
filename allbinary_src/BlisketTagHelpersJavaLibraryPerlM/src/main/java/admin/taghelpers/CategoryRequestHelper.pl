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

package admin::taghelpers::CategoryRequestHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'admin::taghelpers::ModifyTable';

tie our $categoryRequest, 'java::lang::LazyStatic', sub { java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append("<")->append(($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{REQUEST})->append(">")) };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{pageContext} = undef unless exists $self->{pageContext};
    $self->{hashMap} = undef unless exists $self->{hashMap};
    $self->{request} = undef unless exists $self->{request};
    $self->{categoryLoaderInterface} = undef unless exists $self->{categoryLoaderInterface};
    $self->{categoryInterface} = undef unless exists $self->{categoryInterface};
    $self->{childCategoryInterface} = undef unless exists $self->{childCategoryInterface};
    $self->{transformInfoInterface} = undef unless exists $self->{transformInfoInterface};
}


sub new {
    my ($class, $hashMap, $pageContext) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        try {
            $self->{request} = $pageContext->getRequest();
            $self->{pageContext} = $pageContext;
            $self->{hashMap} = $hashMap;
            $self->getXmlData();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "CategoryRequestHelper()", $e);
            }
            } else { die $jexception; }}
    return $self;
}


sub getXmlData {
    my ($self) = @_;
    return $self->SUPER::getXmlData(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getXmlData');
        try {
            my $map = $self->{request}->getParameterMap();
            my $categoryData = ($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance();
            my $keys = $map->keySet();
            my $keyArray = $keys->toArray();
            my $size = scalar(@{$keyArray});
            if ($size > 0) {
                my $xmlRequest = $keyArray->[0];
                my $index = 1;
                while ($index < $size && !((index($xmlRequest, $admin::taghelpers::CategoryRequestHelper::categoryRequest) == 0))) {
                    $xmlRequest = $keyArray->[$index];
                    if ((index($xmlRequest, $admin::taghelpers::CategoryRequestHelper::categoryRequest) == 0)) {
                        last;
                    }
                }
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPER})) {
                    $self->{logUtil}->putF($xmlRequest, $self, "getXmlData()");
                }
                my $document = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create($xmlRequest);
                my $requestNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode($categoryData->{REQUEST}, $document->getChildNodes());
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPER})) {
                    $self->{logUtil}->putF(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString($document), $self, "getXmlData()");
                }
                $self->setCategoryLoader($requestNode);
                my $parentCategoryNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode($categoryData->{PARENT}, $requestNode->getChildNodes());
                my $categoryNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode($categoryData->{NAME}, $parentCategoryNode->getChildNodes());
                $self->{categoryInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::category::store::StoreCategoryFactory'} // java::lang::Object::jload('org::allbinary::business::category::store::StoreCategoryFactory'))->new($self->{transformInfoInterface})->getRootInstanceFromNode($categoryNode);
                $self->{categoryInterface} = $self->{categoryLoaderInterface}->get($self->{categoryInterface});
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPER})) {
                    $self->{categoryInterface}->log();
                    $self->{logUtil}->putF("Loaded Parent Category", $self, "getXmlData()");
                }
                my $childCategoryNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNodeNoThrow($categoryData->{NAME}, $requestNode->getChildNodes());
                if (defined($childCategoryNode)) {
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPER})) {
                        $self->{logUtil}->putF("Loading Child Category", $self, "getXmlData()");
                    }
                    $self->{childCategoryInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::category::store::StoreCategoryFactory'} // java::lang::Object::jload('org::allbinary::business::category::store::StoreCategoryFactory'))->new($self->{transformInfoInterface})->getInstance($childCategoryNode);
                    if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPER})) {
                        $self->{childCategoryInterface}->log();
                        $self->{logUtil}->putF("Loaded Child Category", $self, "getXmlData()");
                    }
                } else {
                    $self->{childCategoryInterface} = $self->{categoryInterface};
                }
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "getXmlData()", $e);
            }
            } else { die $jexception; }}
}


# throws Exception
sub setCategoryLoader {
    my ($self, $requestNode) = @_;
    return $self->SUPER::setCategoryLoader(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Node'))) && __PACKAGE__->can('SUPER::setCategoryLoader');
        my $storeNameNode = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME}, $requestNode->getChildNodes());
        if (defined($storeNameNode)) {
            my $storeName = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomNodeHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomNodeHelper'))->getTextNodeValue($storeNameNode);
            if (defined($storeName)) {
                my $storeFrontInterface = ($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontFactory'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontFactory'))->getInstance($storeName);
                $self->{transformInfoInterface} = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoBasic'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoBasic'))->new($storeFrontInterface, $self->{hashMap}, $self->{pageContext});
                if (!defined($self->{transformInfoInterface})) {
                    die java::lang::Throwable::jnew('java::lang::Exception', "TransformInfo null");
                }
                my $storeCategoryFactory = ($java::lang::Object::jloaded{'org::allbinary::business::category::store::StoreCategoryFactory'} // java::lang::Object::jload('org::allbinary::business::category::store::StoreCategoryFactory'))->new($self->{transformInfoInterface});
                $self->{categoryLoaderInterface} = ($java::lang::Object::jloaded{'org::allbinary::data::tree::category::CategoryLoaderFactory'} // java::lang::Object::jload('org::allbinary::data::tree::category::CategoryLoaderFactory'))->getInstance($storeCategoryFactory);
            } else {
                die java::lang::Throwable::jnew('java::lang::Exception', "Store Name Error: " . ($storeName // 'null'));
            }
        }
}


sub insert {
    my ($self) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::insert');
        try {
            my $success = "Successfully Added the following to the Category table";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF("inserting", $self, "insert()");
            }
            $self->{categoryLoaderInterface}->insert($self->{categoryInterface}, $self->{childCategoryInterface});
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, "insert()");
            }
            return $success;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to add item to Category";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "insert()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


sub delete {
    my ($self) = @_;
    return $self->SUPER::delete(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::delete');
        try {
            my $success = "Successfully Removed " . (($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryData'} // java::lang::Object::jload('org::allbinary::business::category::CategoryData'))->getInstance()->{NAME} // 'null') . "=" . ($self->{childCategoryInterface}->getPath() // 'null');
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF("Deleting", $self, "delete()");
            }
            $self->{categoryLoaderInterface}->delete($self->{categoryInterface}, $self->{childCategoryInterface});
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, "delete()");
            }
            return $success;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            try {
                my $error = "Failed to remove category: " . ($self->{childCategoryInterface}->getPath() // 'null');
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                    $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "delete()", $e);
                }
                return $error;
            } catch ($jexception) {
                $jexception = java::lang::Throwable::jwrap($jexception);
                if ($jexception->isa('java::lang::Exception')) { my $e2 = $jexception;
                my $error = "Failed to remove category and show the path of the failed category";
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                    $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "delete()", $e2);
                }
                return $error;
                } else { die $jexception; }
        }
            } else { die $jexception; }}
}


sub viewCategory {
    my ($self) = @_;
    return $self->SUPER::viewCategory(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::viewCategory');
        try {
            my $document = ($java::lang::Object::jloaded{'org::allbinary::business::category::CategoryComponent'} // java::lang::Object::jload('org::allbinary::business::category::CategoryComponent'))->new($self->{childCategoryInterface})->toXmlDoc();
            my $xmlString = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString($document);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($xmlString, $self, "viewCategory()");
            }
            return $xmlString;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to get Category";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "viewCategory()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


sub viewCategories {
    my ($self) = @_;
    return $self->SUPER::viewCategories(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::viewCategories');
        try {
            my $success = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, "viewCategories()");
            }
            return $success;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to view Categories table";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "viewCategories()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        try {
            my $success = "New Item Successfully added";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, "update()");
            }
            return $success;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to add Item";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "update()", $e);
            }
            return $error;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::HashMap ();
# use java::util::Map ();
use java::util::Set ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::jsp::PageContext ();
# lazy: use org::allbinary::business::category::CategoryComponent ();
# lazy: use org::allbinary::business::category::CategoryData ();
# lazy: use org::allbinary::business::category::CategoryInterface ();
# lazy: use org::allbinary::business::category::store::StoreCategoryFactory ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontFactory ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::data::tree::category::CategoryLoaderFactory ();
# lazy: use org::allbinary::data::tree::category::CategoryLoaderInterface ();
# lazy: use org::allbinary::data::tree::dom::DomNodeHelper ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::allbinary::data::tree::dom::document::XmlDocumentHelper ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoBasic ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use admin::taghelpers::ModifyTable ();

1;

