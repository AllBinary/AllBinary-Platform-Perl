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

package org::allbinary::logic::communication::smtp::queue::BasicEmailQueue;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::queue::BasicQueue','org::allbinary::logic::communication::smtp::queue::EmailQueueInterface';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::logic::communication::smtp::queue::BasicEmailQueue'->new() };
our $basicEmailQueue = undef;

sub _init_fields {
    my ($self) = @_;
    $self->{logUtil} = ($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::LogUtil'} // java::lang::Object::jload('org::allbinary::logic::communication::log::LogUtil'))->getInstance();
}


sub new {
    my ($class) = @_;
    my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        if (!defined($org::allbinary::logic::communication::smtp::queue::BasicEmailQueue::basicEmailQueue)) {
            $org::allbinary::logic::communication::smtp::queue::BasicEmailQueue::basicEmailQueue = 'org::allbinary::logic::communication::smtp::queue::BasicEmailQueue'->new();
        }
        return $org::allbinary::logic::communication::smtp::queue::BasicEmailQueue::basicEmailQueue;
}


# throws Exception
sub offer_jsig_EmailInterface {
    my ($self, $emailInterface) = @_;
    return $self->SUPER::offer(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::communication::smtp::EmailInterface'))) && __PACKAGE__->can('SUPER::offer');
        $self->offer($emailInterface);
        $self->post($emailInterface);
        return 1;
}

sub offer {
return $_[0]->offer_jsig_EmailInterface(@_[1..$#_]) if @_ == 2 && (!defined($_[1]) || UNIVERSAL::isa($_[1], 'org::allbinary::logic::communication::smtp::EmailInterface'));
return $_[0]->SUPER::offer(@_[1..$#_]) if @_ == 2;
    return $_[0]->SUPER::offer(@_[1..$#_]) if @_ != 2 && __PACKAGE__->can('SUPER::offer');
    return $_[0]->offer_jsig_EmailInterface(@_[1..$#_]);
}


sub remove_j1 {
    my ($self, $emailInterface) = @_;
        $self->remove($emailInterface);
}


sub remove_j0 {
    my ($self) = @_;
        return undef;
}

sub remove {
    my ($invocant, @arguments) = @_;
    return remove_j1($invocant, @arguments) if scalar(@arguments) == 1;
    return remove_j0($invocant, @arguments) if scalar(@arguments) == 0;
    return $invocant->SUPER::remove(@arguments) if __PACKAGE__->can('SUPER::remove');
    die "No method remove takes " . scalar(@arguments) . " arguments";
}


# throws Exception
sub post {
    my ($self, $emailInterface) = @_;
    return $self->SUPER::post(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::communication::smtp::EmailInterface'))) && __PACKAGE__->can('SUPER::post');
        if ($self->send($emailInterface)) {
            $self->remove($emailInterface);
            $self->processAllUnsent();
        }
}


# throws Exception
sub processAllUnsent {
    my ($self) = @_;
    return $self->SUPER::processAllUnsent(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::processAllUnsent');
        my $size = $self->{queueVector}->size();
        for (my $index = 0; $index < $size; $index++) {
            my $emailInterface = $self->{queueVector}->get($index);
            if ($self->send($emailInterface)) {
                $self->remove($emailInterface);
                $self->processAllUnsent();
            }
        }
}


sub send {
    my ($self, $emailInterface) = @_;
    return $self->SUPER::send(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::logic::communication::smtp::EmailInterface'))) && __PACKAGE__->can('SUPER::send');
        try {
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{EMAILLOGGING})) {
                $self->{logUtil}->putF("Sending: " . ($emailInterface->log() // 'null'), $self, "send");
            }
            'javax::mail::Transport'->send($emailInterface->getMimeMessage());
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{EMAILLOGGING})) {
                $self->{logUtil}->putF("Email Send Debug: " . ($emailInterface->getDebugInfo() // 'null'), $self, "send");
            }
            return 1;
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            if (($org::allbinary::logic::communication::log::config::type::LogConfigTypes::LOGGING // java::lang::Object::jstatic('org::allbinary::logic::communication::log::config::type::LogConfigTypes', 'LOGGING'))->contains(($java::lang::Object::jloaded{'org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'} // java::lang::Object::jload('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory'))->getInstance()->{EMAILLOGGING})) {
                $self->{logUtil}->put("Failed Email Send Debug: " . ($emailInterface->getDebugInfo() // 'null'), $self, "send", $e);
            }
            return 0;
            } else { die $jexception; }}
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use javax::mail::Transport ();
# lazy: use org::allbinary::logic::communication::log::LogUtil ();
# lazy: use org::allbinary::logic::communication::smtp::EmailInterface ();
use org::allbinary::logic::util::queue::BasicQueue ();
# lazy: use org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory ();
use org::allbinary::logic::communication::log::config::type::LogConfigTypes ();
use org::allbinary::logic::communication::smtp::queue::EmailQueueInterface ();

1;

