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

package org::allbinary::business::user::commerce::inventory::item::download::DownloadableItem;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{id} = undef unless exists $self->{id};
    $self->{basicItemId} = undef unless exists $self->{basicItemId};
    $self->{enabled} = undef unless exists $self->{enabled};
    $self->{system} = undef unless exists $self->{system};
    $self->{platform} = undef unless exists $self->{platform};
    $self->{specialName} = undef unless exists $self->{specialName};
    $self->{version} = undef unless exists $self->{version};
    $self->{changes} = undef unless exists $self->{changes};
    $self->{licenseFile} = undef unless exists $self->{licenseFile};
    $self->{file} = undef unless exists $self->{file};
    $self->{size} = undef unless exists $self->{size};
    $self->{validTime} = undef unless exists $self->{validTime};
    $self->{retries} = undef unless exists $self->{retries};
}

sub new {
    my ($class, @arguments) = @_;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of DownloadableItem takes " . scalar(@arguments) . " arguments";
}

sub _new1 {
    my ($class, @arguments) = @_;
    return _new1_1($class, @arguments) if 1 && !ref($arguments[0]);
    return _new1_2($class, @arguments);
}


sub _new1_1 {
    my ($class, $id) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        my $EMPTY_STRING = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
        $self->{id} = ($java::lang::Object::jloaded{'org::allbinary::data::generator::ProductIdGenerator'} // java::lang::Object::jload('org::allbinary::data::generator::ProductIdGenerator'))->new()->getNext();
        $self->{basicItemId} = $id;
        $self->{enabled} = ($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{YES};
        $self->{system} = "Java";
        $self->{platform} = "Android";
        $self->{specialName} = $EMPTY_STRING;
        $self->{version} = $EMPTY_STRING;
        $self->{changes} = $EMPTY_STRING;
        $self->{licenseFile} = $EMPTY_STRING;
        $self->{file} = $EMPTY_STRING;
        $self->{size} = ("" . (0));
        $self->{validTime} = ("" . (0));
        $self->{retries} = $EMPTY_STRING;
    return $self;
}


sub _new1_2 {
    my ($class, $hashMap) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{id} = $hashMap->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'ID')));
        $self->{basicItemId} = $hashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItemData'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItemData'))->getInstance()->{ID});
        $self->{enabled} = $hashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{ENABLE});
        $self->{system} = $hashMap->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::SYSTEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'SYSTEM')));
        $self->{platform} = $hashMap->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::PLATFORM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'PLATFORM')));
        $self->{specialName} = $hashMap->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::SPECIAL_NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'SPECIAL_NAME')));
        $self->{version} = $hashMap->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::VERSION // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'VERSION')));
        $self->{changes} = $hashMap->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::CHANGES // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'CHANGES')));
        $self->{licenseFile} = $hashMap->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::LICENSE_FILE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'LICENSE_FILE')));
        $self->{file} = $hashMap->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::FILE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'FILE')));
        my $value = $hashMap->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::SIZE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'SIZE')));
        if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($value))) {
            $self->{size} = ("" . ($value));
        } else {
            $self->{size} = 0;
        }
        my $validTime = $hashMap->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::VALID_TIME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'VALID_TIME')));
        if (!(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringValidationUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringValidationUtil'))->getInstance()->isEmpty($validTime))) {
            $self->{validTime} = ("" . ($validTime));
        } else {
            my $totalYears = $hashMap->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::VALID_TIME_YEARS // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'VALID_TIME_YEARS')));
            my $totalMonths = $hashMap->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::VALID_TIME_MONTHS // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'VALID_TIME_MONTHS')));
            my $totalDays = $hashMap->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::VALID_TIME_DAYS // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'VALID_TIME_DAYS')));
            my $totalHours = $hashMap->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::VALID_TIME_HOURS // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'VALID_TIME_HOURS')));
            my $totalMinutes = $hashMap->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::VALID_TIME_MINUTES // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'VALID_TIME_MINUTES')));
            my $totalSeconds = $hashMap->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::VALID_TIME_SECONDS // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'VALID_TIME_SECONDS')));
            my $totalTime = ($java::lang::Object::jloaded{'org::allbinary::time::TimeUtil'} // java::lang::Object::jload('org::allbinary::time::TimeUtil'))->getInstance()->getTotalTime($totalYears, $totalMonths, $totalDays, $totalHours, $totalMinutes, $totalSeconds);
            $self->{validTime} = $totalTime;
        }
        $self->{retries} = $hashMap->get(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::RETRIES // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'RETRIES')));
    return $self;
}


sub toVector {
    my ($self) = @_;
        my $calendar = 'java::util::Calendar'->getInstance();
        my $time = java::lang::Object::jstring($calendar->getTimeInMillis());
        my $values = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $values->add($self->getId());
        $values->add($self->{basicItemId});
        $values->add($self->{enabled});
        $values->add($self->getSpecialName());
        $values->add($self->getVersion());
        $values->add($self->getChanges());
        $values->add($self->getSystem());
        $values->add($self->getPlatform());
        $values->add($self->getLicenseFile());
        $values->add($self->getFile());
        $values->add(java::lang::Object::jstring($self->getSize()));
        $values->add(java::lang::Object::jstring($self->getValidTime()));
        $values->add($self->getRetries());
        $values->add($time);
        $values->add($time);
        return $values;
}


sub toHashMap {
    my ($self) = @_;
        my $values = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $values->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::ID // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'ID')), $self->getId());
        $values->put(($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::inventory::item::BasicItemData'} // java::lang::Object::jload('org::allbinary::business::user::commerce::inventory::item::BasicItemData'))->getInstance()->{ID}, $self->{basicItemId});
        $values->put(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{ENABLE}, $self->{enabled});
        $values->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::SYSTEM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'SYSTEM')), $self->getSystem());
        $values->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::PLATFORM // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'PLATFORM')), $self->getPlatform());
        $values->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::SPECIAL_NAME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'SPECIAL_NAME')), $self->getSpecialName());
        $values->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::VERSION // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'VERSION')), $self->getVersion());
        $values->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::CHANGES // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'CHANGES')), $self->getChanges());
        $values->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::LICENSE_FILE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'LICENSE_FILE')), $self->getLicenseFile());
        $values->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::FILE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'FILE')), $self->getFile());
        $values->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::SIZE // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'SIZE')), java::lang::Object::jstring($self->getSize()));
        $values->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::VALID_TIME // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'VALID_TIME')), java::lang::Object::jstring($self->getValidTime()));
        $values->put(($org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData::RETRIES // java::lang::Object::jstatic('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData', 'RETRIES')), $self->getRetries());
        my $calendar = 'java::util::Calendar'->getInstance();
        my $time = ("" . java::lang::Object::jstring($calendar->getTimeInMillis()));
        $values->put(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{LASTMODIFIED}, $time);
        return $values;
}


sub getId {
    my ($self) = @_;
        return $self->{id};
}


sub getSystem {
    my ($self) = @_;
        return $self->{system};
}


sub getPlatform {
    my ($self) = @_;
        return $self->{platform};
}


sub getSpecialName {
    my ($self) = @_;
        return $self->{specialName};
}


sub getVersion {
    my ($self) = @_;
        return $self->{version};
}


sub getChanges {
    my ($self) = @_;
        return $self->{changes};
}


sub getLicenseFile {
    my ($self) = @_;
        return $self->{licenseFile};
}


sub getFile {
    my ($self) = @_;
        return $self->{file};
}


sub getSize {
    my ($self) = @_;
        return $self->{size};
}


sub getValidTime {
    my ($self) = @_;
        return $self->{validTime};
}


sub getRetries {
    my ($self) = @_;
        return $self->{retries};
}

use java::lang::Object ();
use java::util::Calendar ();
use java::util::HashMap ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::entry::EntryData ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::BasicItemData ();
# lazy: use org::allbinary::data::generator::ProductIdGenerator ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::logic::string::StringValidationUtil ();
# lazy: use org::allbinary::time::TimeUtil ();
use org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData ();

1;

