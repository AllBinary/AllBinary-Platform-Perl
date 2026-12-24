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

package org::allbinary::input::automation::module::DefaultListModelHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{defaultListModel} = undef unless exists $self->{defaultListModel};
    $self->{vector} = undef unless exists $self->{vector};
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{vector} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        $self->{defaultListModel} = 'javax::swing::DefaultListModel'->new();
    return $self;
}


sub initDefaultModelList {
    my ($self) = @_;
        $self->{defaultListModel} = 'javax::swing::DefaultListModel'->new();
        my $size = $self->{vector}->size();
        for (my $index = 0; $index < $size; $index++) {
            my $moduleName = $self->{vector}->get($index);
            $self->{defaultListModel}->addElement($moduleName);
        }
}


sub getListModel {
    my ($self) = @_;
        return $self->{defaultListModel};
}


sub add {
    my ($self, $string) = @_;
        $self->{vector}->add($string);
}


sub remove {
    my ($self, $string) = @_;
        $self->{vector}->remove($string);
}

use java::lang::Object ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# use javax::swing::DefaultListModel ();
# use javax::swing::ListModel ();
# lazy: use org::allbinary::logic::StdUtil ();

1;

