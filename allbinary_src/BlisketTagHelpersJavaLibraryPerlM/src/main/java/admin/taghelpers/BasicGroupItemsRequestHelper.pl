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

package admin::taghelpers::BasicGroupItemsRequestHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'admin::taghelpers::ModifyTable';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{basicItemData} = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItemData'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItemData'))->getInstance();
    $self->{request} = undef unless exists $self->{request};
    $self->{id} = undef unless exists $self->{id};
    $self->{itemOne} = undef unless exists $self->{itemOne};
    $self->{itemTwo} = undef unless exists $self->{itemTwo};
    $self->{itemThree} = undef unless exists $self->{itemThree};
    $self->{itemFour} = undef unless exists $self->{itemFour};
    $self->{itemFive} = undef unless exists $self->{itemFive};
    $self->{itemSix} = undef unless exists $self->{itemSix};
    $self->{itemSeven} = undef unless exists $self->{itemSeven};
    $self->{itemEight} = undef unless exists $self->{itemEight};
    $self->{itemNine} = undef unless exists $self->{itemNine};
    $self->{itemTen} = undef unless exists $self->{itemTen};
    $self->{timeEntered} = undef unless exists $self->{timeEntered};
    $self->{lastModified} = undef unless exists $self->{lastModified};
}


sub new {
    my ($class, $hashMap, $pageContext) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{request} = $pageContext->getRequest();
        $self->getFormData();
    return $self;
}


sub getFormData {
    my ($self) = @_;
    return $self->SUPER::getFormData(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getFormData');
        $self->{id} = $self->{request}->getParameter($self->{basicItemData}->{ID});
        $self->{itemOne} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData::ITEM_ONE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData', 'ITEM_ONE')));
        $self->{itemTwo} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData::ITEM_TWO // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData', 'ITEM_TWO')));
        $self->{itemThree} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData::ITEM_THREE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData', 'ITEM_THREE')));
        $self->{itemFour} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData::ITEM_FOUR // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData', 'ITEM_FOUR')));
        $self->{itemFive} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData::ITEM_FIVE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData', 'ITEM_FIVE')));
        $self->{itemSix} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData::ITEM_SIX // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData', 'ITEM_SIX')));
        $self->{itemSeven} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData::ITEM_SEVEN // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData', 'ITEM_SEVEN')));
        $self->{itemEight} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData::ITEM_EIGHT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData', 'ITEM_EIGHT')));
        $self->{itemNine} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData::ITEM_NINE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData', 'ITEM_NINE')));
        $self->{itemTen} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData::ITEM_TEN // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData', 'ITEM_TEN')));
        $self->{timeEntered} = $self->{request}->getParameter(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{TIMECREATED});
        $self->{lastModified} = $self->{request}->getParameter(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{LASTMODIFIED});
}


sub getHashMap {
    my ($self) = @_;
    return $self->SUPER::getHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHashMap');
        my $values = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $values->put($self->{basicItemData}->{ID}, $self->{id});
        $values->put(($org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData::ITEM_ONE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData', 'ITEM_ONE')), $self->{itemOne});
        $values->put(($org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData::ITEM_TWO // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData', 'ITEM_TWO')), $self->{itemTwo});
        $values->put(($org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData::ITEM_THREE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData', 'ITEM_THREE')), $self->{itemThree});
        $values->put(($org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData::ITEM_FOUR // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData', 'ITEM_FOUR')), $self->{itemFour});
        $values->put(($org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData::ITEM_FIVE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData', 'ITEM_FIVE')), $self->{itemFive});
        $values->put(($org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData::ITEM_SIX // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData', 'ITEM_SIX')), $self->{itemSix});
        $values->put(($org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData::ITEM_SEVEN // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData', 'ITEM_SEVEN')), $self->{itemSeven});
        $values->put(($org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData::ITEM_EIGHT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData', 'ITEM_EIGHT')), $self->{itemEight});
        $values->put(($org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData::ITEM_NINE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData', 'ITEM_NINE')), $self->{itemNine});
        $values->put(($org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData::ITEM_TEN // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData', 'ITEM_TEN')), $self->{itemTen});
        my $calendar = 'java::util::Calendar'->getInstance();
        my $time = ("" . java::lang::Object::jstring($calendar->getTimeInMillis()));
        $values->put(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{LASTMODIFIED}, $time);
        return $values;
}


sub insert {
    my ($self) = @_;
    return $self->SUPER::insert(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::insert');
        try {
            my $calendar = 'java::util::Calendar'->getInstance();
            my $time = ("" . java::lang::Object::jstring($calendar->getTimeInMillis()));
            my $values = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            $values->add($self->{id});
            $values->add($self->{itemOne});
            $values->add($self->{itemTwo});
            $values->add($self->{itemThree});
            $values->add($self->{itemFour});
            $values->add($self->{itemFive});
            $values->add($self->{itemSix});
            $values->add($self->{itemSeven});
            $values->add($self->{itemEight});
            $values->add($self->{itemNine});
            $values->add($self->{itemTen});
            $values->add($time);
            $values->add($time);
            ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::groups::BasicGroupItemsEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::groups::BasicGroupItemsEntityFactory'))->getInstance()->getBasicGroupItemsEntityInstance()->insert($values);
            my $success = "Successfully inserted " . ($self->{id} // 'null') . " into items table";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, "insert()");
            }
            return $success;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to insert " . ($self->{id} // 'null') . " into items table";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "inserts()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


sub delete {
    my ($self) = @_;
    return $self->SUPER::delete(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::delete');
        try {
            ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::groups::BasicGroupItemsEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::groups::BasicGroupItemsEntityFactory'))->getInstance()->getBasicGroupItemsEntityInstance()->delete($self->{id});
            my $success = "Successfully deleted";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF($success, $self, "delete()");
            }
            return $success;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to delete";
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "delete()", $e);
            }
            return $error;
            } else { die $jexception; }}
}


sub update {
    my ($self) = @_;
    return $self->SUPER::update(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::update');
        try {
            my $success = "Update Pricing Successful";
            my $values = $self->getHashMap();
            ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::groups::BasicGroupItemsEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::groups::BasicGroupItemsEntityFactory'))->getInstance()->getBasicGroupItemsEntityInstance()->update($values);
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGS})) {
                $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append($self->{id})->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE})->append($success)), $self, "update()");
            }
            return $success;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $error = "Failed to update: " . ($self->{id} // 'null');
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{SQLTAGSERROR})) {
                $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, "update()", $e);
            }
            return $error;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::util::Calendar ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# use javax::servlet::http::HttpServletRequest ();
# use javax::servlet::jsp::PageContext ();
# lazy: use org::allbinary::business::entry::EntryData ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItemData ();
use org::allbinary::business::user::commerce::inventory::item::group::BasicGroupItemData ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::item::groups::BasicGroupItemsEntityFactory ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use admin::taghelpers::ModifyTable ();

1;

