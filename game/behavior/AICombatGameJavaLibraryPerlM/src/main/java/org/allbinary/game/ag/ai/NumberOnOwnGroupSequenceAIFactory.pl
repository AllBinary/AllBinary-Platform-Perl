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

package org::allbinary::game::ag::ai::NumberOnOwnGroupSequenceAIFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


# throws Exception
sub getInstance {
    my ($self, $hashtable, $artificialIntelligenceInterface, $ownerLayerInterface, $gameInput) = @_;
        my $integerArray = ($java::lang::Object::jloaded{'org::allbinary::game::ag::ai::NumberInSameGroupSequence'} // java::lang::Object::jload('org::allbinary::game::ag::ai::NumberInSameGroupSequence'))->getInstance()->{NUMBER_ON_SAME_TEAM_SEQUENCE};
        my $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        for (my $index = 0; $index < scalar(@{$integerArray}); $index++) {
            my $integerCanBeNull = $hashtable->get($integerArray->[$index]);
            if (!defined($integerCanBeNull)) {
                last;
            }
            $list->add($integerCanBeNull);
        }
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $stringBuffer->append("Total AI Properties: ");
        $stringBuffer->appendint($list->size());
        $stringBuffer->append(" == Total AI: ");
        $stringBuffer->appendint(scalar(@{$artificialIntelligenceInterface}));
        $stringBuffer->append(" + 1");
        my $commonStrings = ($java::lang::Object::jloaded{'org::allbinary::string::CommonStrings'} // java::lang::Object::jload('org::allbinary::string::CommonStrings'))->getInstance();
        $self->{logUtil}->putF(java::lang::Object::jstring($stringBuffer), $self, $commonStrings->{GET_INSTANCE});
        if (((((scalar(@{$artificialIntelligenceInterface}) - 1) & 4294967295) ^ 2147483648) - 2147483648) > $list->size()) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Not enough AI properties.");
        }
        if (((((scalar(@{$artificialIntelligenceInterface}) - 1) & 4294967295) ^ 2147483648) - 2147483648) < $list->size()) {
            die java::lang::Throwable::jnew('java::lang::Exception', "Too Many AI properties.");
        }
        my $numberOnSameTeam = [(undef) x ($list->size())];
        for (my $index = 0; $index < scalar(@{$numberOnSameTeam}); $index++) {
            $numberOnSameTeam->[$index] = $list->{objectArray}->[$index];
        }
        return ($java::lang::Object::jloaded{'org::allbinary::game::ag::ai::NumberOnOwnGroupSequenceAI'} // java::lang::Object::jload('org::allbinary::game::ag::ai::NumberOnOwnGroupSequenceAI'))->new($numberOnSameTeam, $artificialIntelligenceInterface, $ownerLayerInterface, $gameInput);
}

use java::lang::Object ();
# lazy: use org::allbinary::ai::ArtificialIntelligenceInterface ();
# lazy: use org::allbinary::game::input::GameInput ();
# lazy: use org::allbinary::layer::AllBinaryLayer ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonStrings ();
# lazy: use org::allbinary::util::ABHashtable ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::allbinary::game::ag::ai::NumberInSameGroupSequence ();
# lazy: use org::allbinary::game::ag::ai::NumberOnOwnGroupSequenceAI ();

1;

