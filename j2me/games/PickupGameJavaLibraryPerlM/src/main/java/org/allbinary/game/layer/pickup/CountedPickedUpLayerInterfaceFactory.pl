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

package org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactory','org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryInterface';

tie our $NULL_COUNTED_PICKUP_LAYER_FACTORY, 'java::lang::LazyStatic', sub { 'org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactory'->new(($java::lang::Object::jloaded{'org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory'} // java::lang::Object::jload('org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory'))->getInstance()->{NONE}, ($org::allbinary::game::layer::pickup::IconLayer::NULL_ICON_LAYER // java::lang::Object::jstatic('org::allbinary::game::layer::pickup::IconLayer', 'NULL_ICON_LAYER')), ($java::lang::Object::jloaded{'org::allbinary::animation::NullAnimationFactory'} // java::lang::Object::jload('org::allbinary::animation::NullAnimationFactory'))->getFactoryInstance()->getInstance(0)) };

sub _init_fields {
    my ($self) = @_;
    $self->{id} = 0 unless exists $self->{id};
}


sub new {
    my ($class, $pickeUpLayerType, $iconLayer, $animationInterface) = @_;
    @{$java::lang::Object::jpre{$class}}{'id'} = (0); my $self = $class->SUPER::new($pickeUpLayerType, $iconLayer, $animationInterface);
    _init_fields($self);
        # super(...) made $self above
        my $list = ($java::lang::Object::jloaded{'org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryPool'} // java::lang::Object::jload('org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryPool'))->getInstance()->getList();
        $self->{id} = $list->size();
        $list->add($self);
    return $self;
}


# throws Exception
sub getNextInstance {
    my ($self, $hashtable, $x, $y, $z) = @_;
    return $self->SUPER::getNextInstance(@_[1..$#_]) if (@_ != 5 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::ABHashtable'))) && __PACKAGE__->can('SUPER::getNextInstance');
        die java::lang::Throwable::jnew('java::lang::Exception', ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance()->{NOT_IMPLEMENTED});
}


sub getTotal {
    my ($self) = @_;
    return $self->SUPER::getTotal(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getTotal');
        return -1;
}


sub getId {
    my ($self) = @_;
    return $self->SUPER::getId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getId');
        return $self->{id};
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::animation::Animation ();
# lazy: use org::allbinary::animation::NullAnimationFactory ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::game::layer::pickup::PickedUpLayerInterfaceFactory ();
use org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryInterface ();
# lazy: use org::allbinary::game::layer::pickup::PickedUpLayerTypeFactory ();
use org::allbinary::game::layer::pickup::IconLayer ();
# lazy: use org::allbinary::game::layer::pickup::CountedPickedUpLayerInterfaceFactoryPool ();

1;

