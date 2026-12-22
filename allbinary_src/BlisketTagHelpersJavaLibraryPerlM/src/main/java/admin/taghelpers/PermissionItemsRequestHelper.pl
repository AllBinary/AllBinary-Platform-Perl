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

package admin::taghelpers::PermissionItemsRequestHelper;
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
    $self->{enabled} = undef unless exists $self->{enabled};
    $self->{number} = undef unless exists $self->{number};
    $self->{who} = undef unless exists $self->{who};
    $self->{what} = undef unless exists $self->{what};
    $self->{type} = undef unless exists $self->{type};
    $self->{remoteAddr} = undef unless exists $self->{remoteAddr};
    $self->{startTime} = undef unless exists $self->{startTime};
    $self->{endTime} = undef unless exists $self->{endTime};
    $self->{price} = undef unless exists $self->{price};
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
        $self->{number} = $self->{request}->getParameter($self->{basicItemData}->{NUMBER});
        $self->{enabled} = $self->{request}->getParameter(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{ENABLE});
        $self->{who} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData::WHO // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData', 'WHO')));
        $self->{what} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData::WHAT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData', 'WHAT')));
        $self->{type} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData::TYPE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData', 'TYPE')));
        $self->{remoteAddr} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData::REMOTE_ADDR // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData', 'REMOTE_ADDR')));
        $self->{startTime} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData::START_TIME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData', 'START_TIME')));
        $self->{endTime} = $self->{request}->getParameter(($org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData::END_TIME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData', 'END_TIME')));
        $self->{price} = $self->{request}->getParameter($self->{basicItemData}->{PRICE});
        $self->{timeEntered} = $self->{request}->getParameter(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{TIMECREATED});
        $self->{lastModified} = $self->{request}->getParameter(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{LASTMODIFIED});
}


sub getHashMap {
    my ($self) = @_;
    return $self->SUPER::getHashMap(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getHashMap');
        my $values = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $values->put($self->{basicItemData}->{ID}, $self->{id});
        $values->put($self->{basicItemData}->{NUMBER}, $self->{number});
        $values->put(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{ENABLE}, $self->{enabled});
        $values->put(($org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData::WHO // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData', 'WHO')), $self->{who});
        $values->put(($org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData::WHAT // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData', 'WHAT')), $self->{what});
        $values->put(($org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData::TYPE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData', 'TYPE')), $self->{type});
        $values->put(($org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData::REMOTE_ADDR // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData', 'REMOTE_ADDR')), $self->{remoteAddr});
        $values->put(($org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData::START_TIME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData', 'START_TIME')), $self->{startTime});
        $values->put(($org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData::END_TIME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData', 'END_TIME')), $self->{endTime});
        $values->put($self->{basicItemData}->{PRICE}, $self->{price});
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
            $values->add($self->{number});
            $values->add($self->{enabled});
            $values->add($self->{who});
            $values->add($self->{what});
            $values->add($self->{type});
            $values->add($self->{remoteAddr});
            $values->add($self->{startTime});
            $values->add($self->{endTime});
            $values->add($self->{price});
            $values->add($time);
            $values->add($time);
            ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityFactory'))->getInstance()->getPermissionItemsEntityInstance()->insert($values);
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
            ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityFactory'))->getInstance()->getPermissionItemsEntityInstance()->delete($self->{id});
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
            ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityFactory'))->getInstance()->getPermissionItemsEntityInstance()->update($values);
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
use org::allbinary::business::user::commerce::inventory::item::permission::PermissionItemData ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::item::permissions::PermissionItemsEntityFactory ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use admin::taghelpers::ModifyTable ();

1;

