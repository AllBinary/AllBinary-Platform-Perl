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

package org::allbinary::business::advertisement::area::AdvertisementAreaConstraints;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::advertisement::area::AdvertisementAreaConstraintsInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{displayInBrowserContraintsInterface} = undef unless exists $self->{displayInBrowserContraintsInterface};
    $self->{twoDimensionConstraintsInterface} = undef unless exists $self->{twoDimensionConstraintsInterface};
}


sub new {
    my ($class, $document) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $node = ($java::lang::Object::jloaded{'org::allbinary::data::tree::dom::DomSearchHelper'} // java::lang::Object::jload('org::allbinary::data::tree::dom::DomSearchHelper'))->getNode(($java::lang::Object::jloaded{'org::allbinary::business::advertisement::area::AdvertisementAreaData'} // java::lang::Object::jload('org::allbinary::business::advertisement::area::AdvertisementAreaData'))->getInstance()->{NAME}, $document->getChildNodes());
        $self->{displayInBrowserContraintsInterface} = ($java::lang::Object::jloaded{'org::allbinary::logic::control::contraints::display::browser::DisplayInBrowserContraints'} // java::lang::Object::jload('org::allbinary::logic::control::contraints::display::browser::DisplayInBrowserContraints'))->new($node);
        $self->{twoDimensionConstraintsInterface} = ($java::lang::Object::jloaded{'org::allbinary::logic::control::contraints::size::TwoDimensionalConstraint'} // java::lang::Object::jload('org::allbinary::logic::control::contraints::size::TwoDimensionalConstraint'))->new($node);
    return $self;
}


sub setDisplayInBrowserContraints {
    my ($self, $displayInBrowserContraintsInterface) = @_;
        $self->{displayInBrowserContraintsInterface} = $displayInBrowserContraintsInterface;
}


sub getTwoDimensionContraints_j1 {
    my ($self, $twoDimensionConstraintsInterface) = @_;
        $self->{twoDimensionConstraintsInterface} = $twoDimensionConstraintsInterface;
}


sub getDisplayInBrowserContraints {
    my ($self) = @_;
        return $self->{displayInBrowserContraintsInterface};
}


sub getTwoDimensionContraints_j0 {
    my ($self) = @_;
        return $self->{twoDimensionConstraintsInterface};
}

sub getTwoDimensionContraints {
    my ($invocant, @arguments) = @_;
    return getTwoDimensionContraints_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return getTwoDimensionContraints_j0($invocant, @arguments) if scalar(@arguments) == 0;
    die "No method getTwoDimensionContraints takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
# lazy: use org::allbinary::data::tree::dom::DomSearchHelper ();
# lazy: use org::allbinary::logic::control::contraints::display::browser::DisplayInBrowserContraints ();
# lazy: use org::allbinary::logic::control::contraints::display::browser::DisplayInBrowserContraintsInterface ();
# lazy: use org::allbinary::logic::control::contraints::size::TwoDimensionalConstraint ();
# lazy: use org::allbinary::logic::control::contraints::size::TwoDimensionalConstraintInterface ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
use org::allbinary::business::advertisement::area::AdvertisementAreaConstraintsInterface ();
# lazy: use org::allbinary::business::advertisement::area::AdvertisementAreaData ();

1;

