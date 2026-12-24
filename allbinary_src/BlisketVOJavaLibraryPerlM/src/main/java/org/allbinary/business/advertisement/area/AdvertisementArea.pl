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

package org::allbinary::business::advertisement::area::AdvertisementArea;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::advertisement::area::AdvertisementAreaInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{name} = undef unless exists $self->{name};
    $self->{storeName} = undef unless exists $self->{storeName};
    $self->{description} = undef unless exists $self->{description};
    $self->{advertisementAreaConstraintsInterface} = undef unless exists $self->{advertisementAreaConstraintsInterface};
    $self->{campaign} = undef unless exists $self->{campaign};
}


sub new {
    my ($class, $hashMap) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{name} = $hashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::advertisement::area::AdvertisementAreaData'} // java::lang::Object::jload('org::allbinary::business::advertisement::area::AdvertisementAreaData'))->getInstance()->{NAME});
        $self->{storeName} = $hashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::context::modules::storefront::StoreFrontData'} // java::lang::Object::jload('org::allbinary::business::context::modules::storefront::StoreFrontData'))->getInstance()->{NAME});
        $self->{description} = $hashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::advertisement::area::AdvertisementAreaData'} // java::lang::Object::jload('org::allbinary::business::advertisement::area::AdvertisementAreaData'))->getInstance()->{DESCRIPTION});
        my $constraintsDomString = $hashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::advertisement::area::AdvertisementAreaData'} // java::lang::Object::jload('org::allbinary::business::advertisement::area::AdvertisementAreaData'))->getInstance()->{CONSTRAINTS});
        my $document = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::document::DomDocumentHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::document::DomDocumentHelper'))->create($constraintsDomString);
        $self->{advertisementAreaConstraintsInterface} = ($java::lang::Object::jloaded{'org::allbinary::business::advertisement::area::AdvertisementAreaConstraints'} // java::lang::Object::jload('org::allbinary::business::advertisement::area::AdvertisementAreaConstraints'))->new($document);
        $self->{campaign} = $hashMap->get(($java::lang::Object::jloaded{'org::allbinary::business::advertisement::campaign::AdvertisementCampaignData'} // java::lang::Object::jload('org::allbinary::business::advertisement::campaign::AdvertisementCampaignData'))->getInstance()->{NAME});
    return $self;
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub getStoreName {
    my ($self) = @_;
        return $self->{storeName};
}


sub getDescription {
    my ($self) = @_;
        return $self->{description};
}


sub getConstraints {
    my ($self) = @_;
        return $self->{advertisementAreaConstraintsInterface};
}


sub getCampaign {
    my ($self) = @_;
        return $self->{campaign};
}


sub setName {
    my ($self, $name) = @_;
        $self->{name} = $name;
}


sub setStoreName {
    my ($self, $storeName) = @_;
        $self->{storeName} = $storeName;
}


sub setDescription {
    my ($self, $description) = @_;
        $self->{description} = $description;
}


sub setConstraints {
    my ($self, $advertisementConstraintsInterface) = @_;
        $self->{advertisementAreaConstraintsInterface} = $self->{advertisementAreaConstraintsInterface};
}


sub setCampaign {
    my ($self, $campaign) = @_;
        $self->{campaign} = $campaign;
}

use java::lang::Object ();
use java::util::HashMap ();
# lazy: use org::allbinary::business::advertisement::campaign::AdvertisementCampaignData ();
# lazy: use org::allbinary::business::context::modules::storefront::StoreFrontData ();
# lazy: use org::allbinary::data::tree::dom::document::DomDocumentHelper ();
# lazy: use org::w3c::dom::Document ();
use org::allbinary::business::advertisement::area::AdvertisementAreaInterface ();
# lazy: use org::allbinary::business::advertisement::area::AdvertisementAreaData ();
# lazy: use org::allbinary::business::advertisement::area::AdvertisementAreaConstraints ();

1;

