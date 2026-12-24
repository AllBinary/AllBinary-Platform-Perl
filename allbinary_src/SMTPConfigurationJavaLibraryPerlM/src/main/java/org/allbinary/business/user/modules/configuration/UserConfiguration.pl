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

package org::allbinary::business::user::modules::configuration::UserConfiguration;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::user::modules::configuration::UserConfigurationInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{userEmailConfigurationInterface} = undef unless exists $self->{userEmailConfigurationInterface};
    $self->{timeCreated} = undef unless exists $self->{timeCreated};
    $self->{timeLastModified} = undef unless exists $self->{timeLastModified};
}

sub new {
    my ($class, @arguments) = @_;
    return _new0($class, @arguments) if scalar(@arguments) == 0;
    return _new1($class, @arguments) if scalar(@arguments) == 1;
    die "No constructor of UserConfiguration takes " . scalar(@arguments) . " arguments";
}


sub _new0 {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{userEmailConfigurationInterface} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfiguration'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfiguration'))->new();
        $self->{timeCreated} = ($java::lang::Object::jloaded{'org::allbinary::business::time::created::TimeCreated'} // java::lang::Object::jload('org::allbinary::business::time::created::TimeCreated'))->_new1_2(0);
        $self->{timeLastModified} = ($java::lang::Object::jloaded{'org::allbinary::business::time::modified::TimeLastModified'} // java::lang::Object::jload('org::allbinary::business::time::modified::TimeLastModified'))->_new1_2(0);
    return $self;
}


sub _new1 {
    my ($class, $hashMap) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{userEmailConfigurationInterface} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfiguration'} // java::lang::Object::jload('org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfiguration'))->new($hashMap);
        $self->{timeCreated} = ($java::lang::Object::jloaded{'org::allbinary::business::time::created::TimeCreated'} // java::lang::Object::jload('org::allbinary::business::time::created::TimeCreated'))->_new1_1($hashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{TIMECREATED}));
        $self->{timeLastModified} = ($java::lang::Object::jloaded{'org::allbinary::business::time::modified::TimeLastModified'} // java::lang::Object::jload('org::allbinary::business::time::modified::TimeLastModified'))->_new1_1($hashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::entry::EntryData'} // java::lang::Object::jload('org::allbinary::business::entry::EntryData'))->getInstance()->{LASTMODIFIED}));
    return $self;
}


sub getUserEmailConfigurationInterface {
    my ($self) = @_;
        return $self->{userEmailConfigurationInterface};
}


sub setUserEmailConfigurationInterface {
    my ($self, $userEmailConfigurationInterface) = @_;
        $self->{userEmailConfigurationInterface} = $userEmailConfigurationInterface;
}


sub getTimeCreated {
    my ($self) = @_;
        return $self->{timeCreated};
}


sub getTimeLastModified {
    my ($self) = @_;
        return $self->{timeLastModified};
}


sub setTimeCreated {
    my ($self, $timeCreated) = @_;
        $self->{timeCreated} = $timeCreated;
}


sub setTimeLastModified {
    my ($self, $timeLastModified) = @_;
        $self->{timeLastModified} = $timeLastModified;
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::business::entry::EntryData ();
# lazy: use org::allbinary::business::time::created::TimeCreated ();
# lazy: use org::allbinary::business::time::modified::TimeLastModified ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfiguration ();
# lazy: use org::allbinary::logic::communication::smtp::configuration::user::UserEmailConfigurationInterface ();
use org::allbinary::business::user::modules::configuration::UserConfigurationInterface ();

1;

