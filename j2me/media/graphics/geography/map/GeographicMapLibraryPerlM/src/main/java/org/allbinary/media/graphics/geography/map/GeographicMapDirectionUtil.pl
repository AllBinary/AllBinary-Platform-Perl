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

package org::allbinary::media::graphics::geography::map::GeographicMapDirectionUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::graphics::geography::map::GeographicMapDirectionUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{MESSAGE} = "Cell Position should have been cached!!!";
    $self->{ERROR} = "Error: ";
    $self->{EQUAL} = " == ";
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::graphics::geography::map::GeographicMapDirectionUtil::instance;
}


sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub getDirectionFromCellPositionToAdjacentCellPosition {
    my ($self, $fromGeographicMapCellPosition, $toGeographicMapCellPosition) = @_;
        my $fromColumn = $fromGeographicMapCellPosition->getColumn();
        my $fromRow = $fromGeographicMapCellPosition->getRow();
        my $goColumn = $toGeographicMapCellPosition->getColumn();
        my $goRow = $toGeographicMapCellPosition->getRow();
        my $directionFactory = ($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance();
        if ((((($fromColumn - 1) & 4294967295) ^ 2147483648) - 2147483648) == $goColumn) {
            return $directionFactory->{LEFT};
        } elsif ((((($fromColumn + 1) & 4294967295) ^ 2147483648) - 2147483648) == $goColumn) {
            return $directionFactory->{RIGHT};
        } elsif ((((($fromRow - 1) & 4294967295) ^ 2147483648) - 2147483648) == $goRow) {
            return $directionFactory->{UP};
        } elsif ((((($fromRow + 1) & 4294967295) ^ 2147483648) - 2147483648) == $goRow) {
            return $directionFactory->{DOWN};
        } elsif (java::lang::Object::jsame($fromGeographicMapCellPosition, $toGeographicMapCellPosition)
            ) {
            return $directionFactory->{NO_DIRECTION};
        } elsif ($fromRow == $goRow && $fromColumn == $goColumn) {
            die java::lang::Throwable::jnew('java::lang::Exception', $self->{MESSAGE});
        }
        return $directionFactory->{NOT_BORDERED_WITH};
}


# throws Exception
sub getEightDirectionFromCellPositionToAdjacentCellPosition {
    my ($self, $fromGeographicMapCellPosition, $toGeographicMapCellPosition) = @_;
        my $fromColumn = $fromGeographicMapCellPosition->getColumn();
        my $fromRow = $fromGeographicMapCellPosition->getRow();
        my $goColumn = $toGeographicMapCellPosition->getColumn();
        my $goRow = $toGeographicMapCellPosition->getRow();
        my $directionFactory = ($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance();
        if ($fromRow == $goRow) {
            if ((((($fromColumn - 1) & 4294967295) ^ 2147483648) - 2147483648) == $goColumn) {
                return $directionFactory->{LEFT};
            } elsif ((((($fromColumn + 1) & 4294967295) ^ 2147483648) - 2147483648) == $goColumn) {
                return $directionFactory->{RIGHT};
            }
        } elsif ((((($fromRow - 1) & 4294967295) ^ 2147483648) - 2147483648) == $goRow) {
            if ($fromColumn == $goColumn) {
                return $directionFactory->{UP};
            }
            if ((((($fromColumn - 1) & 4294967295) ^ 2147483648) - 2147483648) == $goColumn) {
                return $directionFactory->{UP_LEFT};
            } elsif ((((($fromColumn + 1) & 4294967295) ^ 2147483648) - 2147483648) == $goColumn) {
                return $directionFactory->{UP_RIGHT};
            }
        } elsif ((((($fromRow + 1) & 4294967295) ^ 2147483648) - 2147483648) == $goRow) {
            if ($fromColumn == $goColumn) {
                return $directionFactory->{DOWN};
            }
            if ((((($fromColumn - 1) & 4294967295) ^ 2147483648) - 2147483648) == $goColumn) {
                return $directionFactory->{DOWN_LEFT};
            } elsif ((((($fromColumn + 1) & 4294967295) ^ 2147483648) - 2147483648) == $goColumn) {
                return $directionFactory->{DOWN_RIGHT};
            }
        } elsif (java::lang::Object::jsame($fromGeographicMapCellPosition, $toGeographicMapCellPosition)
            ) {
            return $directionFactory->{NO_DIRECTION};
        } elsif ($fromRow == $goRow && $fromColumn == $goColumn) {
            die java::lang::Throwable::jnew('java::lang::Exception', $self->{MESSAGE});
        }
        return $directionFactory->{NOT_BORDERED_WITH};
}


# throws Exception
sub getDirectionFromCellPositionToCellPosition {
    my ($self, $fromGeographicMapCellPosition, $toGeographicMapCellPosition) = @_;
        my $fromColumn = $fromGeographicMapCellPosition->getColumn();
        my $fromRow = $fromGeographicMapCellPosition->getRow();
        my $goColumn = $toGeographicMapCellPosition->getColumn();
        my $goRow = $toGeographicMapCellPosition->getRow();
        my $directionFactory = ($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance();
        if ($fromColumn > $goColumn) {
            return $directionFactory->{LEFT};
        } elsif ($fromColumn < $goColumn) {
            return $directionFactory->{RIGHT};
        } elsif ($fromRow > $goRow) {
            return $directionFactory->{UP};
        } elsif ($fromRow < $goRow) {
            return $directionFactory->{DOWN};
        }
        my $stringMaker = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $string = java::lang::Object::jstring($stringMaker->append(($java::lang::Object::jloaded{'org::allbinary::graphics::CellPosition'} // java::lang::Object::jload('org::allbinary::graphics::CellPosition'))->toStringCellPosition($fromGeographicMapCellPosition))->append(" == ")->append(($java::lang::Object::jloaded{'org::allbinary::graphics::CellPosition'} // java::lang::Object::jload('org::allbinary::graphics::CellPosition'))->toStringCellPosition($toGeographicMapCellPosition)));
        $stringMaker->delete(0, java::lang::Object::jstring_call($stringMaker, 'length'));
        die java::lang::Throwable::jnew('java::lang::Exception', java::lang::Object::jstring($stringMaker->append("Error: ")->append($string)));
}


# throws Exception
sub getEightDirectionFromCellPositionToCellPosition {
    my ($self, $fromGeographicMapCellPosition, $toGeographicMapCellPosition) = @_;
        my $fromColumn = $fromGeographicMapCellPosition->getColumn();
        my $fromRow = $fromGeographicMapCellPosition->getRow();
        my $goColumn = $toGeographicMapCellPosition->getColumn();
        my $goRow = $toGeographicMapCellPosition->getRow();
        my $directionFactory = ($java::lang::Object::jloaded{'org::allbinary::direction::DirectionFactory'} // java::lang::Object::jload('org::allbinary::direction::DirectionFactory'))->getInstance();
        if (java::lang::Object::jsame($fromGeographicMapCellPosition, $toGeographicMapCellPosition)
            ) {
            return $directionFactory->{NO_DIRECTION};
        } elsif ($fromRow == $goRow) {
            if ($fromColumn > $goColumn) {
                return $directionFactory->{LEFT};
            } elsif ($fromColumn < $goColumn) {
                return $directionFactory->{RIGHT};
            }
        } elsif ($fromRow > $goRow) {
            if ($fromColumn > $goColumn) {
                return $directionFactory->{UP_LEFT};
            } elsif ($fromColumn < $goColumn) {
                return $directionFactory->{UP_RIGHT};
            } elsif ($fromColumn == $goColumn) {
                return $directionFactory->{UP};
            }
        } elsif ($fromRow < $goRow) {
            if ($fromColumn > $goColumn) {
                return $directionFactory->{DOWN_LEFT};
            } elsif ($fromColumn < $goColumn) {
                return $directionFactory->{DOWN_RIGHT};
            } elsif ($fromColumn == $goColumn) {
                return $directionFactory->{DOWN};
            }
        }
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append($self->{ERROR});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::graphics::CellPosition'} // java::lang::Object::jload('org::allbinary::graphics::CellPosition'))->toStringCellPosition($fromGeographicMapCellPosition));
        $stringBuffer->append($self->{EQUAL});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::graphics::CellPosition'} // java::lang::Object::jload('org::allbinary::graphics::CellPosition'))->toStringCellPosition($toGeographicMapCellPosition));
        die java::lang::Throwable::jnew('java::lang::Exception', java::lang::Object::jstring($stringBuffer));
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::direction::Direction ();
# lazy: use org::allbinary::direction::DirectionFactory ();
# lazy: use org::allbinary::graphics::CellPosition ();

1;

