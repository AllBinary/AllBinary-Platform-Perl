# Generated Code Do Not Modify

package org::allbinary::media::image::BufferedImageUtil2;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::media::image::BufferedImageUtil2'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{imageUtil} = ($java::lang::Object::jloaded{'org::allbinary::media::image::ImageUtil'} // java::lang::Object::jload('org::allbinary::media::image::ImageUtil'))->getInstance();
}

sub new {
    my ($class) = @_;
    my $self = bless(delete($java::lang::Object::jpre{$class}) // {}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::media::image::BufferedImageUtil2::instance;
}


sub createSpriteImage {
    my ($self, $bufferedImageArray) = @_;
        my $columns = scalar(@{$bufferedImageArray});
        my $max = $columns;
        my $rows = 0;
        if (scalar(@{$bufferedImageArray}) < $columns) {
            $columns = scalar(@{$bufferedImageArray});
        }
        $rows = (((((int(scalar(@{$bufferedImageArray}) / $columns)) & 4294967295) ^ 2147483648) - 2147483648));
        if (do { use integer; scalar(@{$bufferedImageArray}) % $columns } != 0) {
            (++$rows > 2147483647 && ($rows = -2147483648));
        }
        my $bufferedImage = $self->{imageUtil}->create($bufferedImageArray->[0]->getWidth(undef) * $columns, $bufferedImageArray->[0]->getHeight(undef) * $rows);
        my $g = $bufferedImage->createGraphics();
        my $columnIndex = 0;
        my $rowIndex = 0;
        for (my $index = 0; $index < scalar(@{$bufferedImageArray}); $index++) {
            if (((((int($index / $max)) & 4294967295) ^ 2147483648) - 2147483648) != 0 && do { use integer; $index % $max } == 0) {
                (++$rowIndex > 2147483647 && ($rowIndex = -2147483648));
                $columnIndex = 0;
            }
            $g->drawImage(do { my $jc = $bufferedImageArray->[$index]; $jc }, $bufferedImageArray->[$index]->getWidth(undef) * $columnIndex, $bufferedImageArray->[$index]->getHeight(undef) * $rowIndex, $bufferedImageArray->[$index]->getWidth(undef), $bufferedImageArray->[$index]->getHeight(undef), undef);
            (++$columnIndex > 2147483647 && ($columnIndex = -2147483648));
        }
        $g->dispose();
        return $bufferedImage;
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# use java::awt::Graphics2D ();
# use java::awt::image::BufferedImage ();
# lazy: use org::allbinary::media::image::ImageUtil ();

1;

