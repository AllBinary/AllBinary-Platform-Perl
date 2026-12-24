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

package org::allbinary::business::advertisement::campaign::AdvertisementCampaign;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::advertisement::campaign::AdvertisementCampaignInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{hashMap} = undef unless exists $self->{hashMap};
}


sub new {
    my ($class, $hashMap) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{hashMap} = $hashMap;
    return $self;
}


sub getComponent {
    my ($self) = @_;
        return undef;
}


sub getName {
    my ($self) = @_;
        return $self->{hashMap}->get(($java::lang::Object::jloaded{'org::allbinary::business::advertisement::campaign::AdvertisementCampaignData'} // java::lang::Object::jload('org::allbinary::business::advertisement::campaign::AdvertisementCampaignData'))->getInstance()->{NAME});
}


sub setComponentName {
    my ($self, $name) = @_;
        $self->{hashMap}->put(($org::allbinary::business::DynamicObjectData::NAME // java::lang::Object::jstatic('org::allbinary::business::DynamicObjectData', 'NAME')), $name);
}


sub setName {
    my ($self, $name) = @_;
        $self->{hashMap}->put(($java::lang::Object::jloaded{'org::allbinary::business::advertisement::campaign::AdvertisementCampaignData'} // java::lang::Object::jload('org::allbinary::business::advertisement::campaign::AdvertisementCampaignData'))->getInstance()->{NAME}, $name);
}


sub search {
    my ($self, $advertisementSearchInterface) = @_;
        return undef;
}

use java::lang::Object ();
use java::util::HashMap ();
use org::allbinary::business::DynamicObjectData ();
# lazy: use org::allbinary::business::advertisement::AdvertisementsInterface ();
# lazy: use org::allbinary::business::advertisement::search::AdvertisementSearchInterface ();
use org::allbinary::business::advertisement::campaign::AdvertisementCampaignInterface ();
# lazy: use org::allbinary::business::advertisement::campaign::AdvertisementCampaignData ();

1;

