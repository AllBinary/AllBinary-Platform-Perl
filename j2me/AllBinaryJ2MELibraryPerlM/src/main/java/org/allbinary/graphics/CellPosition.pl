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

package org::allbinary::graphics::CellPosition;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::graph::V';


sub _init_fields {
    my ($self) = @_;
    $self->{id} = 0 unless exists $self->{id};
    $self->{column} = 0 unless exists $self->{column};
    $self->{row} = 0 unless exists $self->{row};
}


sub new {
    my ($class, $column, $row, $columns, $rows) = @_;
    @{$java::lang::Object::jpre{$class}}{'id', 'column', 'row'} = (0, 0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{column} = $column;
        $self->{row} = $row;
        $self->{id} = ((((((((($row * $columns) & 4294967295) ^ 2147483648) - 2147483648)) + $column) & 4294967295) ^ 2147483648) - 2147483648);
    return $self;
}


sub getColumn {
    my ($self) = @_;
    return $self->SUPER::getColumn(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getColumn');
        return $self->{column};
}


sub getRow {
    my ($self) = @_;
    return $self->SUPER::getRow(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getRow');
        return $self->{row};
}


sub toString {
    my ($self) = @_;
    return $self->SUPER::toString(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::toString');
        return 'org::allbinary::graphics::CellPosition'->toStringColRow($self->getColumn(), $self->getRow());
}


sub toStringCellPosition {
    my ($class, $basicGeographicMapCellPosition) = @_;
        return 'org::allbinary::graphics::CellPosition'->toStringColRow($basicGeographicMapCellPosition->getColumn(), $basicGeographicMapCellPosition->getRow());
}


sub toStringColRow {
    my ($class, $i_column, $i_row) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        $stringBuffer->append($commonSeps->{PARENTHESIS_OPEN});
        $stringBuffer->appendint($i_column);
        $stringBuffer->append($commonSeps->{COMMA});
        $stringBuffer->appendint($i_row);
        $stringBuffer->append($commonSeps->{PARENTHESIS_CLOSE});
        return java::lang::Object::jstring($stringBuffer);
}


sub getId {
    my ($self) = @_;
    return $self->SUPER::getId(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getId');
        return $self->{id};
}

use java::lang::Object ();
use org::allbinary::graph::V ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonSeps ();

1;

