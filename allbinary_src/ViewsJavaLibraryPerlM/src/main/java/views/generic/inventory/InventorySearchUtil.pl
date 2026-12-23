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

package views::generic::inventory::InventorySearchUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'views::generic::inventory::InventorySearchUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{commonPhoneStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonPhoneStrings'} // java::lang::Object::jload('org::allbinary::string::CommonPhoneStrings'))->getInstance();
    $self->{basicItemData} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItemData'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItemData'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $views::generic::inventory::InventorySearchUtil::instance;
}


# throws Exception
sub getBasicItemIdColumn {
    my ($self, $searchRequest) = @_;
        my $inventoryEntityInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'))->getInstance()->getInventoryEntityInstance();
        my $storeFrontInterface = $searchRequest->getStoreFront();
        my $inventorySearchUtil = 'views::generic::inventory::InventoryColumnUtil'->getInstance();
        my $column = $inventorySearchUtil->getColumnWhereLike($inventoryEntityInterface, $storeFrontInterface->getCategoryPath(), $self->{basicItemData}->{ID});
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRODUCTSEARCHLOGGING})) {
            $self->{logUtil}->putF("Number Of Items Found: " . $column->size(), $self, "search");
        }
        my $subStoreVector = $storeFrontInterface->getSubStores();
        my $size = $subStoreVector->size();
        for (my $index = 0; $index < $size; $index++) {
            my $subStore = $subStoreVector->get($index);
            my $substoreIdColumn = $inventorySearchUtil->getColumnWhereLike($inventoryEntityInterface, $subStore, $self->{basicItemData}->{ID});
            $column->addAllList($substoreIdColumn);
        }
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRODUCTSEARCHLOGGING})) {
            $self->{logUtil}->putF("Number Of Items Found Including SubStores: " . $column->size(), $self, "search");
        }
        return $column;
}


