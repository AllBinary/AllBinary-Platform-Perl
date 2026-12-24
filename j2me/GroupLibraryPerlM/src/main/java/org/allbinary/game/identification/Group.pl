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

package org::allbinary::game::identification::Group;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::identification::GroupInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{name} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
    $self->{teamId} = 0 unless exists $self->{teamId};
    $self->{string} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->{EMPTY_STRING};
}


sub new {
    my ($class, $teamName, $teamId) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{teamId} = $teamId;
        $self->setName($teamName);
    return $self;
}


sub getGroupName {
    my ($self) = @_;
        return $self->{name};
}


sub setName {
    my ($self, $name) = @_;
        $self->{name} = $name;
        my $groupCommonFactory = ($java::lang::Object::jloaded{'org::allbinary::game::identification::GroupCommonFactory'} // java::lang::Object::jload('org::allbinary::game::identification::GroupCommonFactory'))->getInstance();
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($groupCommonFactory->{GROUP_NAME_LABEL});
        $stringBuffer->append($self->{name});
        $stringBuffer->append($groupCommonFactory->{ID_LABEL});
        $stringBuffer->appendshort($self->{teamId});
        $self->{string} = java::lang::Object::jstring($stringBuffer);
}


sub getGroupId {
    my ($self) = @_;
        return $self->{teamId};
}


sub toString {
    my ($self) = @_;
        return $self->{string};
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
use org::allbinary::game::identification::GroupInterface ();
# lazy: use org::allbinary::game::identification::GroupCommonFactory ();

1;

