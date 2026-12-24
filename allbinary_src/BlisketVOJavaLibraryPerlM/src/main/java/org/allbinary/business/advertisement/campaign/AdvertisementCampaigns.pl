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

package org::allbinary::business::advertisement::campaign::AdvertisementCampaigns;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::advertisement::campaign::AdvertisementCampaignsInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{advertisementsVector} = undef unless exists $self->{advertisementsVector};
}


sub new {
    my ($class, $vector) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{advertisementsVector} = $self->{advertisementsVector};
    return $self;
}


sub add {
    my ($self, $advertisementInterface) = @_;
        $self->{advertisementsVector}->add($advertisementInterface);
}


sub get {
    my ($self, $index) = @_;
        return $self->{advertisementsVector}->get($index);
}


sub size {
    my ($self) = @_;
        return $self->{advertisementsVector}->size();
}


sub isEnabled {
    my ($self) = @_;
        return 1;
}


sub search {
    my ($self, $advertisementSearchInterface) = @_;
        return undef;
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::business::advertisement::AdvertisementInterface ();
# lazy: use org::allbinary::business::advertisement::AdvertisementsInterface ();
# lazy: use org::allbinary::business::advertisement::search::AdvertisementSearchInterface ();
use org::allbinary::business::advertisement::campaign::AdvertisementCampaignsInterface ();

1;

