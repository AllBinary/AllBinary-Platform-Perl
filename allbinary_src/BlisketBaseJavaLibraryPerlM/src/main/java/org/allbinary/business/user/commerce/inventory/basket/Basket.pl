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

package org::allbinary::business::user::commerce::inventory::basket::Basket;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::user::commerce::inventory::basket::BasketInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{items} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub addItem {
    my ($self, $id, $num) = @_;
        if ($self->{items}->containsKey($id)) {
            my $oldNumStr = ("" . $self->{items}->get($id));
            my $oldNumInt = ("" . ($oldNumStr));
            my $numInt = ("" . ($num));
            my $newNumInt = ((((int($oldNumInt // java::lang::Object::jnpe()) + int($numInt // java::lang::Object::jnpe())) & 4294967295) ^ 2147483648) - 2147483648);
            $self->{items}->put($id, ("" . ($newNumInt)));
        } else {
            $self->{items}->put($id, $num);
        }
}


sub removeItem {
    my ($self, $id) = @_;
        $self->{items}->remove($id);
}


sub adjustItem {
    my ($self, $id, $num) = @_;
        if (int(("" . ($num)) // java::lang::Object::jnpe()) > 0) {
            $self->{items}->put($id, $num);
        } else {
            $self->{items}->remove($id);
        }
}


sub getTotalWeight {
    my ($self) = @_;
        my $itemsAndNumberInBasket = $self->getItems();
        my $totalWeight = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::Money'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::Money'))->new();
        if ($itemsAndNumberInBasket->size() > 0) {
            my $items = $itemsAndNumberInBasket->keySet();
            my $product = undef;
            my $weightFloat = undef;
            my $itemArray = $items->toArray();
            my $size = scalar(@{$itemArray});
            for (my $index = 0; $index < $size; $index++) {
                $product = ("" . $itemArray->[$index]);
                $weightFloat = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntity'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntity'))->new()->getWeight($product);
                $weightFloat = ($self->getNumberOf($product) // java::lang::Object::jnpe()) * ($weightFloat // java::lang::Object::jnpe());
                $totalWeight->add(("" . ($weightFloat)));
            }
        }
        return java::lang::Object::jstring($totalWeight);
}


sub getNumberOfItems {
    my ($self) = @_;
        return $self->{items}->size();
}


sub getIds {
    my ($self) = @_;
        my $set = $self->{items}->keySet();
        return $set;
}


sub getItems {
    my ($self) = @_;
        return $self->{items};
}


sub getNumberOf {
    my ($self, $product) = @_;
        my $numStr = $self->{items}->get($product);
        return ("" . ($numStr));
}


# throws MoneyException
sub getSubTotal {
    my ($self) = @_;
        my $itemsAndNumberInBasket = $self->getItems();
        my $subTotal = ($java::lang::Object::jloaded{'org::allbinary::business::user::commerce::money::Money'} // java::lang::Object::jload('org::allbinary::business::user::commerce::money::Money'))->new();
        if ($itemsAndNumberInBasket->size() > 0) {
            my $items = $itemsAndNumberInBasket->keySet();
            my $inventoryEntityFactory = ($java::lang::Object::jloaded{'org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'} // java::lang::Object::jload('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory'))->getInstance();
            my $inventoryEntity = $inventoryEntityFactory->getInventoryEntityInstance();
            my $itemArray = $items->toArray();
            my $size = scalar(@{$itemArray});
            for (my $index = 0; $index < $size; $index++) {
                my $product = ("" . $itemArray->[$index]);
                my $itemInterface = $inventoryEntity->getItem($product);
                my $productTotal = $itemInterface->getPrice();
                $productTotal->multiply(int($self->getNumberOf($product) // java::lang::Object::jnpe()));
                $subTotal->add(java::lang::Object::jstring($productTotal));
            }
        }
        return $subTotal;
}

use java::lang::Object ();
# use java::io::Serializable ();
use java::util::HashMap ();
use java::util::Set ();
# lazy: use org::allbinary::business::user::commerce::inventory::item::ItemInterface ();
# lazy: use org::allbinary::business::user::commerce::money::Money ();
# lazy: use org::allbinary::business::user::commerce::money::MoneyException ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntity ();
# lazy: use org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory ();
# lazy: use org::allbinary::logic::StdUtil ();
use org::allbinary::business::user::commerce::inventory::basket::BasketInterface ();

1;

