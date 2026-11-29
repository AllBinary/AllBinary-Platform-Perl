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

package org::allbinary::gui::swing::workers::JListSwingWorker;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{jList} = undef unless exists $self->{jList};
    $self->{listModel} = undef unless exists $self->{listModel};
}


sub new {
    my ($class, $jList, $listModel) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->setJList($jList);
        $self->setListModel($listModel);
    return $self;
}


sub doInBackground {
    my ($self) = @_;
    return $self->SUPER::doInBackground(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::doInBackground');
        return undef;
}


sub done {
    my ($self) = @_;
    return $self->SUPER::done(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::done');
        $self->getJList()->setModel($self->getListModel());
}


sub getJList {
    my ($self) = @_;
    return $self->SUPER::getJList(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getJList');
        return $self->{jList};
}


sub setJList {
    my ($self, $jList) = @_;
    return $self->SUPER::setJList(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setJList');
        $self->{jList} = $jList;
}


sub getListModel {
    my ($self) = @_;
    return $self->SUPER::getListModel(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getListModel');
        return $self->{listModel};
}


sub setListModel {
    my ($self, $listModel) = @_;
    return $self->SUPER::setListModel(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::setListModel');
        $self->{listModel} = $listModel;
}

use java::lang::Object ();
# use javax::swing::SwingWorker ();
# use javax::swing::JList ();
# use javax::swing::ListModel ();

1;

