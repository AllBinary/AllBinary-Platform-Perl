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

package org::allbinary::game::score::HighScores;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::game::score::HighScoresInterface';


sub _init_fields {
    my ($self) = @_;
    $self->{orderedHighScoresList} = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
    $self->{name} = undef unless exists $self->{name};
    $self->{heading} = undef unless exists $self->{heading};
    $self->{columnOneHeading} = "Name";
    $self->{columnTwoHeading} = undef unless exists $self->{columnTwoHeading};
}


sub new {
    my ($class, $name, $heading, $columnTwoHeading) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
        $self->{name} = $name;
        $self->{heading} = $heading;
        $self->{columnTwoHeading} = $columnTwoHeading;
    return $self;
}


sub setList {
    my ($self, $orderedHighScoresList) = @_;
        $self->{orderedHighScoresList} = $orderedHighScoresList;
}


sub getList {
    my ($self) = @_;
        return $self->{orderedHighScoresList};
}


sub getName {
    my ($self) = @_;
        return $self->{name};
}


sub getTotal {
    my ($self) = @_;
        return $self->getList()->size();
}


sub addHighScore {
    my ($self, $newHighScore) = @_;
        $self->{orderedHighScoresList}->add($newHighScore);
}


sub getHeading {
    my ($self) = @_;
        return $self->{heading};
}


sub getColumnOneHeading {
    my ($self) = @_;
        return $self->{columnOneHeading};
}


sub getColumnTwoHeading {
    my ($self) = @_;
        return $self->{columnTwoHeading};
}


# throws Exception
sub isBestScore {
    my ($self, $newHighScore) = @_;
        return 0;
}


sub toString {
    my ($self) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("HighScores: ");
        $stringBuffer->append($self->{heading});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
        $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{TOTAL_LABEL});
        $stringBuffer->appendint($self->{orderedHighScoresList}->size());
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::game::score::HighScoresInterface ();

1;

