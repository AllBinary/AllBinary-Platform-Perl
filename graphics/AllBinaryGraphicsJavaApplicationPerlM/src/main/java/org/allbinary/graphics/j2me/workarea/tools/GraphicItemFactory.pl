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

package org::allbinary::graphics::j2me::workarea::tools::GraphicItemFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::graphics::j2me::workarea::tools::GraphicItemFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{graphicItems} = undef unless exists $self->{graphicItems};
    $self->{DEFAULT} = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::SelectionToolFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::SelectionToolFactory'))->new();
}


sub getInstance_j0 {
    my ($class) = @_;
        return $org::allbinary::graphics::j2me::workarea::tools::GraphicItemFactory::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{graphicItems} = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        $self->{graphicItems}->put(($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem'))->getStaticName(), ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItemFactory'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItemFactory'))->new());
    return $self;
}


sub getInstance_j1_1 {
    my ($self, $itemName) = @_;
        my $graphicsItemInterfaceFactoryInterface = $self->{graphicItems}->get($itemName);
        if (!defined($graphicsItemInterfaceFactoryInterface)) {
            $graphicsItemInterfaceFactoryInterface = $self->{DEFAULT};
        }
        return $graphicsItemInterfaceFactoryInterface;
}
BEGIN { *getInstance_jsig_String = \&getInstance_j1_1; }


# throws Exception
sub getInstance_j1_2 {
    my ($self, $graphicItemNodeList) = @_;
        my $numberOfItems = $graphicItemNodeList->size();
        my $graphicItemHashMap = ($java::lang::Object::jloaded{'org::allbinary::logic::StdUtil'} // java::lang::Object::jload('org::allbinary::logic::StdUtil'))->getInstance()->createHashMap();
        if ('org::allbinary::log::LOGGING'->contains(($org::allbinary::log::LOGGING::MENUEVENT // java::lang::Object::jstatic('org::allbinary::log::LOGGING', 'MENUEVENT')))) {
        }
        for (my $index = 0; $index < $numberOfItems; $index++) {
            my $graphicItem = ($java::lang::Object::jloaded{'org::allbinary::graphics::j2me::workarea::tools::GraphicItemBuilder'} // java::lang::Object::jload('org::allbinary::graphics::j2me::workarea::tools::GraphicItemBuilder'))->getInstance($graphicItemNodeList->get($index));
            $graphicItemHashMap->put($graphicItem->getTreeNode(), $graphicItem);
        }
        return $graphicItemHashMap;
}
BEGIN { *getInstance_jsig_BasicArrayList = \&getInstance_j1_2; }

sub getInstance {
    my ($invocant, @arguments) = @_;
    return getInstance_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return getInstance_j1($invocant, @arguments) if scalar(@arguments) == 1;
    die "No method getInstance takes " . scalar(@arguments) . " arguments";
}

sub getInstance_j1 {
    my ($invocant, @arguments) = @_;
    return getInstance_j1_1($invocant, @arguments) if 1 && !ref($arguments[0]);
    return getInstance_j1_2($invocant, @arguments);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
use java::util::HashMap ();
use org::allbinary::log::LOGGING ();
# lazy: use org::allbinary::logic::StdUtil ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::w3c::dom::Node ();
# lazy: use org::allbinary::graphics::j2me::workarea::tools::SelectionToolFactory ();
# lazy: use org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItem ();
# lazy: use org::allbinary::graphics::j2me::workarea::tools::LinesGraphicItemFactory ();
# lazy: use org::allbinary::graphics::j2me::workarea::tools::GraphicItemBuilder ();

1;

