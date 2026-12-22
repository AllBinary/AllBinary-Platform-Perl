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

package org::allbinary::game::input::mapping::InputToGameKeyMapping;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::game::input::mapping::InputMapping';

tie our $instance, 'java::lang::LazyStatic', sub { ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT} };

sub _init_fields {
    my ($self) = @_;
    $self->{gameKeyFactory} = ($java::lang::Object::jloaded{'org::allbinary::game::input::GameKeyFactory'} // java::lang::Object::jload('org::allbinary::game::input::GameKeyFactory'))->getInstance();
    $self->{mappedGameKeys} = [$self->{gameKeyFactory}->{UP}, $self->{gameKeyFactory}->{DOWN}, $self->{gameKeyFactory}->{LEFT}, $self->{gameKeyFactory}->{RIGHT}];
    $self->{platformToGameKeyMapping} = [(undef) x (($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance()->{MAX})];
    $self->{negativePlatformToGameKeyMapping} = [(undef) x (0)];
}


sub getNullInstance {
    my ($class) = @_;
        if (java::lang::Object::jsame(do { my $jc = $org::allbinary::game::input::mapping::InputToGameKeyMapping::instance; $jc }, ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT})
            ) {
            $org::allbinary::game::input::mapping::InputToGameKeyMapping::instance = 'org::allbinary::game::input::mapping::InputToGameKeyMapping'->new();
        }
        return $org::allbinary::game::input::mapping::InputToGameKeyMapping::instance;
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{logUtil}->putF($self->{commonStrings}->{START}, $self, $self->{commonStrings}->{CONSTRUCTOR});
        $self->clear();
    return $self;
}


sub clear {
    my ($self) = @_;
    return $self->SUPER::clear(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::clear');
        for (my $index = ((((scalar(@{$self->{platformToGameKeyMapping}}) - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            $self->{platformToGameKeyMapping}->[$index] = $self->{gameKeyFactory}->{NONE};
        }
}


sub removeAll {
    my ($self) = @_;
    return $self->SUPER::removeAll(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::removeAll');
        $self->SUPER::removeAll();
        $self->clear();
}


sub addMapping {
    my ($self, $inputToGameKeyMapping) = @_;
    return $self->SUPER::addMapping(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::addMapping');
        for (my $index = (((($inputToGameKeyMapping->getMaxMappable() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $input = $inputToGameKeyMapping->getInstance($index);
            if (!java::lang::Object::jsame($input, $self->{gameKeyFactory}->{NONE})
            ) {
                $self->addAll($input, $inputToGameKeyMapping->getMappedInput($input));
            }
        }
}


sub addAll {
    my ($self, $input, $list) = @_;
    return $self->SUPER::addAll(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::Input')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::addAll');
        for (my $index = (((($list->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            my $mappedToInput = $list->{objectArray}->[$index];
            $self->add($input, $mappedToInput);
        }
}


sub add {
    my ($self, $input, $mappedToInput) = @_;
    return $self->SUPER::add(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::Input')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::Input'))) && __PACKAGE__->can('SUPER::add');
        $self->SUPER::add($input, $mappedToInput);
        $self->set($input, $mappedToInput);
}


sub remove {
    my ($self, $input, $mappedToInput) = @_;
    return $self->SUPER::remove(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::Input')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::Input'))) && __PACKAGE__->can('SUPER::remove');
        $self->{logUtil}->putF(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{START_LABEL})->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($input))->append(" == ")->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($mappedToInput))), $self, "InputToGameKeyMapping::remove");
        $self->SUPER::remove($input, $mappedToInput);
        $self->set($input, $self->{gameKeyFactory}->{NONE});
}


sub set {
    my ($self, $input, $mappedToInput) = @_;
    return $self->SUPER::set(@_[1..$#_]) if (@_ != 3 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::game::input::Input')) || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::Input'))) && __PACKAGE__->can('SUPER::set');
        my $id = $mappedToInput->getId();
        if ($id >= 0 && $id < scalar(@{$self->{platformToGameKeyMapping}})) {
            $self->{platformToGameKeyMapping}->[$id] = $input;
        }
}


sub getMaxMappable {
    my ($self) = @_;
    return $self->SUPER::getMaxMappable(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getMaxMappable');
        return scalar(@{$self->{platformToGameKeyMapping}});
}


sub getReverseInstance {
    my ($self, $id) = @_;
    return $self->SUPER::getReverseInstance(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getReverseInstance');
        my $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
        my $inputFactory = ($java::lang::Object::jloaded{'org::allbinary::game::input::InputFactory'} // java::lang::Object::jload('org::allbinary::game::input::InputFactory'))->getInstance();
        for (my $index = 0; $index < scalar(@{$self->{platformToGameKeyMapping}}); $index++) {
            if ($self->{platformToGameKeyMapping}->[$index]->getId() == $id) {
                my $input = $inputFactory->getInstanceById($index);
                if (defined($input)) {
                    $list->add($input);
                }
            }
        }
        return $list;
}


# throws Exception
sub initGameKey {
    my ($self, $canvas, $gameKey) = @_;
    return $self->SUPER::initGameKey(@_[1..$#_]) if (@_ != 3 || (defined($_[2]) && !UNIVERSAL::isa($_[2], 'org::allbinary::game::input::GameKey'))) && __PACKAGE__->can('SUPER::initGameKey');
        my $key = $canvas->getKeyCode($gameKey->getId());
        if ($key < 0 && ((((-($key)) & 4294967295) ^ 2147483648) - 2147483648) < scalar(@{$self->{negativePlatformToGameKeyMapping}})) {
            $self->{negativePlatformToGameKeyMapping}->[((((-($key)) & 4294967295) ^ 2147483648) - 2147483648)] = $gameKey;
        } elsif ($key > 0) {
            if (java::lang::Object::jsame($self->{platformToGameKeyMapping}->[$key], $self->{gameKeyFactory}->{NONE})
            ) {
                $self->{platformToGameKeyMapping}->[$key] = $gameKey;
            }
        } else {
            ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::PreLogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::PreLogUtil'))->putOE(java::lang::Object::jstring(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new()->append(java::lang::Object::jstring($gameKey))->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COLON_SEP})->appendint($key)), $self, $self->{commonStrings}->{INIT}, java::lang::Throwable::jnew('java::lang::Exception'));
        }
}


# throws Exception
sub getSmallestCanvasGameKeyCode {
    my ($self, $canvas) = @_;
    return $self->SUPER::getSmallestCanvasGameKeyCode(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getSmallestCanvasGameKeyCode');
        my $nextKey = 0;
        my $smallestKey = 0;
        for (my $index = scalar(@{$self->{mappedGameKeys}}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
            $nextKey = $canvas->getKeyCode($self->{mappedGameKeys}->[$index]->getId());
            if ($nextKey < $smallestKey) {
                $smallestKey = $nextKey;
            }
        }
        return $smallestKey;
}


sub init {
    my ($self, $canvas) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::init');
        try {
            my $negativePlatformToGameKeyMapping = [(undef) x (0)];
            my $smallestKey = $self->getSmallestCanvasGameKeyCode($canvas);
            if ($smallestKey < 0) {
                (--$smallestKey < -2147483648 && ($smallestKey = 2147483647));
                if ($smallestKey < -256) {
                    $smallestKey = -256;
                }
                $negativePlatformToGameKeyMapping = [(undef) x (((((-($smallestKey)) & 4294967295) ^ 2147483648) - 2147483648))];
                for (my $index = scalar(@{$negativePlatformToGameKeyMapping}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
                    $negativePlatformToGameKeyMapping->[$index] = $self->{gameKeyFactory}->{NONE};
                }
                $self->{negativePlatformToGameKeyMapping} = $negativePlatformToGameKeyMapping;
            }
            for (my $index = scalar(@{$self->{mappedGameKeys}}); (--$index < -2147483648 ? ($index = 2147483647) : $index) >= 0; ) {
                $self->initGameKey($canvas, $self->{mappedGameKeys}->[$index]);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if (1) { my $t = $jexception;
            $self->{logUtil}->put($self->{commonStrings}->{EXCEPTION}, $self, $self->{commonStrings}->{INIT}, $t);
            } else { die $jexception; }}
}


sub getInstanceForCanvas {
    my ($self, $canvas, $id) = @_;
    return $self->SUPER::getInstanceForCanvas(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::getInstanceForCanvas');
        if ($id >= 0 && $id < scalar(@{$self->{platformToGameKeyMapping}})) {
            return $self->{platformToGameKeyMapping}->[$id];
        } elsif ($id < 0 && ((((-($id)) & 4294967295) ^ 2147483648) - 2147483648) < scalar(@{$self->{negativePlatformToGameKeyMapping}})) {
            return $self->{negativePlatformToGameKeyMapping}->[((((-($id)) & 4294967295) ^ 2147483648) - 2147483648)];
        } else {
            return $self->{gameKeyFactory}->{NONE};
        }
}


sub getInstance {
    my ($self, $id) = @_;
    return $self->SUPER::getInstance(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::getInstance');
        if ($id >= 0 && $id < scalar(@{$self->{platformToGameKeyMapping}})) {
            return $self->{platformToGameKeyMapping}->[$id];
        } elsif ($id < 0 && ((((-($id)) & 4294967295) ^ 2147483648) - 2147483648) < scalar(@{$self->{negativePlatformToGameKeyMapping}})) {
            return $self->{negativePlatformToGameKeyMapping}->[((((-($id)) & 4294967295) ^ 2147483648) - 2147483648)];
        } else {
            return $self->{gameKeyFactory}->{NONE};
        }
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use javax::microedition::lcdui::Canvas ();
# lazy: use org::allbinary::game::input::GameKey ();
# lazy: use org::allbinary::game::input::GameKeyFactory ();
# lazy: use org::allbinary::game::input::Input ();
# lazy: use org::allbinary::game::input::InputFactory ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::communication::log::PreLogUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
use org::allbinary::game::input::mapping::InputMapping ();

1;

