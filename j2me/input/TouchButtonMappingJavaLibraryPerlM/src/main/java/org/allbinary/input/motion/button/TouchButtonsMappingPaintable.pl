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

package org::allbinary::input::motion::button::TouchButtonsMappingPaintable;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graphics::paint::Paintable';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
    $self->{foregroundColor} = 0 unless exists $self->{foregroundColor};
    $self->{paintableTable} = [map { [(undef) x (0)] } 1 .. (0)];
    $self->{touchButtonLocationHelper} = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonLocationHelper'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonLocationHelper'))->new();
}


sub new {
    my ($class, $basicColor) = @_;
    @{$java::lang::Object::jpre{$class}}{'foregroundColor'} = (0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{foregroundColor} = int($basicColor // java::lang::Object::jnpe());
        $self->init();
    return $self;
}


sub init {
    my ($self) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::init');
        try {
            $self->{paintableTable} = $self->createPaintableTable();
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
            $self->{logUtil}->put($commonStrings->{EXCEPTION}, $self, "updateRectangle", $e);
            } else { die $jexception; }}
}


# throws Exception
sub createPaintableTable {
    my ($self) = @_;
    return $self->SUPER::createPaintableTable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::createPaintableTable');
        my $totalColumns = $self->{touchButtonLocationHelper}->getTotalColumns();
        my $totalRows = $self->{touchButtonLocationHelper}->getTotalRows();
        my $paintableTable = [map { [(undef) x ($totalRows)] } 1 .. ($totalColumns)];
        my $cellPositionFactory = ($java::lang::Object::jloaded{'org::allbinary::graphics::CellPositionFactory'} // java::lang::Object::jload('org::allbinary::graphics::CellPositionFactory'))->getInstance();
        my $commonButtons = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::CommonButtons'} // java::lang::Object::jload('org::allbinary::input::motion::button::CommonButtons'))->getInstance();
        for (my $index = (((($totalColumns - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            for (my $rowIndex = (((($totalRows - 1) & 4294967295) ^ 2147483648) - 2147483648); $rowIndex >= 0; $rowIndex--) {
                do { my $ja = $self->{paintableTable}->[$index]; my $ji = $rowIndex; $ja->[$ji] = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButton'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButton'))->createButton(($java::lang::Object::jloaded{'org::allbinary::input::motion::button::BasicTouchInputFactory'} // java::lang::Object::jload('org::allbinary::input::motion::button::BasicTouchInputFactory'))->getInstance()->{NONE}, ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::TouchButtonBlankResource'} // java::lang::Object::jload('org::allbinary::input::motion::button::TouchButtonBlankResource'))->getInstance(), $commonButtons->{NORMAL_BUTTON}, $cellPositionFactory->getInstanceColRow($index, $rowIndex), $self->{touchButtonLocationHelper}->getColumnsRemainderHalf(), $self->{touchButtonLocationHelper}->getRowsRemainderHalf()) };
            }
        }
        return $paintableTable;
}


sub paint {
    my ($self, $graphics) = @_;
    return $self->SUPER::paint(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::paint');
        my $totalColumns = $self->{touchButtonLocationHelper}->getTotalColumns();
        my $totalRows = $self->{touchButtonLocationHelper}->getTotalRows();
        for (my $index = (((($totalColumns - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            for (my $rowIndex = (((($totalRows - 1) & 4294967295) ^ 2147483648) - 2147483648); $rowIndex >= 0; $rowIndex--) {
                $self->{paintableTable}->[$index]->[$rowIndex]->paint($graphics);
            }
        }
}

use java::lang::Object ();
# lazy: use javax::microedition::lcdui::Graphics ();
# lazy: use org::allbinary::graphics::CellPositionFactory ();
# lazy: use org::allbinary::graphics::color::BasicColor ();
use org::allbinary::graphics::paint::Paintable ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::input::motion::button::TouchButtonLocationHelper ();
# lazy: use org::allbinary::input::motion::button::CommonButtons ();
# lazy: use org::allbinary::input::motion::button::TouchButton ();
# lazy: use org::allbinary::input::motion::button::BasicTouchInputFactory ();
# lazy: use org::allbinary::input::motion::button::TouchButtonBlankResource ();

1;

