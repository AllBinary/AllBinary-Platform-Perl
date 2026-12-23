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

package views::admin::orderhistory::DateRangeOrderHistoryView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'views::business::context::modules::storefront::HttpStoreComponentView','org::allbinary::logic::control::validate::ValidationComponentInterface','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{VIEWALLORDERS} = "View All";
    $self->{VIEWORDERSINLASTHOUR} = "Last Hour";
    $self->{VIEWORDERSINLASTDAY} = "Last Day";
    $self->{VIEWORDERSINLASTWEEK} = "Last Week";
    $self->{VIEWORDERSINLAST30DAYS} = "30 Days";
    $self->{request} = undef unless exists $self->{request};
    $self->{shipped} = undef unless exists $self->{shipped};
    $self->{partiallyShipped} = undef unless exists $self->{partiallyShipped};
    $self->{processing} = undef unless exists $self->{processing};
    $self->{preprocessing} = undef unless exists $self->{preprocessing};
    $self->{cancelled} = undef unless exists $self->{cancelled};
    $self->{dateType} = undef unless exists $self->{dateType};
    $self->{toDate} = undef unless exists $self->{toDate};
    $self->{fromDate} = undef unless exists $self->{fromDate};
    $self->{fromYear} = undef unless exists $self->{fromYear};
    $self->{fromMonth} = undef unless exists $self->{fromMonth};
    $self->{fromDay} = undef unless exists $self->{fromDay};
    $self->{fromHour} = undef unless exists $self->{fromHour};
    $self->{toYear} = undef unless exists $self->{toYear};
    $self->{toMonth} = undef unless exists $self->{toMonth};
    $self->{toDay} = undef unless exists $self->{toDay};
    $self->{toHour} = undef unless exists $self->{toHour};
    $self->{command} = undef unless exists $self->{command};
    $self->{ON} = "on";
    $self->{MAXLEN} = 15;
}


sub new {
    my ($class, $transformInfoInterface) = @_;
    my $self = $class->SUPER::new($transformInfoInterface);
    _init_fields($self);
        # super(...) made $self above
        $self->{request} = $self->getPageContext()->getRequest();
        $self->getFormData();
    return $self;
}


