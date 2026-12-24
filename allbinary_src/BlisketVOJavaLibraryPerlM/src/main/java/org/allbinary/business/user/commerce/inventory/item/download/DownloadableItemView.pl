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

package org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemView;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::data::tree::dom::DomNodeInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{commonStrings} = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
    $self->{downloadableItem} = undef unless exists $self->{downloadableItem};
}


sub new {
    my ($class, $downloadableItem) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{downloadableItem} = $downloadableItem;
    return $self;
}


# throws Exception
sub toXmlNode {
    my ($self, $document) = @_;
        if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{PRODUCTSEARCHLOGGING})) {
            $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, "toXmlNode");
        }
        my $hashMap = $self->{downloadableItem}->toHashMap();
        my $totalTime = int($self->{downloadableItem}->getValidTime() // java::lang::Object::jnpe());
        my $calendar = 'java::util::Calendar'->getInstance();
        my $year = $calendar->get(($java::util::Calendar::YEAR // java::lang::Object::jstatic('java::util::Calendar', 'YEAR')));
        my $month = $calendar->get(($java::util::Calendar::MONTH // java::lang::Object::jstatic('java::util::Calendar', 'MONTH')));
        my $day = $calendar->get(($java::util::Calendar::DAY_OF_MONTH // java::lang::Object::jstatic('java::util::Calendar', 'DAY_OF_MONTH')));
        my $hour = $calendar->get(($java::util::Calendar::HOUR // java::lang::Object::jstatic('java::util::Calendar', 'HOUR')));
        my $minute = $calendar->get(($java::util::Calendar::MINUTE // java::lang::Object::jstatic('java::util::Calendar', 'MINUTE')));
        my $second = $calendar->get(($java::util::Calendar::SECOND // java::lang::Object::jstatic('java::util::Calendar', 'SECOND')));
        $calendar->setTimeInMillis($calendar->getTimeInMillis() + $totalTime);
        my $yearDelta = $calendar->get(($java::util::Calendar::YEAR // java::lang::Object::jstatic('java::util::Calendar', 'YEAR')));
        my $monthDelta = $calendar->get(($java::util::Calendar::MONTH // java::lang::Object::jstatic('java::util::Calendar', 'MONTH')));
        my $dayDelta = $calendar->get(($java::util::Calendar::DAY_OF_MONTH // java::lang::Object::jstatic('java::util::Calendar', 'DAY_OF_MONTH')));
        my $hourDelta = $calendar->get(($java::util::Calendar::HOUR // java::lang::Object::jstatic('java::util::Calendar', 'HOUR')));
        my $minuteDelta = $calendar->get(($java::util::Calendar::MINUTE // java::lang::Object::jstatic('java::util::Calendar', 'MINUTE')));
        my $secondDelta = $calendar->get(($java::util::Calendar::SECOND // java::lang::Object::jstatic('java::util::Calendar', 'SECOND')));
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::VALID_TIME_YEARS // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'VALID_TIME_YEARS')), ("" . ((((($yearDelta - $year) & 4294967295) ^ 2147483648) - 2147483648))));
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::VALID_TIME_MONTHS // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'VALID_TIME_MONTHS')), ("" . ((((($monthDelta - $month) & 4294967295) ^ 2147483648) - 2147483648))));
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::VALID_TIME_DAYS // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'VALID_TIME_DAYS')), ("" . ((((($dayDelta - $day) & 4294967295) ^ 2147483648) - 2147483648))));
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::VALID_TIME_HOURS // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'VALID_TIME_HOURS')), ("" . ((((($hourDelta - $hour) & 4294967295) ^ 2147483648) - 2147483648))));
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::VALID_TIME_MINUTES // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'VALID_TIME_MINUTES')), ("" . ((((($minuteDelta - $minute) & 4294967295) ^ 2147483648) - 2147483648))));
        $hashMap->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::VALID_TIME_SECONDS // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'VALID_TIME_SECONDS')), ("" . ((((($secondDelta - $second) & 4294967295) ^ 2147483648) - 2147483648))));
        my $keySet = $hashMap->keySet();
        my $node = $document->createElement(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'NAME')));
        my $stringUtil = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance();
        my $nameArray = $keySet->toArray();
        my $size = scalar(@{$nameArray});
        for (my $index = 0; $index < $size; $index++) {
            my $name = $nameArray->[$index];
            my $value = $hashMap->get($name);
            $value = $stringUtil->getNonNull($value);
            $node->appendChild(($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::ModDomHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::ModDomHelper'))->createNameValueNodes($document, $name, $value));
        }
        return $node;
}


sub toXmlDoc {
    my ($self) = @_;
        return undef;
}


sub view {
    my ($self) = @_;
        return undef;
}

use java::lang::Object ();
use java::util::Calendar ();
use java::util::HashMap ();
use java::util::Set ();
use org::allbinary::data::tree::dom::DomNodeInterface ();
# lazy: use org::allbinary::data::tree::dom::ModDomHelper ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData ();

1;

