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

package views::admin::inventory::listings::ProductListing;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','views::admin::inventory::listings::ProductListingInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{directory} = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::directory::Directory'} // java::lang::Object::jload('org::allbinary::logic::io::file::directory::Directory'))->getInstance();
    $self->{basicItemData} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItemData'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItemData'))->getInstance();
    $self->{storeFronts} = undef unless exists $self->{storeFronts};
    $self->{staticPages} = undef unless exists $self->{staticPages};
    $self->{inventory} = undef unless exists $self->{inventory};
    $self->{searchRequest} = undef unless exists $self->{searchRequest};
    $self->{INVENTORY} = ".InventoryView";
}


sub new {
    my ($class, $searchRequest) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{searchRequest} = $searchRequest;
        $self->{storeFronts} = ($java::lang::Object::jloaded{'org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntity'} // java::lang::Object::jload('org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntity'))->new();
        $self->{staticPages} = ($java::lang::Object::jloaded{'org::allbinary::data::tables::staticpages::StaticPagesEntity'} // java::lang::Object::jload('org::allbinary::data::tables::staticpages::StaticPagesEntity'))->new();
        $self->{inventory} = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntity'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntity'))->new();
    return $self;
}


# throws Exception
sub getHashSet {
    my ($self, $storeFront) = @_;
        my $inventoryColumnUtil = 'views::generic::inventory::InventoryColumnUtil'->getInstance();
        my $keywords = $inventoryColumnUtil->getColumnWhereLike($self->{inventory}, $storeFront->getCategoryPath(), $self->{basicItemData}->{KEYWORDS});
        my $subStoreVector = $storeFront->getSubStores();
        my $size = $subStoreVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $subStore = $subStoreVector->get($index);
            my $substoreKeywords = $inventoryColumnUtil->getColumnWhereLike($self->{inventory}, (($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR} // 'null') . ($subStore // 'null'), $self->{basicItemData}->{CATEGORY});
            $keywords->addAllList($substoreKeywords);
        }
        my $uniqueTokens = ($java::lang::Object::jloaded{'org::allbinary::logic::string::tokens::UniqueTokens'} // java::lang::Object::jload('org::allbinary::logic::string::tokens::UniqueTokens'))->new();
        my $keywordHashSet = $uniqueTokens->getWhithoutDashesAndSkipNumberOnlyTokens($keywords);
        return $keywordHashSet;
}


# throws Exception
sub savePage {
    my ($self, $file, $data) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{STATICPAGEGENERATIONLOGGING})) {
            $self->{logUtil}->putF("Creating File: " . ($file // 'null'), $self, "generateAll()");
        }
        my $newFile = ($java::lang::Object::jloaded{'org::allbinary::logic::io::file::AbFile'} // java::lang::Object::jload('org::allbinary::logic::io::file::AbFile'))->createAbFile($file);
        if ($newFile->exists()) {
            $newFile->delete();
        }
        $newFile->createNewFile();
        if ($newFile->exists()) {
            my $idOutData = ($java::lang::Object::jloaded{'org::allbinary::logic::io::DataOutputStreamFactory'} // java::lang::Object::jload('org::allbinary::logic::io::DataOutputStreamFactory'))->getInstance()->getInstanceForAbFile($newFile);
            $idOutData->writeBytes($data);
            $idOutData->flush();
            ($java::lang::Object::jloaded{'org::allbinary::logic::io::StreamUtil'} // java::lang::Object::jload('org::allbinary::logic::io::StreamUtil'))->getInstance()->close($idOutData);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{STATICPAGEGENERATIONLOGGING})) {
                $self->{logUtil}->putF("Wrote Total Bytes: " . java::lang::Object::jstring_call($newFile, 'length'), $self, "generateAll()");
            }
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "Could Not Create: " . ($file // 'null'));
        }
}


# throws Exception
sub create {
    my ($self, $keywordData, $keywordFilenameHashMap, $vector, $staticPath) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $hashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::string::SpecialCharacterUtil'} // java::lang::Object::jload('org::allbinary::logic::string::SpecialCharacterUtil'))->getHashMap();
        $hashMap->put(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE}, ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
        my $pageName = ($java::lang::Object::jloaded{'org::allbinary::logic::string::regex::replace::Replace'} // java::lang::Object::jload('org::allbinary::logic::string::regex::replace::Replace'))->new($hashMap)->all($keywordData);
        my $searchParams = $self->{searchRequest}->getParams();
        $searchParams->add($self->{basicItemData}->{KEYWORDS}, $keywordData);
        $searchParams->setStartPage(($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance()->{ZERO});
        $self->{searchRequest}->setParams($searchParams);
        $self->{searchRequest}->setFileBaseName($pageName);
        my $abeClientInformation = ($java::lang::Object::jloaded{'org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'} // java::lang::Object::jload('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory'))->getInstance();
        my $inventorySearchUtil = 'views::generic::inventory::InventorySearchUtil'->getInstance();
        my $productListingPages = $inventorySearchUtil->search($abeClientInformation, $self->{searchRequest}, $vector);
        for (my $index = 0; $index < scalar(@{$productListingPages}); $index++) {
            if (!defined($productListingPages->[$index])) {
                last;
            }
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{STATICPAGEGENERATIONLOGGING})) {
                $self->{logUtil}->putF("Saving Listing: " . $index, $self, "generateAll()");
            }
            my $indexStr = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
            if ($index > 0) {
                $indexStr = ("" . ($index));
            }
            $keywordFilenameHashMap->put($keywordData, ($pageName // 'null') . ($indexStr // 'null'));
            $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
            $stringBuffer->append(java::lang::Object::jstring($staticPath));
            $stringBuffer->append($pageName);
            $stringBuffer->append($indexStr);
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{EXTENSION_SEP});
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::InputOutputTypeData'} // java::lang::Object::jload('org::allbinary::logic::io::InputOutputTypeData'))->getInstance()->{DEFAULT});
            my $file = java::lang::Object::jstring($stringBuffer);
            if (!($self->{directory}->create($staticPath))) {
                die java::lang::Throwable::jnew('java::lang::Exception', "Could Not Create Directory: " . ($staticPath // 'null'));
            }
            $self->savePage($file, $productListingPages->[$index]);
        }
}


sub addStaticPageInfoToDatabase {
    my ($self, $storeFront, $keywordFilenameHashMap) = @_;
        my $keywordHashSet = $keywordFilenameHashMap->keySet();
        my $keywordArray = $keywordHashSet->toArray();
        my $size = scalar(@{$keywordArray});
        for (my $index = 0; $index < $size; $index++) {
            my $insertVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            my $keywordData = $keywordArray->[$index];
            my $fileName = $keywordFilenameHashMap->get($keywordData);
            $insertVector->add($storeFront->getName());
            $insertVector->add($keywordData);
            $insertVector->add($fileName);
            $self->{staticPages}->insert($insertVector);
        }
}


# throws Exception
sub generateAll_j0 {
    my ($self) = @_;
        try {
            my $storeFront = $self->{searchRequest}->getStoreFront();
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::globals::URLGLOBALS'} // java::lang::Object::jload('org::allbinary::globals::URLGLOBALS'))->getWebappPath());
            $stringBuffer->append($storeFront->getName());
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPathData'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPathData'))->getInstance()->{SEPARATOR});
            $stringBuffer->append($storeFront->getStaticPath());
            my $staticPath = ($java::lang::Object::jloaded{'org::allbinary::logic::io::path::AbPath'} // java::lang::Object::jload('org::allbinary::logic::io::path::AbPath'))->new(java::lang::Object::jstring($stringBuffer), ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING});
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{STATICPAGEGENERATIONLOGGING})) {
                $self->{logUtil}->putF("Store Static Pages Path: " . ($staticPath // 'null'), $self, "generateAll()");
            }
            my $keywordHashSet = $self->getHashSet($storeFront);
            my $keywordArray = $keywordHashSet->toArray();
            my $size = scalar(@{$keywordArray});
            my $keywordFilenameHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
            if ($size == 0) {
                $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                $stringBuffer->append("Products For ");
                $stringBuffer->append($storeFront->getName());
                $stringBuffer->append(" Store Not Found");
                return java::lang::Object::jstring($stringBuffer);
            }
            my $inventorySearchUtil = 'views::generic::inventory::InventorySearchUtil'->getInstance();
            my $vector = $inventorySearchUtil->getBasicItemIdColumn($self->{searchRequest});
            for (my $index = 0; $index < $size; $index++) {
                my $keywordData = $keywordArray->[$index];
                if (length($keywordData) > 1) {
                    $self->create($keywordData, $keywordFilenameHashMap, $vector, $staticPath);
                }
            }
            $self->addStaticPageInfoToDatabase($storeFront, $keywordFilenameHashMap);
            $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
            $stringBuffer->append("Static Files Generated Successfully For ");
            $stringBuffer->append($storeFront->getName());
            $stringBuffer->append(" it used packages ");
            $stringBuffer->append($storeFront->getPackageLocation());
            $stringBuffer->append($self->{INVENTORY});
            return java::lang::Object::jstring($stringBuffer);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}


# throws Exception
sub generateAll_j1 {
    my ($self, $storeName) = @_;
        try {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            if (defined($storeName)) {
                if (($storeName cmp ($org::allbinary::globals::GLOBALS2::GENERATEALLSTORES // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'GENERATEALLSTORES'))) != 0) {
                    $self->{searchRequest}->setStoreFront($self->{storeFronts}->getStoreFrontInterface($storeName));
                    $stringBuffer->append($self->generateAll());
                    $stringBuffer->append("<br />");
                } else {
                    my $storeFrontVector = $self->{storeFronts}->getStoreFrontNames();
                    my $size = $storeFrontVector->size();
                    for (my $index = 0; $index < $size; $index++) {
                        $storeName = $storeFrontVector->get($index);
                        $self->{searchRequest}->setStoreFront($self->{storeFronts}->getStoreFrontInterface($storeName));
                        $stringBuffer->append($self->generateAll());
                        $stringBuffer->append("<br />");
                    }
                }
            } else {
                return "Generation Failed No Store Specified<br/>";
            }
            $stringBuffer->append("All Static Pages Generated<br/>");
            return java::lang::Object::jstring($stringBuffer);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            die $e;
            } else { die $jexception; }}
}

sub generateAll {
    my ($invocant, @arguments) = @_;
    return generateAll_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return generateAll_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method generateAll takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
use java::util::HashMap ();
use java::util::HashSet ();
use java::util::Set ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItemData ();
# lazy: use org::allbinary::data::tables::context::module::storefronts::StoreFrontsEntity ();
# lazy: use org::allbinary::data::tables::staticpages::StaticPagesEntity ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntity ();
use org::allbinary::globals::GLOBALS2 ();
# lazy: use org::allbinary::globals::URLGLOBALS ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::control::search::SearchParams ();
# lazy: use org::allbinary::logic::control::search::SearchRequest ();
# lazy: use org::allbinary::logic::io::AbDataOutputStream ();
# lazy: use org::allbinary::logic::io::DataOutputStreamFactory ();
# lazy: use org::allbinary::logic::io::InputOutputTypeData ();
# lazy: use org::allbinary::logic::io::StreamUtil ();
# lazy: use org::allbinary::logic::io::file::AbFile ();
# lazy: use org::allbinary::logic::io::file::directory::Directory ();
# lazy: use org::allbinary::logic::io::path::AbPath ();
# lazy: use org::allbinary::logic::io::path::AbPathData ();
# lazy: use org::allbinary::logic::string::SpecialCharacterUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::regex::replace::Replace ();
# lazy: use org::allbinary::logic::string::tokens::UniqueTokens ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory ();
# lazy: use org::allbinary::string::CommonPhoneStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::util::BasicArrayList ();
use views::generic::inventory::InventoryColumnUtil ();
use views::generic::inventory::InventorySearchUtil ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use views::admin::inventory::listings::ProductListingInterface ();

1;

