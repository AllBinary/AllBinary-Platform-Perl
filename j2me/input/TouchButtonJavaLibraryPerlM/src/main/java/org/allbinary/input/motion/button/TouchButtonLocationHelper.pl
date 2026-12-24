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

package org::allbinary::input::motion::button::TouchButtonLocationHelper;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use POSIX ();
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{totalColumns} = 0 unless exists $self->{totalColumns};
    $self->{totalRows} = 0 unless exists $self->{totalRows};
    $self->{columnsRemainder} = 0 unless exists $self->{columnsRemainder};
    $self->{rowsRemainder} = 0 unless exists $self->{rowsRemainder};
    $self->{columnsRemainderHalf} = 0 unless exists $self->{columnsRemainderHalf};
    $self->{rowsRemainderHalf} = 0 unless exists $self->{rowsRemainderHalf};
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        my $buttonSize = ($java::lang::Object::jloaded{'org::allbinary::input::motion::button::CommonButtons'} // java::lang::Object::jload('org::allbinary::input::motion::button::CommonButtons'))->getInstance()->{STANDARD_BUTTON_SIZE};
        my $displayInfo = ($java::lang::Object::jloaded{'org::allbinary::graphics::displayable::DisplayInfoSingleton'} // java::lang::Object::jload('org::allbinary::graphics::displayable::DisplayInfoSingleton'))->getInstance();
        $self->{totalColumns} = java::lang::Object::jround_int(do { my $jl = $displayInfo->getLastWidth(); my $jr = $buttonSize; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
        $self->{totalRows} = java::lang::Object::jround_int(do { my $jl = $displayInfo->getLastHeight(); my $jr = $buttonSize; $jr ? $jl / $jr : java::lang::Object::jddiv0($jl, $jr) });
        $self->{columnsRemainder} = do { use integer; $displayInfo->getLastWidth() % $buttonSize };
        $self->{columnsRemainderHalf} = (do { use integer; $self->{columnsRemainder} >> 1 });
        $self->{rowsRemainder} = do { use integer; $displayInfo->getLastHeight() % $buttonSize };
        $self->{rowsRemainderHalf} = (do { use integer; $self->{rowsRemainder} >> 1 });
    return $self;
}


sub getTotalColumns {
    my ($self) = @_;
        return $self->{totalColumns};
}


sub getTotalRows {
    my ($self) = @_;
        return $self->{totalRows};
}


sub getColumnsRemainder {
    my ($self) = @_;
        return $self->{columnsRemainder};
}


sub getRowsRemainder {
    my ($self) = @_;
        return $self->{rowsRemainder};
}


sub getColumnsRemainderHalf {
    my ($self) = @_;
        return $self->{columnsRemainderHalf};
}


sub getRowsRemainderHalf {
    my ($self) = @_;
        return $self->{rowsRemainderHalf};
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("totalColumns: ");
        $stringBuffer->appendint($self->{totalColumns});
        $stringBuffer->append(" totalRows: ");
        $stringBuffer->appendint($self->{totalRows});
        $stringBuffer->append(" columnsRemainder: ");
        $stringBuffer->appendint($self->{columnsRemainder});
        $stringBuffer->append(" rowsRemainder: ");
        $stringBuffer->appendint($self->{rowsRemainder});
        $stringBuffer->append(" columnsRemainderHalf: ");
        $stringBuffer->appendint($self->{columnsRemainderHalf});
        $stringBuffer->append(" rowsRemainderHalf: ");
        $stringBuffer->appendint($self->{rowsRemainderHalf});
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
# lazy: use org::allbinary::graphics::displayable::DisplayInfoSingleton ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::input::motion::button::CommonButtons ();

1;

