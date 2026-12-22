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

package admin::taghelpers::BasicOptionItemsRequestHelper;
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
    $self->{optionOneTitle} = undef unless exists $self->{optionOneTitle};
    $self->{defaultOptionItem} = undef unless exists $self->{defaultOptionItem};
    $self->{defaultOptionValue} = undef unless exists $self->{defaultOptionValue};
    $self->{optionItem} = undef unless exists $self->{optionItem};
    $self->{optionValue} = undef unless exists $self->{optionValue};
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
        $self->{optionItem} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $self->{optionValue} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $self->{id} = $self->{request}->getParameter($self->{basicItemData}->{ID});
        $self->{optionOneTitle} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_TITLE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_TITLE')));
        $self->{defaultOptionItem} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::DEFAULT_OPTION_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'DEFAULT_OPTION_ITEM')));
        $self->{defaultOptionValue} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::DEFAULT_OPTION_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'DEFAULT_OPTION_VALUE')));
        $self->{optionItem}->add($self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_ONE_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_ONE_ITEM'))));
        $self->{optionValue}->add($self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_ONE_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_ONE_VALUE'))));
        $self->{optionItem}->add($self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_TWO_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_TWO_ITEM'))));
        $self->{optionValue}->add($self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_TWO_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_TWO_VALUE'))));
        $self->{optionItem}->add($self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_THREE_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_THREE_ITEM'))));
        $self->{optionValue}->add($self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_THREE_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_THREE_VALUE'))));
        $self->{optionItem}->add($self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_FOUR_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_FOUR_ITEM'))));
        $self->{optionValue}->add($self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_FOUR_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_FOUR_VALUE'))));
        $self->{optionItem}->add($self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_FIVE_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_FIVE_ITEM'))));
        $self->{optionValue}->add($self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_FIVE_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_FIVE_VALUE'))));
        $self->{optionItem}->add($self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_SIX_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_SIX_ITEM'))));
        $self->{optionValue}->add($self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_SIX_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_SIX_VALUE'))));
        $self->{optionItem}->add($self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_SEVEN_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_SEVEN_ITEM'))));
        $self->{optionValue}->add($self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_SEVEN_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_SEVEN_VALUE'))));
        $self->{optionItem}->add($self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_EIGHT_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_EIGHT_ITEM'))));
        $self->{optionValue}->add($self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_EIGHT_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_EIGHT_VALUE'))));
        $self->{optionItem}->add($self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_NINE_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_NINE_ITEM'))));
        $self->{optionValue}->add($self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_NINE_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_NINE_VALUE'))));
        $self->{timeEntered} = $self->{request}->getParameter(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{TIMECREATED});
        $self->{lastModified} = $self->{request}->getParameter(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{LASTMODIFIED});
}


sub getHashMap {
    my ($self) = @_;
    return $self->SUPER::getHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHashMap');
        my $values = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $values->put($self->{basicItemData}->{ID}, $self->{id});
        $values->put(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_ONE_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_ONE_ITEM')), $self->{optionItem}->get(0));
        $values->put(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_ONE_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_ONE_VALUE')), $self->{optionValue}->get(0));
        $values->put(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_TWO_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_TWO_ITEM')), $self->{optionItem}->get(1));
        $values->put(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_TWO_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_TWO_VALUE')), $self->{optionValue}->get(1));
        $values->put(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_THREE_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_THREE_ITEM')), $self->{optionItem}->get(2));
        $values->put(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_THREE_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_THREE_VALUE')), $self->{optionValue}->get(2));
        $values->put(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_FOUR_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_FOUR_ITEM')), $self->{optionItem}->get(3));
        $values->put(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_FOUR_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_FOUR_VALUE')), $self->{optionValue}->get(3));
        $values->put(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_FIVE_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_FIVE_ITEM')), $self->{optionItem}->get(4));
        $values->put(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_FIVE_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_FIVE_VALUE')), $self->{optionValue}->get(4));
        $values->put(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_SIX_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_SIX_ITEM')), $self->{optionItem}->get(5));
        $values->put(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_SIX_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_SIX_VALUE')), $self->{optionValue}->get(5));
        $values->put(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_SEVEN_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_SEVEN_ITEM')), $self->{optionItem}->get(6));
        $values->put(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_SEVEN_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_SEVEN_VALUE')), $self->{optionValue}->get(6));
        $values->put(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_EIGHT_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_EIGHT_ITEM')), $self->{optionItem}->get(7));
        $values->put(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_EIGHT_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_EIGHT_VALUE')), $self->{optionValue}->get(7));
        $values->put(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_NINE_ITEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_NINE_ITEM')), $self->{optionItem}->get(8));
        $values->put(($org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData::OPTION_ONE_NINE_VALUE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData', 'OPTION_ONE_NINE_VALUE')), $self->{optionValue}->get(8));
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
            my $size = $self->{optionValue}->size();
            for (my $index = 0; $index < $size; $index++) {
                $values->add($self->{optionValue}->get($index));
                $values->add($self->{optionItem}->get($index));
            }
            $values->add($time);
            $values->add($time);
            ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityFactory'))->getInstance()->getBasicOptionItemsEntityInstance()->insert($values);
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
            ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityFactory'))->getInstance()->getBasicOptionItemsEntityInstance()->delete($self->{id});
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
            ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityFactory'))->getInstance()->getBasicOptionItemsEntityInstance()->update($values);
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
use org::allbinary::business::user::commerce::inventory::item::option::BasicOptionItemData ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::item::options::BasicOptionItemsEntityFactory ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use admin::taghelpers::ModifyTable ();

1;

