# Generated Code Do Not Modify

# Sample only consecutive frames from the same driving scene. Times are monotonic milliseconds. 
package org::allbinary::graphics::opengles::FrameQuality;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use parent -norequire,'java::lang::Object';

our $LEGACY = 0;
our $LOW = 1;
our $MEDIUM = 2;
our $HIGH = 3;
our $ULTRA = 4;
our $NONE = 0;
our $DEMO = 1;
our $GAME_START = 2;
our $NAMES = ["Legacy", "Low", "Medium", "High", "Ultra"];
our $WINDOW_MS = 3000;
our $CLOCK_TOLERANCE_MS = 1;
our $LATE_LIMIT_PERCENT = 20;

sub _init_fields {
    my ($self) = @_;
    $self->{scene} = 0 unless exists $self->{scene};
    $self->{previous} = 0 unless exists $self->{previous};
    $self->{readyAt} = 0 unless exists $self->{readyAt};
    $self->{elapsed} = 0 unless exists $self->{elapsed};
    $self->{count} = 0 unless exists $self->{count};
    $self->{late} = 0 unless exists $self->{late};
    $self->{slowWindows} = 0 unless exists $self->{slowWindows};
    $self->{averageMs} = 0 unless exists $self->{averageMs};
    $self->{latePercent} = 0 unless exists $self->{latePercent};
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub averageMs {
    my ($self) = @_;
        return $self->{averageMs};
}


sub latePercent {
    my ($self) = @_;
        return $self->{latePercent};
}


sub name {
    my ($class, $level) = @_;
        return $org::allbinary::graphics::opengles::FrameQuality::NAMES->[$level];
}


sub reset {
    my ($self) = @_;
        $self->{scene} = $org::allbinary::graphics::opengles::FrameQuality::NONE;
        $self->{slowWindows} = 0;
}


sub sample {
    my ($self, $now, $currentScene, $targetMs, $level) = @_;
        my $delta = do { use integer; $now - $self->{previous} };
        $self->{previous} = $now;
        if ($currentScene != $org::allbinary::graphics::opengles::FrameQuality::DEMO || $currentScene != $self->{scene} || $delta <= 0 || $delta > 500) {
            $self->{scene} = $currentScene;
            $self->{readyAt} = $now + $org::allbinary::graphics::opengles::FrameQuality::WINDOW_MS;
            $self->{elapsed} = 0;
            $self->{count} = 0;
            $self->{late} = 0;
            $self->{slowWindows} = 0;
            return -1;
        }
        if ($now < $self->{readyAt}) {
            return -1;
        }
        $self->{elapsed} = do { use integer; $self->{elapsed} + ($delta) };
        (++$self->{count} > 2147483647 && ($self->{count} = -2147483648));
        if ($delta > $targetMs + $org::allbinary::graphics::opengles::FrameQuality::CLOCK_TOLERANCE_MS) {
            (++$self->{late} > 2147483647 && ($self->{late} = -2147483648));
        }
        if ($self->{elapsed} < $org::allbinary::graphics::opengles::FrameQuality::WINDOW_MS) {
            return -1;
        }
        $self->{averageMs} = (((((do { use integer; (do { use integer; $self->{elapsed} + int($self->{count} / 2) }) / $self->{count} })) & 4294967295) ^ 2147483648) - 2147483648);
        $self->{latePercent} = ((((int((((($self->{late} * 100) & 4294967295) ^ 2147483648) - 2147483648) / $self->{count})) & 4294967295) ^ 2147483648) - 2147483648);
        my $slow = $self->{latePercent} >= $org::allbinary::graphics::opengles::FrameQuality::LATE_LIMIT_PERCENT || ($self->{latePercent} >= 10 && $self->{averageMs} > $targetMs + $org::allbinary::graphics::opengles::FrameQuality::CLOCK_TOLERANCE_MS);
        $self->{elapsed} = 0;
        $self->{count} = 0;
        $self->{late} = 0;
        if (!($slow)) {
            $self->{slowWindows} = 0;
            return $level;
        }
        (++$self->{slowWindows} > 2147483647 && ($self->{slowWindows} = -2147483648));
        if ($self->{slowWindows} < 2 && $self->{averageMs} < int((((($targetMs * 3) & 4294967295) ^ 2147483648) - 2147483648) / 2)) {
            return -1;
        }
        $self->{slowWindows} = 0;
        $self->{readyAt} = do { use integer; $now + 750 };
        return ((((List::Util::max($org::allbinary::graphics::opengles::FrameQuality::LEGACY, (((($level - 1) & 4294967295) ^ 2147483648) - 2147483648))) & 4294967295) ^ 2147483648) - 2147483648);
}

use java::lang::Object ();

1;