sub getFormData {
    my ($self) = @_;
    return $self->SUPER::getFormData(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFormData');
        $self->{dateType} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::DATETYPE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'DATETYPE')));
        $self->{preprocessing} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PREPROCESSINGNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PREPROCESSINGNAME')));
        $self->{shipped} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SHIPPEDNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SHIPPEDNAME')));
        $self->{partiallyShipped} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PARTIALLYSHIPPEDNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PARTIALLYSHIPPEDNAME')));
        $self->{processing} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PROCESSINGNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PROCESSINGNAME')));
        $self->{cancelled} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::CANCELLEDNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'CANCELLEDNAME')));
        $self->{fromYear} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::FROMYEAR // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'FROMYEAR')));
        $self->{fromMonth} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::FROMMONTH // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'FROMMONTH')));
        $self->{fromDay} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::FROMDAY // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'FROMDAY')));
        $self->{fromHour} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::FROMHOUR // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'FROMHOUR')));
        $self->{toYear} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TOYEAR // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TOYEAR')));
        $self->{toMonth} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TOMONTH // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TOMONTH')));
        $self->{toDay} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TODAY // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TODAY')));
        $self->{toHour} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TOHOUR // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TOHOUR')));
        $self->{command} = $self->{request}->getParameter(($org::allbinary::globals::GLOBALS2::ADMINCOMMAND // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'ADMINCOMMAND')));
}


sub addDomNodeInterfaces {
    my ($self) = @_;
    return $self->SUPER::addDomNodeInterfaces(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::addDomNodeInterfaces');
        $self->addDomNodeInterface($self);
}


# throws Exception
sub view {
    my ($self) = @_;
    return $self->SUPER::view(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::view');
        try {
            $self->addDomNodeInterfaces();
            return $self->SUPER::view();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{TAGHELPERERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "view()", $e);
            }
            die $e;
            } else { die $jexception; }}
}


sub toXmlNode {
    my ($self, $document) = @_;
    return $self->SUPER::toXmlNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toXmlNode');
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Attempt to View orders in (fromDate=");
                $stringBuffer->append($self->{fromDate});
                $stringBuffer->append(",toDate=");
                $stringBuffer->append($self->{toDate});
                $stringBuffer->append(") and status");
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, "view");
            }
            my $node = $document->createElement(($org::allbinary::business::user::commerce::inventory::order::OrderData::ORDERS // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderData', 'ORDERS')));
            if (defined($self->{preprocessing}) && ($self->{preprocessing} cmp $self->{ON}) == 0) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    $self->{logUtil}->putF("Adding Preprocessing Orders", $self, "toXmlNode");
                }
                my $orderHistoryVector = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory'))->getInstance()->getOrders(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PREPROCESSING // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PREPROCESSING')), $self->{fromDate}, $self->{toDate});
                my $size = $orderHistoryVector->size();
                for (my $index = 0; $index < $size; $index++) {
                    my $orderHistory = $orderHistoryVector->get($index);
                    $node->appendChild($orderHistory->toXmlNode($document));
                }
            }
            if (defined($self->{shipped}) && ($self->{shipped} cmp $self->{ON}) == 0) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    $self->{logUtil}->putF("Adding Shipped Orders", $self, "toXmlNode");
                }
                my $orderHistoryVector = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory'))->getInstance()->getOrders(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SHIPPED // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SHIPPED')), $self->{fromDate}, $self->{toDate});
                my $size = $orderHistoryVector->size();
                for (my $index = 0; $index < $size; $index++) {
                    my $orderHistory = $orderHistoryVector->get($index);
                    $node->appendChild($orderHistory->toXmlNode($document));
                }
            }
            if (defined($self->{partiallyShipped}) && ($self->{partiallyShipped} cmp $self->{ON}) == 0) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    $self->{logUtil}->putF("Adding Partially Shipped Orders", $self, "toDomNode");
                }
                my $orderHistoryVector = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory'))->getInstance()->getOrders(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PARTIALLYSHIPPED // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PARTIALLYSHIPPED')), $self->{fromDate}, $self->{toDate});
                my $size = $orderHistoryVector->size();
                for (my $index = 0; $index < $size; $index++) {
                    my $orderHistory = $orderHistoryVector->get($index);
                    $node->appendChild($orderHistory->toXmlNode($document));
                }
            }
            if (defined($self->{processing}) && ($self->{processing} cmp $self->{ON}) == 0) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    $self->{logUtil}->putF("Adding Processing Orders", $self, "toXmlNode");
                }
                my $orderHistoryVector = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory'))->getInstance()->getOrders(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PROCESSING // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PROCESSING')), $self->{fromDate}, $self->{toDate});
                my $size = $orderHistoryVector->size();
                for (my $index = 0; $index < $size; $index++) {
                    my $orderHistory = $orderHistoryVector->get($index);
                    $node->appendChild($orderHistory->toXmlNode($document));
                }
            }
            if (defined($self->{cancelled}) && ($self->{cancelled} cmp $self->{ON}) == 0) {
                if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                    $self->{logUtil}->putF("Adding Cancelled Orders", $self, "view");
                }
                my $orderHistoryVector = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory'))->getInstance()->getOrders(($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::CANCELLED // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'CANCELLED')), $self->{fromDate}, $self->{toDate});
                my $size = $orderHistoryVector->size();
                for (my $index = 0; $index < $size; $index++) {
                    my $orderHistory = $orderHistoryVector->get($index);
                    $node->appendChild($orderHistory->toXmlNode($document));
                }
            }
            $node->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PREPROCESSINGNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PREPROCESSINGNAME')), ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PREPROCESSING // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PREPROCESSING'))));
            $node->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PROCESSINGNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PROCESSINGNAME')), ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PROCESSING // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PROCESSING'))));
            $node->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::CANCELLEDNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'CANCELLEDNAME')), ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::CANCELLED // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'CANCELLED'))));
            $node->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PARTIALLYSHIPPEDNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PARTIALLYSHIPPEDNAME')), ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::PARTIALLYSHIPPED // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'PARTIALLYSHIPPED'))));
            $node->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SHIPPEDNAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SHIPPEDNAME')), ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::SHIPPED // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'SHIPPED'))));
            $node->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, ($org::allbinary::globals::GLOBALS2::VIEWNAME // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'VIEWNAME')), ($org::allbinary::globals::GLOBALS2::VIEW // java::lang::Object::jstatic('org::allbinary::globals::GLOBALS2', 'VIEW'))));
            return $node;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{XSLLOGGINGERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{FAILURE}, $self, "toXmlNode", $e);
            }
            return undef;
            } else { die $jexception; }}
}


