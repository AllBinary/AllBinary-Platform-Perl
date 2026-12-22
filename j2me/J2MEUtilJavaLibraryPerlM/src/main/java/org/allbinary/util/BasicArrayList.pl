# Generated Code Do Not Modify

#This is a very fast and simple resizable list.
package org::allbinary::util::BasicArrayList;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use parent -norequire,'java::lang::Object';

our $SIZE = ", Size: ";

sub _init_fields {
    my ($self) = @_;
    $self->{arrayUtil} = ($java::lang::Object::jloaded{'org::allbinary::util::ArrayUtil'} // java::lang::Object::jload('org::allbinary::util::ArrayUtil'))->getInstance();
    $self->{objectArray} = undef unless exists $self->{objectArray};
    $self->{currentIndex} = 0;
}


sub new {
    my ($class, $objectArray) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{objectArray} = $objectArray;
    return $self;
}


sub addAt {
    my ($self, $index, $element) = @_;
        if ($index > $self->{currentIndex} || $index < 0) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{INDEX_LABEL});
            $stringBuffer->appendint($index);
            $stringBuffer->append($org::allbinary::util::BasicArrayList::SIZE);
            $stringBuffer->appendint($self->{currentIndex});
            die java::lang::Throwable::jnew('java::lang::IndexOutOfBoundsException', java::lang::Object::jstring($stringBuffer));
        }
        $self->ensureCapacity((((($self->{currentIndex} + 1) & 4294967295) ^ 2147483648) - 2147483648));
        java::lang::System::arraycopy($self->{objectArray}, $index, $self->{objectArray}, (((($index + 1) & 4294967295) ^ 2147483648) - 2147483648), (((($self->{currentIndex} - $index) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{objectArray}->[$index] = $element;
        (++$self->{currentIndex} > 2147483647 && ($self->{currentIndex} = -2147483648));
}


sub add {
    my ($self, $anyType) = @_;
        $self->ensureCapacity((((($self->{currentIndex} + 1) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{objectArray}->[($self->{currentIndex}++ + 0 * ($self->{currentIndex} > 2147483647 && ($self->{currentIndex} = -2147483648)))] = $anyType;
        return 1;
}


sub removeAt {
    my ($self, $index) = @_;
        if ($index >= $self->{currentIndex}) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{INDEX_LABEL});
            $stringBuffer->appendint($index);
            $stringBuffer->append($org::allbinary::util::BasicArrayList::SIZE);
            $stringBuffer->appendint($self->{currentIndex});
            die java::lang::Throwable::jnew('java::lang::IndexOutOfBoundsException', java::lang::Object::jstring($stringBuffer));
        }
        my $oldValue = $self->{objectArray}->[$index];
        my $numMoved = (((($self->{currentIndex} - $index - 1) & 4294967295) ^ 2147483648) - 2147483648);
        if ($numMoved > 0) {
            java::lang::System::arraycopy($self->{objectArray}, (((($index + 1) & 4294967295) ^ 2147483648) - 2147483648), $self->{objectArray}, $index, $numMoved);
        }
        $self->{objectArray}->[(--$self->{currentIndex} < -2147483648 ? ($self->{currentIndex} = 2147483647) : $self->{currentIndex})] = undef;
        return $oldValue;
}


sub remove {
    my ($self, $anyType) = @_;
        if (!defined($anyType)) {
            for (my $index = 0; $index < $self->{currentIndex}; $index++) {
                if (!defined($self->{objectArray}->[$index])) {
                    my $numMoved = (((($self->{currentIndex} - $index - 1) & 4294967295) ^ 2147483648) - 2147483648);
                    if ($numMoved > 0) {
                        java::lang::System::arraycopy($self->{objectArray}, (((($index + 1) & 4294967295) ^ 2147483648) - 2147483648), $self->{objectArray}, $index, $numMoved);
                    }
                    $self->{objectArray}->[(--$self->{currentIndex} < -2147483648 ? ($self->{currentIndex} = 2147483647) : $self->{currentIndex})] = undef;
                    return 1;
                }
            }
        } else {
            for (my $index = 0; $index < $self->{currentIndex}; $index++) {
                if (java::lang::Object::jsame($anyType, $self->{objectArray}->[$index])
             || java::lang::Object::jequals($anyType, $self->{objectArray}->[$index])) {
                    my $numMoved = (((($self->{currentIndex} - $index - 1) & 4294967295) ^ 2147483648) - 2147483648);
                    if ($numMoved > 0) {
                        java::lang::System::arraycopy($self->{objectArray}, (((($index + 1) & 4294967295) ^ 2147483648) - 2147483648), $self->{objectArray}, $index, $numMoved);
                    }
                    $self->{objectArray}->[(--$self->{currentIndex} < -2147483648 ? ($self->{currentIndex} = 2147483647) : $self->{currentIndex})] = undef;
                    return 1;
                }
            }
        }
        return 0;
}


sub removeAll2 {
    my ($self, $list) = @_;
        my $result = 1;
        my $size = $list->size();
        for (my $index = 0; $index < $size; $index++) {
            if ($self->remove($list->get($index))) {
            } else {
                $result = 0;
            }
        }
        return $result;
}


sub addAll2 {
    my ($self, $list) = @_;
        $self->ensureCapacity((((($self->{currentIndex} + $list->{currentIndex}) & 4294967295) ^ 2147483648) - 2147483648));
        my $listSize = $list->{currentIndex};
        for (my $index = 0; $index < $listSize; $index++) {
            $self->{objectArray}->[($self->{currentIndex}++ + 0 * ($self->{currentIndex} > 2147483647 && ($self->{currentIndex} = -2147483648)))] = $list->{objectArray}->[$index];
        }
        return 1;
}


sub addAllList {
    my ($self, $list) = @_;
        my $newObjectArray = $list->toArray();
        return $self->addAll($newObjectArray);
}


sub addAll {
    my ($self, $newObjectArray) = @_;
        my $numSize = scalar(@{$newObjectArray});
        $self->ensureCapacity((((($self->{currentIndex} + $numSize) & 4294967295) ^ 2147483648) - 2147483648));
        java::lang::System::arraycopy($newObjectArray, 0, $self->{objectArray}, $self->{currentIndex}, $numSize);
        $self->{currentIndex} = (((($self->{currentIndex} + ($numSize)) & 4294967295) ^ 2147483648) - 2147483648);
        return $numSize != 0;
}


sub ensureCapacity {
    my ($self, $minSize) = @_;
        my $oldCapacity = scalar(@{$self->{objectArray}});
        if ($minSize > $oldCapacity) {
            my $newCapacity = (((((do { use integer; ((((($oldCapacity * 3) & 4294967295) ^ 2147483648) - 2147483648)) >> 1 }) + 1) & 4294967295) ^ 2147483648) - 2147483648);
            if ($newCapacity < $minSize) {
                $newCapacity = $minSize;
            }
            $self->{objectArray} = $self->{arrayUtil}->copyOf($self->{objectArray}, $newCapacity);
        }
}


sub trimToSize {
    my ($self) = @_;
        my $oldCapacity = scalar(@{$self->{objectArray}});
        if ($self->{currentIndex} < $oldCapacity) {
            $self->{objectArray} = $self->{arrayUtil}->copyOf($self->{objectArray}, $self->{currentIndex});
        }
}


sub indexOf {
    my ($self, $anyType) = @_;
        if (!defined($anyType)) {
            for (my $i = 0; $i < $self->{currentIndex}; $i++) {
                if (!defined($self->{objectArray}->[$i])) {
                    return $i;
                }
            }
        } else {
            for (my $i = 0; $i < $self->{currentIndex}; $i++) {
                if (java::lang::Object::jequals($anyType, $self->{objectArray}->[$i])) {
                    return $i;
                }
            }
        }
        return -1;
}


sub lastIndexOf {
    my ($self, $anyType) = @_;
        if (!defined($anyType)) {
            for (my $i = (((($self->{currentIndex} - 1) & 4294967295) ^ 2147483648) - 2147483648); $i >= 0; $i--) {
                if (!defined($self->{objectArray}->[$i])) {
                    return $i;
                }
            }
        } else {
            for (my $i = (((($self->{currentIndex} - 1) & 4294967295) ^ 2147483648) - 2147483648); $i >= 0; $i--) {
                if (java::lang::Object::jequals($anyType, $self->{objectArray}->[$i])) {
                    return $i;
                }
            }
        }
        return -1;
}


sub get {
    my ($self, $index) = @_;
        if ($index >= $self->{currentIndex}) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{INDEX_LABEL});
            $stringBuffer->appendint($index);
            $stringBuffer->append($org::allbinary::util::BasicArrayList::SIZE);
            $stringBuffer->appendint($self->{currentIndex});
            die java::lang::Throwable::jnew('java::lang::IndexOutOfBoundsException', java::lang::Object::jstring($stringBuffer));
        }
        return $self->{objectArray}->[$index];
}


sub set {
    my ($self, $index, $element) = @_;
        if ($index >= $self->{currentIndex}) {
            my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonLabels'} // java::lang::Object::jload('org::allbinary::string::CommonLabels'))->getInstance()->{INDEX_LABEL});
            $stringBuffer->appendint($index);
            $stringBuffer->append($org::allbinary::util::BasicArrayList::SIZE);
            $stringBuffer->appendint($self->{currentIndex});
            die java::lang::Throwable::jnew('java::lang::IndexOutOfBoundsException', java::lang::Object::jstring($stringBuffer));
        }
        my $oldValue = $self->{objectArray}->[$index];
        $self->{objectArray}->[$index] = $element;
        return $oldValue;
}


sub clear {
    my ($self) = @_;
        for (my $i = 0; $i < $self->{currentIndex}; $i++) {
            $self->{objectArray}->[$i] = undef;
        }
        $self->{currentIndex} = 0;
}


sub size {
    my ($self) = @_;
        return $self->{currentIndex};
}


sub isEmpty {
    my ($self) = @_;
        return $self->{currentIndex} == 0;
}


sub contains {
    my ($self, $anyType) = @_;
        return $self->indexOf($anyType) >= 0;
}


sub toArray {
    my ($self) = @_;
        return $self->{arrayUtil}->copyOf($self->{objectArray}, $self->{currentIndex});
}


sub toArrayType {
    my ($self, $objectArray) = @_;
        if (scalar(@{$objectArray}) < $self->{currentIndex}) {
            return $self->{arrayUtil}->copyOfType($self->{objectArray}, $self->{currentIndex}, ref($objectArray));
        }
        java::lang::System::arraycopy($self->{objectArray}, 0, $objectArray, 0, $self->{currentIndex});
        if (scalar(@{$objectArray}) > $self->{currentIndex}) {
            $objectArray->[$self->{currentIndex}] = undef;
        }
        return $objectArray;
}


sub clone {
    my ($self) = @_;
        my $size = $self->size();
        my $list = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new($size);
        my $anyType = undef;
        for (my $index = 0; $index < $size; $index++) {
            $anyType = $self->{objectArray}->[$index];
            $list->add($anyType);
        }
        return $list;
}


sub toString {
    my ($self) = @_;
        my $COMMA_SEP = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COMMA_SEP};
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        for (my $index = 0; $index < $self->{currentIndex}; $index++) {
            $stringBuffer->append(java::lang::Object::jstring($self->{objectArray}->[$index]));
            $stringBuffer->append($COMMA_SEP);
        }
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
# use jsinterop::annotations::JsType ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::string::CommonLabels ();
# lazy: use org::allbinary::string::CommonSeps ();
# use jsinterop::annotations::JsMethod ();
# use jsinterop::annotations::JsConstructor ();
# use jsinterop::annotations::JsProperty ();
# lazy: use org::allbinary::util::ArrayUtil ();
use java::lang::System ();
# lazy: use org::allbinary::util::BasicArrayListS ();

1;

