# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

package org::allbinary::game::layer::AdvancedRTSLayerFormFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::RTSLayerFormFactory';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{scrollSelectionForm} = undef unless exists $self->{scrollSelectionForm};
}


sub new {
    my ($class, $label, $itemArrayFactoryInterface) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        my $scrollSelectionForm = ($java::lang::Object::jloaded{'org::allbinary::graphics::form::ScrollSelectionForm'} // java::lang::Object::jload('org::allbinary::graphics::form::ScrollSelectionForm'))->getNullScrollSelectionForm();
        try {
            my $items = $itemArrayFactoryInterface->getItems();
            $scrollSelectionForm = ($java::lang::Object::jloaded{'org::allbinary::game::layer::RTSScrollSelectionFormFactory'} // java::lang::Object::jload('org::allbinary::game::layer::RTSScrollSelectionFormFactory'))->getInstance($label, $items);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, $commonStrings->{CONSTRUCTOR}, $e);
            } else { die $jexception; }}
        $self->{scrollSelectionForm} = $scrollSelectionForm;
    return $self;
}


sub getInstance {
    my ($self, $rtsLayer) = @_;
    return $self->SUPER::getInstance(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getInstance');
        return $self->{scrollSelectionForm};
}

use java::lang::Object ();
use org::allbinary::game::input::RTSLayerFormFactory ();
# lazy: use org::allbinary::graphics::form::item::ABCustomItem ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::graphics::form::ScrollSelectionForm ();
# lazy: use org::allbinary::graphics::form::item::ItemArraySingletonFactoryInterface ();
# lazy: use org::allbinary::game::layer::RTSScrollSelectionFormFactory ();

1;

