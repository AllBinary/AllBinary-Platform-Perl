# Generated Code Do Not Modify

package org::allbinary::util::ArrayUtil;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::util::ArrayUtil'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{mathUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::MathUtil'} // java::lang::Object::jload('org::allbinary::logic::math::MathUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::util::ArrayUtil::instance;
}


sub copyOf {
    my ($self, $original, $newLength) = @_;
        return $self->copyOfType($original, $newLength, ref($original));
}


sub copyOfType {
    my ($self, $original, $newLength, $newType) = @_;
        my $copy = [(undef) x ($newLength)];
        java::lang::System::arraycopy($original, 0, $copy, 0, $self->{mathUtil}->min(scalar(@{$original}), $newLength));
        return $copy;
}


sub copyOfbyte {
    my ($self, $original, $newLength) = @_;
        my $copy = [(0) x ($newLength)];
        java::lang::System::arraycopy($original, 0, $copy, 0, $self->{mathUtil}->min(scalar(@{$original}), $newLength));
        return $copy;
}


sub copyOfshort {
    my ($self, $original, $newLength) = @_;
        my $copy = [(0) x ($newLength)];
        java::lang::System::arraycopy($original, 0, $copy, 0, $self->{mathUtil}->min(scalar(@{$original}), $newLength));
        return $copy;
}


sub copyOfint {
    my ($self, $original, $newLength) = @_;
        my $copy = [(0) x ($newLength)];
        java::lang::System::arraycopy($original, 0, $copy, 0, $self->{mathUtil}->min(scalar(@{$original}), $newLength));
        return $copy;
}


sub copyOflong {
    my ($self, $original, $newLength) = @_;
        my $copy = [(0) x ($newLength)];
        java::lang::System::arraycopy($original, 0, $copy, 0, $self->{mathUtil}->min(scalar(@{$original}), $newLength));
        return $copy;
}


sub copyOfchar {
    my ($self, $original, $newLength) = @_;
        my $copy = [("\0") x ($newLength)];
        java::lang::System::arraycopy($original, 0, $copy, 0, $self->{mathUtil}->min(scalar(@{$original}), $newLength));
        return $copy;
}


sub copyOffloat {
    my ($self, $original, $newLength) = @_;
        my $copy = [(0.0) x ($newLength)];
        java::lang::System::arraycopy($original, 0, $copy, 0, $self->{mathUtil}->min(scalar(@{$original}), $newLength));
        return $copy;
}


sub copyOfdouble {
    my ($self, $original, $newLength) = @_;
        my $copy = [(0.0) x ($newLength)];
        java::lang::System::arraycopy($original, 0, $copy, 0, $self->{mathUtil}->min(scalar(@{$original}), $newLength));
        return $copy;
}


sub copyOfboolean {
    my ($self, $original, $newLength) = @_;
        my $copy = [(0) x ($newLength)];
        java::lang::System::arraycopy($original, 0, $copy, 0, $self->{mathUtil}->min(scalar(@{$original}), $newLength));
        return $copy;
}


sub reverse {
    my ($self, $intArray) = @_;
        my $length = ((((scalar(@{$intArray}) - 1) & 4294967295) ^ 2147483648) - 2147483648);
        my $temp = 0;
        my $size = int($length / 2);
        for (my $index = 0; $index <= $size; $index++) {
            $temp = $intArray->[$index];
            $intArray->[$index] = $intArray->[$length - $index];
            $intArray->[$length - $index] = $temp;
        }
}


sub flip {
    my ($self, $intArray, $width, $height) = @_;
        my $length = (((($height - 1) & 4294967295) ^ 2147483648) - 2147483648);
        my $temp = 0;
        my $index = 0;
        my $rowIndex = 0;
        for (my $y = 0; $y <= int($length / 2); $y++) {
            for (my $x = 0; $x < $width; $x++) {
                $rowIndex = (((((((((($length - $y) & 4294967295) ^ 2147483648) - 2147483648)) * $width) & 4294967295) ^ 2147483648) - 2147483648));
                $index = (((($x + ((((($y * $width) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
                $temp = $intArray->[$index];
                $intArray->[$index] = $intArray->[$rowIndex + $x];
                $intArray->[$rowIndex + $x] = $temp;
            }
        }
}


sub toStringFromTwoDimensionaArray {
    my ($self, $twoDimensionalIntArray) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        my $endIndex = scalar(@{$twoDimensionalIntArray});
        my $endIndex2 = scalar(@{$twoDimensionalIntArray->[0]});
        for (my $index = 0; $index < $endIndex; $index++) {
            $stringBuffer->append($commonSeps->{BRACE_OPEN});
            for (my $index2 = 0; $index2 < $endIndex2; $index2++) {
                $stringBuffer->appendint($twoDimensionalIntArray->[$index]->[$index2]);
                $stringBuffer->append($commonSeps->{COMMA_SEP});
            }
            $stringBuffer->append($commonSeps->{BRACE_CLOSE});
            $stringBuffer->append($commonSeps->{NEW_LINE});
        }
        return java::lang::Object::jstring($stringBuffer);
}


sub toStringFromObjectArray {
    my ($self, $objectArray) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        for (my $index = 0; $index < scalar(@{$objectArray}); $index++) {
            $stringBuffer->append(($java::lang::Object::jloaded{'org::allbinary::logic::string::StringUtil'} // java::lang::Object::jload('org::allbinary::logic::string::StringUtil'))->getInstance()->toString($objectArray->[$index]));
            $stringBuffer->append($commonSeps->{COMMA_SEP});
        }
        return java::lang::Object::jstring($stringBuffer);
}


sub toStringFromByteArray {
    my ($self, $byteArray) = @_;
        my $stringBuffer = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $commonSeps = ($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance();
        for (my $index = 0; $index < scalar(@{$byteArray}); $index++) {
            $stringBuffer->appendbyte($byteArray->[$index]);
            $stringBuffer->append($commonSeps->{COMMA_SEP});
        }
        return java::lang::Object::jstring($stringBuffer);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use jsinterop::annotations::JsType ();
# lazy: use org::allbinary::logic::math::MathUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::logic::string::StringUtil ();
# lazy: use org::allbinary::string::CommonSeps ();
# use jsinterop::annotations::JsMethod ();
use java::lang::System ();

1;

