# Generated Code Do Not Modify

package org::allbinary::logic::string::StringMaker;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';


sub _init_fields {
    my ($self) = @_;
    $self->{charArray} = undef unless exists $self->{charArray};
    $self->{currentLength} = 0 unless exists $self->{currentLength};
}


sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
        $self->{charArray} = [("\0") x (20)];
    return $self;
}


sub append {
    my ($self, $string) = @_;
        my $stringLength = length($string);
        $self->ensureCapacity((((($self->{currentLength} + $stringLength) & 4294967295) ^ 2147483648) - 2147483648));
        @{$self->{charArray}}[$self->{currentLength} .. $self->{currentLength} + ($stringLength) - (0) - 1] = split(//, substr($string, 0, ($stringLength) - (0)));
        $self->{currentLength} = (((($self->{currentLength} + ($stringLength)) & 4294967295) ^ 2147483648) - 2147483648);
        return $self;
}


sub appendchar {
    my ($self, $c) = @_;
        $self->ensureCapacity((((($self->{currentLength} + 1) & 4294967295) ^ 2147483648) - 2147483648));
        $self->{charArray}->[($self->{currentLength}++ + 0 * ($self->{currentLength} > 2147483647 && ($self->{currentLength} = -2147483648)))] = $c;
        return $self;
}


sub appendCharArray {
    my ($self, $charArray, $start, $end) = @_;
        $self->ensureCapacity((((($self->{currentLength} + ($end - $start)) & 4294967295) ^ 2147483648) - 2147483648));
        for (my $index = $start; $index < $end; $index++) {
            $self->{charArray}->[($self->{currentLength}++ + 0 * ($self->{currentLength} > 2147483647 && ($self->{currentLength} = -2147483648)))] = $charArray->[$index];
        }
        return $self;
}


sub appendbyte {
    my ($self, $b) = @_;
        $self->append(("" . ($b)));
        return $self;
}


sub appendshort {
    my ($self, $b) = @_;
        $self->append(("" . ($b)));
        return $self;
}


sub appendint {
    my ($self, $i) = @_;
        $self->append(("" . ($i)));
        return $self;
}


sub appendlong {
    my ($self, $l) = @_;
        $self->append(("" . ($l)));
        return $self;
}


sub appendfloat {
    my ($self, $f) = @_;
        $self->append(("" . (java::lang::Object::jfloat_text($f))));
        return $self;
}


sub appendboolean {
    my ($self, $bool) = @_;
        if ($bool) {
            $self->ensureCapacity((((($self->{currentLength} + 4) & 4294967295) ^ 2147483648) - 2147483648));
            $self->{charArray}->[($self->{currentLength}++ + 0 * ($self->{currentLength} > 2147483647 && ($self->{currentLength} = -2147483648)))] = "t";
            $self->{charArray}->[($self->{currentLength}++ + 0 * ($self->{currentLength} > 2147483647 && ($self->{currentLength} = -2147483648)))] = "r";
            $self->{charArray}->[($self->{currentLength}++ + 0 * ($self->{currentLength} > 2147483647 && ($self->{currentLength} = -2147483648)))] = "u";
            $self->{charArray}->[($self->{currentLength}++ + 0 * ($self->{currentLength} > 2147483647 && ($self->{currentLength} = -2147483648)))] = "e";
        } else {
            $self->ensureCapacity((((($self->{currentLength} + 5) & 4294967295) ^ 2147483648) - 2147483648));
            $self->{charArray}->[($self->{currentLength}++ + 0 * ($self->{currentLength} > 2147483647 && ($self->{currentLength} = -2147483648)))] = "f";
            $self->{charArray}->[($self->{currentLength}++ + 0 * ($self->{currentLength} > 2147483647 && ($self->{currentLength} = -2147483648)))] = "a";
            $self->{charArray}->[($self->{currentLength}++ + 0 * ($self->{currentLength} > 2147483647 && ($self->{currentLength} = -2147483648)))] = "l";
            $self->{charArray}->[($self->{currentLength}++ + 0 * ($self->{currentLength} > 2147483647 && ($self->{currentLength} = -2147483648)))] = "s";
            $self->{charArray}->[($self->{currentLength}++ + 0 * ($self->{currentLength} > 2147483647 && ($self->{currentLength} = -2147483648)))] = "e";
        }
        return $self;
}


sub ensureCapacity {
    my ($self, $minSize) = @_;
        my $oldCapacity = scalar(@{$self->{charArray}});
        if ($minSize > $oldCapacity) {
            my $newCapacity = (((($oldCapacity * 3) & 4294967295) ^ 2147483648) - 2147483648);
            if ($newCapacity < $minSize) {
                $newCapacity = $minSize;
            }
            my $copy = [("\0") x ($newCapacity)];
            my $min = $self->min(scalar(@{$self->{charArray}}), $newCapacity);
            java::lang::System::arraycopy($self->{charArray}, 0, $copy, 0, $min);
            $self->{charArray} = $copy;
        }
}


sub min {
    my ($self, $value, $value2) = @_;
        return (($value <= $value2) ? $value : $value2);
}


sub delete {
    my ($self, $start, $end) = @_;
        $self->{currentLength} = (((($self->{currentLength} - (((((($end - $start) & 4294967295) ^ 2147483648) - 2147483648)))) & 4294967295) ^ 2147483648) - 2147483648);
        return $self;
}


sub length {
    my ($self) = @_;
        return $self->{currentLength};
}


sub toString {
    my ($self) = @_;
        return join("", @{$self->{charArray}}[0 .. 0 + ($self->{currentLength}) - 1]);
}

use java::lang::Object ();
# use jsinterop::annotations::JsType ();
# use jsinterop::annotations::JsMethod ();
# use jsinterop::annotations::JsConstructor ();
use java::lang::System ();

1;