# throws Exception
sub getNoResults {
    my ($self, $viewDocumentInterface, $inventoryNode) = @_;
        $inventoryNode->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($viewDocumentInterface->getDoc(), ($org::allbinary::logic::control::search::SearchData::TOTAL_NUMBER_PAGES // java::lang::Object::jstatic('org::allbinary::logic::control::search::SearchData', 'TOTAL_NUMBER_PAGES')), $self->{commonPhoneStrings}->{ZERO}));
        $inventoryNode->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($viewDocumentInterface->getDoc(), ($org::allbinary::logic::control::search::SearchData::TOTAL_NUMBER_ITEMS // java::lang::Object::jstatic('org::allbinary::logic::control::search::SearchData', 'TOTAL_NUMBER_ITEMS')), $self->{commonPhoneStrings}->{ZERO}));
        my $success = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString($viewDocumentInterface->getDoc());
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRODUCTSEARCHLOGGING})) {
            $self->{logUtil}->putF("No Results Xml: " . ($success // 'null'), $self, "search");
        }
        return $success;
}


sub search {
    my ($self, $abeClientInformation, $searchRequest, $column) = @_;
        try {
            my $inventoryEntityInterface = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'))->getInstance()->getInventoryEntityInstance();
            my $searchParams = $searchRequest->getParams();
            my $startPage = int($searchParams->getStartPageInt() // java::lang::Object::jnpe());
            my $endPage = int($searchParams->getEndPageInt() // java::lang::Object::jnpe());
            my $pageLength = int($searchParams->getLengthInt() // java::lang::Object::jnpe());
            my $savedPagesInRange = 0;
            my $columnValueHashMap = $searchParams->get();
            my $keyword = ($java::lang::Object::jloaded{'org::allbinary::logic::string::regex::replace::Replace'} // java::lang::Object::jload('org::allbinary::logic::string::regex::replace::Replace'))->new("-", ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE})->all($columnValueHashMap->get($self->{basicItemData}->{KEYWORDS}));
            if (($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($keyword)) {
                return undef;
            }
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            if ($startPage >= 0) {
                if ($pageLength == 0) {
                    $pageLength = ($org::allbinary::logic::control::search::SearchData::DEFAULT_PAGE_LENGTH // java::lang::Object::jstatic('org::allbinary::logic::control::search::SearchData', 'DEFAULT_PAGE_LENGTH'));
                }
                my $MAXPAGES = 100;
                my $productListingPages = [(undef) x ($MAXPAGES)];
                my $documents = [(undef) x ($MAXPAGES)];
                my $inventoryNodes = [(undef) x ($MAXPAGES)];
                $keyword = uc($keyword);
                my $lastPage = -1;
                my $numberOfResultsOnCurrentPage = 0;
                my $numberOfResults = 0;
                my $viewDocumentInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::data::TransformStoreDocumentFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::data::TransformStoreDocumentFactory'))->getInstance($searchRequest);
                my $inventoryNode = $viewDocumentInterface->getDoc()->createElement(($org::allbinary::business::user::commerce::inventory::InventoryData::INVENTORY // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::InventoryData', 'INVENTORY')));
                $viewDocumentInterface->getBaseNode()->appendChild($inventoryNode);
                $inventoryNode->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($viewDocumentInterface->getDoc(), ($org::allbinary::logic::control::search::SearchData::PAGE // java::lang::Object::jstatic('org::allbinary::logic::control::search::SearchData', 'PAGE')), java::lang::Object::jstring($startPage)));
                if (defined($searchRequest->getFileBaseName())) {
                    $inventoryNode->appendChild($searchRequest->getFileBaseNameNode($viewDocumentInterface->getDoc()));
                }
                my $currentPage = -1;
                my $size = $column->size();
                for (my $index = 0; $index < $size; $index++) {
                    my $product = ("" . $column->get($index));
                    my $itemInterface = $inventoryEntityInterface->getItem($product);
                    my $keywords = $itemInterface->getKeywords();
                    $keywords = uc($keywords);
                    if (index($keywords, $keyword) != -1) {
                        if ((((($currentPage + 1) & 4294967295) ^ 2147483648) - 2147483648) >= $startPage && (((($currentPage + 1) & 4294967295) ^ 2147483648) - 2147483648) <= $endPage) {
                            my $itemNode = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItemView'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItemView'))->new($itemInterface, ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new())->toXmlNode($viewDocumentInterface->getDoc());
                            $itemNode->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($viewDocumentInterface->getDoc(), ($org::allbinary::business::user::commerce::inventory::basket::BasketData::ITEMTOTALINBASKET // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::basket::BasketData', 'ITEMTOTALINBASKET')), $self->{commonPhoneStrings}->{ONE}));
                            $inventoryNode->appendChild($itemNode->cloneNode(1));
                        }
                        $currentPage = (((((((((int(((((($numberOfResults + 1) & 4294967295) ^ 2147483648) - 2147483648)) / $pageLength)) & 4294967295) ^ 2147483648) - 2147483648)) - 1) & 4294967295) ^ 2147483648) - 2147483648);
                        (++$numberOfResultsOnCurrentPage > 2147483647 && ($numberOfResultsOnCurrentPage = -2147483648));
                        if ($lastPage < $currentPage) {
                            if ($currentPage >= $startPage && $currentPage <= $endPage) {
                                $inventoryNode->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($viewDocumentInterface->getDoc(), ($org::allbinary::logic::control::search::SearchData::TOTAL_NUMBER_ITEMS_ON_THIS_PAGE // java::lang::Object::jstatic('org::allbinary::logic::control::search::SearchData', 'TOTAL_NUMBER_ITEMS_ON_THIS_PAGE')), java::lang::Object::jstring($numberOfResultsOnCurrentPage)));
                                $documents->[$currentPage] = $viewDocumentInterface->getDoc();
                                $inventoryNodes->[$currentPage] = $inventoryNode;
                                (++$savedPagesInRange > 2147483647 && ($savedPagesInRange = -2147483648));
                                $viewDocumentInterface = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::data::TransformStoreDocumentFactory'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::data::TransformStoreDocumentFactory'))->getInstance($searchRequest);
                                $inventoryNode = $viewDocumentInterface->getDoc()->createElement(($org::allbinary::business::user::commerce::inventory::InventoryData::INVENTORY // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::InventoryData', 'INVENTORY')));
                                $viewDocumentInterface->getBaseNode()->appendChild($inventoryNode);
                                $inventoryNode->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($viewDocumentInterface->getDoc(), ($org::allbinary::logic::control::search::SearchData::PAGE // java::lang::Object::jstatic('org::allbinary::logic::control::search::SearchData', 'PAGE')), java::lang::Object::jstring((((($currentPage + 1) & 4294967295) ^ 2147483648) - 2147483648))));
                                if (defined($searchRequest->getFileBaseName())) {
                                    $inventoryNode->appendChild($searchRequest->getFileBaseNameNode($viewDocumentInterface->getDoc()));
                                }
                            }
                            $lastPage = $currentPage;
                            $numberOfResultsOnCurrentPage = 0;
                        }
                        (++$numberOfResults > 2147483647 && ($numberOfResults = -2147483648));
                        if ($lastPage >= (((($MAXPAGES - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
                            last;
                        }
                    }
                }
                if ($numberOfResultsOnCurrentPage > 0 && ((((($currentPage + 1) & 4294967295) ^ 2147483648) - 2147483648) >= $startPage && (((($currentPage + 1) & 4294967295) ^ 2147483648) - 2147483648) <= $endPage)) {
                    $inventoryNode->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($viewDocumentInterface->getDoc(), ($org::allbinary::logic::control::search::SearchData::TOTAL_NUMBER_ITEMS_ON_THIS_PAGE // java::lang::Object::jstatic('org::allbinary::logic::control::search::SearchData', 'TOTAL_NUMBER_ITEMS_ON_THIS_PAGE')), java::lang::Object::jstring((((($numberOfResultsOnCurrentPage - 1) & 4294967295) ^ 2147483648) - 2147483648))));
                    $documents->[$lastPage + 1] = $viewDocumentInterface->getDoc();
                    $inventoryNodes->[$lastPage + 1] = $inventoryNode;
                    (++$savedPagesInRange > 2147483647 && ($savedPagesInRange = -2147483648));
                }
                if ($numberOfResultsOnCurrentPage > 0) {
                    (++$lastPage > 2147483647 && ($lastPage = -2147483648));
                }
                if ($endPage > (((($MAXPAGES - 1) & 4294967295) ^ 2147483648) - 2147483648)) {
                    $endPage = (((($MAXPAGES - 1) & 4294967295) ^ 2147483648) - 2147483648);
                }
                for (my $index = $startPage; $index <= $endPage; $index++) {
                    if ($index <= $lastPage) {
                        my $tempDocument = $documents->[$index];
                        $inventoryNodes->[$index]->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($tempDocument, ($org::allbinary::logic::control::search::SearchData::TOTAL_NUMBER_PAGES // java::lang::Object::jstatic('org::allbinary::logic::control::search::SearchData', 'TOTAL_NUMBER_PAGES')), java::lang::Object::jstring((((($lastPage + 1) & 4294967295) ^ 2147483648) - 2147483648))));
                        $inventoryNodes->[$index]->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($tempDocument, ($org::allbinary::logic::control::search::SearchData::TOTAL_NUMBER_ITEMS // java::lang::Object::jstatic('org::allbinary::logic::control::search::SearchData', 'TOTAL_NUMBER_ITEMS')), java::lang::Object::jstring($numberOfResults)));
                        for (my $pageIndex = 0; $pageIndex <= $lastPage; $pageIndex++) {
                            $stringBuffer->delete(0, java::lang::Object::jstring_call($stringBuffer, 'length'));
                            $stringBuffer->append($searchRequest->getFileBaseName());
                            if (java::lang::Object::jstring_call($stringBuffer, 'length') > 0) {
                                if ($pageIndex != 0) {
                                    $stringBuffer->append(("" . ($pageIndex)));
                                }
                                $inventoryNodes->[$index]->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($tempDocument, ($org::allbinary::logic::control::search::SearchData::PAGE_INFO // java::lang::Object::jstatic('org::allbinary::logic::control::search::SearchData', 'PAGE_INFO')), ("" . ($pageIndex)), java::lang::Object::jstring($stringBuffer)));
                            } else {
                                $inventoryNodes->[$index]->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($tempDocument, ($org::allbinary::logic::control::search::SearchData::PAGE_INFO // java::lang::Object::jstatic('org::allbinary::logic::control::search::SearchData', 'PAGE_INFO')), ("" . ($pageIndex)), ($org::allbinary::logic::control::search::SearchData::SEARCH // java::lang::Object::jstatic('org::allbinary::logic::control::search::SearchData', 'SEARCH'))));
                            }
                        }
                        my $success = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::XmlDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::XmlDocumentHelper'))->toString($tempDocument);
                        $productListingPages->[$index] = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::StoreTransformer'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::StoreTransformer'))->new($abeClientInformation, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoHttpSearch'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoHttpSearch'))->new($searchRequest))->translate($success);
                    }
                }
                if ($savedPagesInRange == 0) {
                    my $result = $self->getNoResults($viewDocumentInterface, $inventoryNode);
                    $productListingPages->[0] = ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::StoreTransformer'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::StoreTransformer'))->new($abeClientInformation, ($java::lang::Object::jloaded{'org::allbinary::logic::visual::transform::info::TransformInfoHttpSearch'} // java::lang::Object::jload('org::allbinary::logic::visual::transform::info::TransformInfoHttpSearch'))->new($searchRequest))->translate($result);
                }
                return $productListingPages;
            } else {
                return undef;
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRODUCTSEARCHLOGGINGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "search", $e);
            }
            return undef;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontInterface ();
use org::allbinary::business::user::commerce::inventory::InventoryData ();
use org::allbinary::business::user::commerce::inventory::basket::BasketData ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItemData ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItemView ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::ItemInterface ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntity ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::data::tree::dom::document::XmlDocumentHelper ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::control::search::SearchData ();
# lazy: use org::allbinary::logic::control::search::SearchParams ();
# lazy: use org::allbinary::logic::control::search::SearchRequest ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::logic::string::regex::replace::Replace ();
# lazy: use org::allbinary::logic::system::security::licensing::AbeClientInformationInterface ();
# lazy: use org::allbinary::logic::visual::transform::StoreTransformer ();
# lazy: use org::allbinary::logic::visual::transform::data::TransformDocumentInterface ();
# lazy: use org::allbinary::logic::visual::transform::data::TransformStoreDocumentFactory ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoHttpSearch ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::string::CommonPhoneStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use views::generic::inventory::InventoryColumnUtil ();

1;

