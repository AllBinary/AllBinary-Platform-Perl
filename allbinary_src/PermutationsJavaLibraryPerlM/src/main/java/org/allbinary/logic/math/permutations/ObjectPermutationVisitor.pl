# Generated Code Do Not Modify

package org::allbinary::logic::math::permutations::ObjectPermutationVisitor;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::visitor::Visitor';


sub _init_fields {
    my ($self) = @_;
    $self->{data} = undef unless exists $self->{data};
    $self->{stringBuilder} = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
}


sub new {
    my ($class, $data) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
        $self->{data} = $data;
    return $self;
}


sub visit {
    my ($self, $anyType) = @_;
    return $self->SUPER::visit(@_[1..$#_]) if (@_ != 2) && __PACKAGE__->can('SUPER::visit');
        $self->{stringBuilder}->delete(0, java::lang::Object::jstring_call($self->{stringBuilder}, 'length'));
        $self->print($self->{data}, $self->{stringBuilder});
        return ($java::lang::Object::jloaded{'org::allbinary::logic::NullUtil'} // java::lang::Object::jload('org::allbinary::logic::NullUtil'))->getInstance()->{NULL_OBJECT};
}


sub print_j1 {
    my ($self, $data) = @_;
        my $stringBuilder = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        $self->print($data, $stringBuilder);
}


sub print_j2 {
    my ($self, $data, $stringBuilder) = @_;
        my $tsUtil = ($java::lang::Object::jloaded{'org::allbinary::TsUtil'} // java::lang::Object::jload('org::allbinary::TsUtil'))->getInstance();
        my $size = scalar(@{$data});
        for (my $i = 0; $i < $size; $i++) {
            $stringBuilder->appendint(int($tsUtil->hashCode($data->[$i])));
            $stringBuilder->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{SPACE});
        }
        print(java::lang::Object::jstring($stringBuilder), "\n");
}

sub print {
    my ($invocant, @arguments) = @_;
    return print_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return print_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return $invocant->SUPER::print(@arguments) if __PACKAGE__->can('SUPER::print');
    die "No method print takes " . scalar(@arguments) . " arguments";
}

use java::lang::Object ();
# lazy: use org::allbinary::TsUtil ();
# lazy: use org::allbinary::logic::NullUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
use org::allbinary::logic::util::visitor::Visitor ();
# lazy: use org::allbinary::string::CommonSeps ();
use java::lang::System ();

1;

