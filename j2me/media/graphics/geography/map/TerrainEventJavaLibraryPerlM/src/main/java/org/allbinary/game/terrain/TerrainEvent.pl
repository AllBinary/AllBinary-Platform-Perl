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

package org::allbinary::game::terrain::TerrainEvent;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::event::AllBinaryEventObject';


sub _init_fields {
    my ($self) = @_;
    $self->{basicTerrainInfo} = ($org::allbinary::game::terrain::BasicTerrainInfo::NULL_BASIC_TERRAIN_INFO // java::lang::Object::jstatic('org::allbinary::game::terrain::BasicTerrainInfo', 'NULL_BASIC_TERRAIN_INFO'));
}


sub new {
    my ($class, $basicTerrainInfo) = @_;
    my $self = $class->SUPER::new($basicTerrainInfo);
    _init_fields($self);
        # super(...) made $self above
        $self->setBasicTerrainInfo($self->{basicTerrainInfo});
    return $self;
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("TerrainEvent: \n");
        $stringBuffer->append("LayerInterface: ");
        $stringBuffer->append(java::lang::Object::jstring($self->{basicTerrainInfo}));
        return java::lang::Object::jstring($stringBuffer);
}


sub getBasicTerrainInfo {
    my ($self) = @_;
    return $self->SUPER::getBasicTerrainInfo(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getBasicTerrainInfo');
        return $self->{basicTerrainInfo};
}


sub setBasicTerrainInfo {
    my ($self, $basicTerrainInfo) = @_;
    return $self->SUPER::setBasicTerrainInfo(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setBasicTerrainInfo');
        $self->{basicTerrainInfo} = $basicTerrainInfo;
}


sub setBasicTerrainInfoForCircularStaticPool {
    my ($self, $basicTerrainInfo) = @_;
    return $self->SUPER::setBasicTerrainInfoForCircularStaticPool(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setBasicTerrainInfoForCircularStaticPool');
        $self->{basicTerrainInfo} = $basicTerrainInfo;
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::util::event::AllBinaryEventObject ();
use org::allbinary::game::terrain::BasicTerrainInfo ();

1;