sub isValid {
    my ($self) = @_;
    return $self->SUPER::isValid(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::isValid');
        try {
            my $isValid = 1;
            if (!defined($self->{dateType}) || (($self->{dateType} cmp ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TYPELONG // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TYPELONG'))) != 0 && ($self->{dateType} cmp ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TYPECAESAR // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TYPECAESAR'))) != 0)) {
                $isValid = 0;
            }
            if (defined($self->{dateType})) {
                if (($self->{dateType} cmp ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TYPELONG // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TYPELONG'))) == 0) {
                    my $calendar = 'java::util::Calendar'->getInstance();
                    my $currentTime = $calendar->getTimeInMillis();
                    my $rangeDate = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
                    if (($self->{command} cmp $self->{VIEWORDERSINLASTHOUR}) == 0) {
                        my $oneHour = do { use integer; do { use integer; 60 * 60 } * 1000 };
                        $rangeDate = java::lang::Object::jstring($oneHour);
                    } elsif (($self->{command} cmp $self->{VIEWORDERSINLASTDAY}) == 0) {
                        my $oneDay = do { use integer; do { use integer; do { use integer; 24 * 60 } * 60 } * 1000 };
                        $rangeDate = java::lang::Object::jstring($oneDay);
                    } elsif (($self->{command} cmp $self->{VIEWORDERSINLASTWEEK}) == 0) {
                        my $oneWeek = do { use integer; do { use integer; do { use integer; do { use integer; 7 * 24 } * 60 } * 60 } * 1000 };
                        $rangeDate = java::lang::Object::jstring($oneWeek);
                    } elsif (($self->{command} cmp $self->{VIEWORDERSINLAST30DAYS}) == 0) {
                        my $thirtyDays = do { use integer; do { use integer; do { use integer; do { use integer; 30 * 24 } * 60 } * 60 } * 1000 };
                        $rangeDate = java::lang::Object::jstring($thirtyDays);
                    } elsif (($self->{command} cmp $self->{VIEWALLORDERS}) == 0) {
                        $rangeDate = java::lang::Object::jstring($currentTime);
                    }
                    my $rangeDateLong = int($rangeDate // java::lang::Object::jnpe());
                    $self->{fromDate} = java::lang::Object::jstring(do { use integer; $currentTime - $rangeDateLong });
                    my $time = ("" . java::lang::Object::jstring($currentTime));
                    $self->{toDate} = $time;
                } elsif (($self->{dateType} cmp ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TYPECAESAR // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TYPECAESAR'))) == 0) {
                    my $calendar = 'java::util::Calendar'->getInstance();
                    ($java::lang::Object::jloaded{'org::allbinary::time::TimeUtil'} // java::lang::Object::jload('org::allbinary::time::TimeUtil'))->getInstance()->setCalendar($calendar, $self->{fromYear}, $self->{fromMonth}, $self->{fromDay}, $self->{fromHour});
                    $self->{fromDate} = java::lang::Object::jstring($calendar->getTimeInMillis());
                    ($java::lang::Object::jloaded{'org::allbinary::time::TimeUtil'} // java::lang::Object::jload('org::allbinary::time::TimeUtil'))->getInstance()->setCalendar($calendar, $self->{toYear}, $self->{toMonth}, $self->{toDay}, $self->{toHour});
                    $self->{toDate} = java::lang::Object::jstring($calendar->getTimeInMillis());
                }
                if (($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($self->{toDate}) || length($self->{toDate}) > $self->{MAXLEN}) {
                    $isValid = 0;
                }
                if (($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($self->{fromDate}) || length($self->{fromDate}) > $self->{MAXLEN}) {
                    $isValid = 0;
                }
            }
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
                $stringBuffer->append("Attempt to View orders in (fromDate=");
                $stringBuffer->append($self->{fromDate});
                $stringBuffer->append(",toDate=");
                $stringBuffer->append($self->{toDate});
                $stringBuffer->append(")");
                $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $self->{commonStrings}->{IS_VALID});
            }
            return $isValid;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEW})) {
                $self->{logUtil}->put("Exception in validation", $self, $self->{commonStrings}->{IS_VALID}, $e);
            }
            return 0;
            } else { die $jexception; }}
}


sub toValidationInfoDoc {
    my ($self) = @_;
    return $self->SUPER::toValidationInfoDoc(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toValidationInfoDoc');
        return undef;
}


sub toValidationInfoNode {
    my ($self, $document) = @_;
    return $self->SUPER::toValidationInfoNode(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::w3c::dom::Document'))) && __PACKAGE__->can('SUPER::toValidationInfoNode');
        return undef;
}


# throws Exception
sub validationInfo {
    my ($self) = @_;
    return $self->SUPER::validationInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::validationInfo');
        try {
            my $result = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            if (!defined($self->{dateType}) || (($self->{dateType} cmp ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TYPELONG // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TYPELONG'))) != 0 && ($self->{dateType} cmp ($org::allbinary::business::user::commerce::inventory::order::OrderHistoryData::TYPECAESAR // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::order::OrderHistoryData', 'TYPECAESAR'))) != 0)) {
                $result->append("DATETYPE not recognized");
            }
            if (($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($self->{toDate}) || length($self->{toDate}) > $self->{MAXLEN}) {
                $result->append("Invalid To Date");
            }
            if (($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($self->{fromDate}) || length($self->{fromDate}) > $self->{MAXLEN}) {
                $result->append("Invalid From Date");
            }
            return java::lang::Object::jstring($result);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{VIEWERROR})) {
                $self->{logUtil}->put("Failed to generate validation error info", $self, "validationInfo()", $e);
            }
            return "Error Getting Validation Info";
            } else { die $jexception; }}
}


# throws Exception
sub getTransformInfoInterface {
    my ($self) = @_;
    return $self->SUPER::getTransformInfoInterface(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTransformInfoInterface');
        return $self->SUPER::getTransformInfoInterface();
}

use java::lang::Object ();
use java::util::Calendar ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# use javax::servlet::http::HttpServletRequest ();
use org::allbinary::business::user::commerce::inventory::order::OrderData ();
# lazy: use org::allbinary::business::user::commerce::inventory::order::OrderHistory ();
use org::allbinary::business::user::commerce::inventory::order::OrderHistoryData ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::order::OrderHistoryEntityFactory ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
use org::allbinary::globals::GLOBALS2 ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
use org::allbinary::logic::control::validate::ValidationComponentInterface ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::logic::visual::transform::info::TransformInfoInterface ();
# lazy: use org::allbinary::time::TimeUtil ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
use views::business::context::modules::storefront::HttpStoreComponentView ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();

1;

