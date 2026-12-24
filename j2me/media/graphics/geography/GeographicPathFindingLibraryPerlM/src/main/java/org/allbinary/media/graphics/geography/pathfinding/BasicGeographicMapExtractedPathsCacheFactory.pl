# Generated Code Do Not Modify

package org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathsCacheFactory;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'org::allbinary::logic::util::cache::BaseBasicArrayListCache';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathsCacheFactory'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{maxConcurrentPaths} = 0 unless exists $self->{maxConcurrentPaths};
    $self->{maxPaths} = 0 unless exists $self->{maxPaths};
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathsCacheFactory::instance;
}


sub new {
    my ($class) = @_;
    @{$java::lang::Object::jpre{$class}}{'maxConcurrentPaths', 'maxPaths'} = (0, 0); my $self = $class->SUPER::new();
    _init_fields($self);
    return $self;
}


sub init {
    my ($self, $maxConcurrentPaths, $maxPaths) = @_;
    return $self->SUPER::init(@_[1..$#_]) if (@_ != 3) && __PACKAGE__->can('SUPER::init');
        if ($maxConcurrentPaths != $self->{maxConcurrentPaths}) {
            for (my $index = $maxConcurrentPaths; $index >= $self->{maxConcurrentPaths}; $index--) {
                $self->{list}->add(($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new($maxPaths));
            }
            $self->{maxConcurrentPaths} = $maxConcurrentPaths;
        }
        $self->{maxPaths} = $maxPaths;
}


sub getPaths {
    my ($self) = @_;
    return $self->SUPER::getPaths(@_[1..$#_]) if (@_ != 1) && __PACKAGE__->can('SUPER::getPaths');
        if ($self->{list}->size() > 0) {
            return $self->{list}->removeAt(0);
        } else {
            return ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListS'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListS'))->new($self->{maxPaths});
        }
}


sub release {
    my ($self, $list) = @_;
    return $self->SUPER::release(@_[1..$#_]) if (@_ != 2 || (defined($_[1]) && !UNIVERSAL::isa($_[1], 'org::allbinary::util::BasicArrayList'))) && __PACKAGE__->can('SUPER::release');
        for (my $index = (((($list->size() - 1) & 4294967295) ^ 2147483648) - 2147483648); $index >= 0; $index--) {
            ($java::lang::Object::jloaded{'org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathCacheFactory'} // java::lang::Object::jload('org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathCacheFactory'))->getInstance()->release($list->get($index));
        }
        $list->clear();
        $self->{list}->add($list);
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::util::BasicArrayList ();
use org::allbinary::logic::util::cache::BaseBasicArrayListCache ();
# lazy: use org::allbinary::util::BasicArrayListS ();
# lazy: use org::allbinary::media::graphics::geography::pathfinding::BasicGeographicMapExtractedPathCacheFactory ();

1;

