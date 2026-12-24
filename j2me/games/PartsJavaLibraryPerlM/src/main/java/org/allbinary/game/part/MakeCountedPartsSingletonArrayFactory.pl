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

package org::allbinary::game::part::MakeCountedPartsSingletonArrayFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::game::part::MakeCountedPartsSingletonArrayFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListUtil'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListUtil'))->getInstance()->getImmutableInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::game::part::MakeCountedPartsSingletonArrayFactory::instance;
}


# throws Exception
sub getUpdated {
    my ($self, $partInterfaceArray) = @_;
        $self->{list} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        for (my $index = 0; $index < scalar(@{$partInterfaceArray}); $index++) {
            $self->{list}->add($partInterfaceArray->[$index]);
        }
        my $countedBasicArrayList = ($java::lang::Object::jloaded{'org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryPool'} // java::lang::Object::jload('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryPool'))->getInstance()->getList();
        my $layerInterfaceFactoryInterface = undef;
        my $size = $countedBasicArrayList->size();
        for (my $index = 0; $index < $size; $index++) {
            $layerInterfaceFactoryInterface = $countedBasicArrayList->{objectArray}->[$index];
            $self->{list}->add(($java::lang::Object::jloaded{'org::allbinary::game::part::CountedLayerInterfaceFactoryPart'} // java::lang::Object::jload('org::allbinary::game::part::CountedLayerInterfaceFactoryPart'))->new(0, $layerInterfaceFactoryInterface));
        }
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("Total Parts: ");
        $stringBuffer->appendint($self->{list}->size());
        $stringBuffer->append(" Counted: ");
        $stringBuffer->appendint($countedBasicArrayList->size());
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $commonStrings->{GET_INSTANCE});
        my $newPartInterfaceArray = [(undef) x ($self->{list}->size())];
        my $newSize = scalar(@{$newPartInterfaceArray});
        for (my $index = 0; $index < $newSize; $index++) {
            $newPartInterfaceArray->[$index] = $self->{list}->get($index);
        }
        return $newPartInterfaceArray;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory ();
# lazy: use org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryPool ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::util::BasicArrayListUtil ();
# lazy: use org::allbinary::game::part::CountedLayerInterfaceFactoryPart ();

1;

