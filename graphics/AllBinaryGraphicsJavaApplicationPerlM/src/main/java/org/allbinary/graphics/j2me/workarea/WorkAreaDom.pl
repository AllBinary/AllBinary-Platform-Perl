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

package org::allbinary::graphics::j2me::workarea::WorkAreaDom;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

our $WORKAREA = "workArea";
our $NAME = "name";
our $FRAMES = "frames";

sub _init_fields {
    my ($self) = @_;
    $self->{name} = undef unless exists $self->{name};
    $self->{canvasNodeList} = undef unless exists $self->{canvasNodeList};
}


sub new {
    my ($class, $document) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $workAreaNodeList = $document->getElementsByTagName($org::allbinary::graphics::j2me::workarea::WorkAreaDom::WORKAREA);
        if (defined($workAreaNodeList)) {
            my $numberOfworkAreas = $workAreaNodeList->getLength();
            if ($numberOfworkAreas == 1) {
                my $numberOfNodes = $workAreaNodeList->getLength();
                my $nameNode = ($java::lang::Object::jloaded{'org::allbinary::dom::DomHelper'} // java::lang::Object::jload('org::allbinary::dom::DomHelper'))->getInstance()->searchNodeList_jsig_String_NodeList($org::allbinary::graphics::j2me::workarea::WorkAreaDom::NAME, $workAreaNodeList->item(0)->getChildNodes());
                my $nameTextNode = $nameNode->getFirstChild();
                $self->{name} = $nameTextNode->getNodeValue();
            } else {
                die java::lang::Throwable::jnew('java::lang::Exception', "Wrong Number of WorkAreas: " . $numberOfworkAreas);
            }
            $self->{canvasNodeList} = ($java::lang::Object::jloaded{'org::allbinary::dom::DomHelper'} // java::lang::Object::jload('org::allbinary::dom::DomHelper'))->getInstance()->getChildrenWithoutTextNodes($org::allbinary::graphics::j2me::workarea::WorkAreaDom::FRAMES, $workAreaNodeList->item(0)->getChildNodes());
        } else {
            die java::lang::Throwable::jnew('java::lang::Exception', "workArea Node Not Found");
        }
    return $self;
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub getCanvasNodes {
    my ($self) = @_;
        return $self->{canvasNodeList};
}

use java::lang::Object ();
# lazy: use org::allbinary::dom::DomHelper ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::w3c::dom::Document ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::w3c::dom::NodeList ();

1;

