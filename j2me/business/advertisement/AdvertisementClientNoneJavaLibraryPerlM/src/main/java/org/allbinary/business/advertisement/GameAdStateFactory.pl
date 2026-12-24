# Generated Code Do Not Modify

package org::allbinary::business::advertisement::GameAdStateFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object','org::allbinary::business::advertisement::GameAdStateFactoryInterface';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::business::advertisement::GameAdStateFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{gameAdStateArray} = [($java::lang::Object::jloaded{'org::allbinary::game::GameAdState'} // java::lang::Object::jload('org::allbinary::game::GameAdState'))->new(($java::lang::Object::jloaded{'org::allbinary::business::advertisement::AppNameLicensingAdConfiguration'} // java::lang::Object::jload('org::allbinary::business::advertisement::AppNameLicensingAdConfiguration'))->new())];
    $self->{gameAdState} = $self->{gameAdStateArray}->[0];
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::business::advertisement::GameAdStateFactory::instance;
}


sub getCurrentInstance {
    my ($self) = @_;
        return $self->{gameAdState};
}


# throws Exception
sub getInstanceForApp {
    my ($self, $softwareInformation) = @_;
        $self->{gameAdState} = $self->{gameAdStateArray}->[0];
        return $self->{gameAdStateArray}->[0];
}


sub isEnabled {
    my ($self) = @_;
        return 0;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::game::GameAdState ();
# lazy: use org::allbinary::logic::system::SoftwareInformation ();
use org::allbinary::business::advertisement::GameAdStateFactoryInterface ();
# lazy: use org::allbinary::business::advertisement::AppNameLicensingAdConfiguration ();

1;

