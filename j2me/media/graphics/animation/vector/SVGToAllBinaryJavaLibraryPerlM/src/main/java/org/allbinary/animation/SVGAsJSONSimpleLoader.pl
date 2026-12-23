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

package org::allbinary::animation::SVGAsJSONSimpleLoader;
use strict;
use warnings;
use feature 'try';
no warnings 'experimental::try';
use POSIX ();
use List::Util ();
use Scalar::Util ();
use parent -norequire,'java::lang::Object';

tie our $instance, 'java::lang::LazyStatic', sub { 'org::allbinary::animation::SVGAsJSONSimpleLoader'->new() };

sub _init_fields {
    my ($self) = @_;
    $self->{graphicsStrings} = ($java::lang::Object::jloaded{'org::allbinary::graphics::GraphicsStrings'} // java::lang::Object::jload('org::allbinary::graphics::GraphicsStrings'))->getInstance();
    $self->{shapeTypeFactory} = ($java::lang::Object::jloaded{'org::allbinary::animation::ShapeTypeFactory'} // java::lang::Object::jload('org::allbinary::animation::ShapeTypeFactory'))->getInstance();
    $self->{KEY_SVG} = "svg";
    $self->{KEY_X1} = "x1";
    $self->{KEY_Y1} = "y1";
    $self->{KEY_X2} = "x2";
    $self->{KEY_Y2} = "y2";
    $self->{KEY_CX} = "cx";
    $self->{KEY_CY} = "cy";
    $self->{KEY_R} = "r";
    $self->{KEY_X} = ($java::lang::Object::jloaded{'org::allbinary::math::PositionStrings'} // java::lang::Object::jload('org::allbinary::math::PositionStrings'))->getInstance()->{X};
    $self->{KEY_Y} = ($java::lang::Object::jloaded{'org::allbinary::math::PositionStrings'} // java::lang::Object::jload('org::allbinary::math::PositionStrings'))->getInstance()->{Y};
    $self->{ERROR_PARSE_SVG_JSON} = "Unable to parse SVG JSON";
    $self->{ERROR_MISSING_KEY_PREFIX} = "Missing key: ";
    $self->{ERROR_INVALID_NUMBER_PREFIX} = "Invalid number for key: ";
    $self->{ERROR_EXPECTED_OBJECT_PREFIX} = "Expected object for: ";
    $self->{EMPTY_POINTS} = ($java::lang::Object::jloaded{'org::allbinary::logic::math::PrimitiveIntUtil'} // java::lang::Object::jload('org::allbinary::logic::math::PrimitiveIntUtil'))->getTwoDimensionalArrayInstance();
    $self->{SHAPE_SEPARATOR} = [1000, 1000];
    $self->{CIRCLE_SEGMENTS} = 16;
}

sub new {
    my ($class) = @_;
    my $self = bless({}, $class);
    _init_fields($self);
    return $self;
}


sub getInstance {
    my ($class) = @_;
        return $org::allbinary::animation::SVGAsJSONSimpleLoader::instance;
}


# throws Exception
sub load {
    my ($self, $svgAsJson) = @_;
        if (!defined($svgAsJson)) {
            return $self->{EMPTY_POINTS};
        }
        try {
            my $root = ($java::lang::Object::jloaded{'org::json::me::JSONObject'} // java::lang::Object::jload('org::json::me::JSONObject'))->new($svgAsJson);
            my $svgValue = $root->opt($self->{KEY_SVG});
            my $svg = (!defined($svgValue) ? $root : $self->asObject($svgValue, $self->{KEY_SVG}));
            my $pointVector = ($java::lang::Object::jloaded{'org::allbinary::util::BasicArrayListD'} // java::lang::Object::jload('org::allbinary::util::BasicArrayListD'))->new();
            my $objectArray = $svg->keysAsArray();
            my $size = scalar(@{$objectArray});
            for (my $index = 0; $index < $size; $index++) {
                my $key = $objectArray->[$index];
                my $value = $svg->opt($key);
                if (java::lang::Object::jequals($self->{shapeTypeFactory}->{KEY_LINE}, $key)) {
                    $self->addShapes($pointVector, $value, $self->{shapeTypeFactory}->{LINE});
                } elsif (java::lang::Object::jequals($self->{shapeTypeFactory}, $key)) {
                    $self->addShapes($pointVector, $value, $self->{shapeTypeFactory}->{CIRCLE});
                } elsif (java::lang::Object::jequals($self->{shapeTypeFactory}->{KEY_RECT}, $key) || java::lang::Object::jequals($self->{shapeTypeFactory}->{KEY_RECTANGLE}, $key)) {
                    $self->addShapes($pointVector, $value, $self->{shapeTypeFactory}->{RECTANGLE});
                }
            }
            return $self->toPoints($pointVector);
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('org::json::me::JSONException')) { my $e = $jexception;
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', $self->{ERROR_PARSE_SVG_JSON}, $e);
            } else { die $jexception; }}
}


# throws Exception
sub addShapes {
    my ($self, $pointVector, $value, $shapeType) = @_;
        if ((Scalar::Util::blessed($value) && $value->isa('org::json::me::JSONArray'))) {
            my $array = $value;
            my $size = java::lang::Object::jstring_call($array, 'length');
            for (my $index = 0; $index < $size; $index++) {
                $self->addShape($pointVector, $array->opt($index), $shapeType);
            }
        } else {
            $self->addShape($pointVector, $value, $shapeType);
        }
}


# throws Exception
sub addShape {
    my ($self, $pointVector, $value, $shapeType) = @_;
        my $shape = $self->asObject($value, $shapeType->getName());
        if (java::lang::Object::jsame($shapeType, $self->{shapeTypeFactory}->{LINE})
            ) {
            $self->addLine($pointVector, $shape);
        } elsif (java::lang::Object::jsame($shapeType, $self->{shapeTypeFactory}->{CIRCLE})
            ) {
            $self->addCircle($pointVector, $shape);
        } else {
            $self->addRectangle($pointVector, $shape);
        }
}


# throws Exception
sub addLine {
    my ($self, $pointVector, $line) = @_;
        $self->addPoint($pointVector, $self->readInt($line, $self->{KEY_X1}), $self->readInt($line, $self->{KEY_Y1}));
        $self->addPoint($pointVector, $self->readInt($line, $self->{KEY_X2}), $self->readInt($line, $self->{KEY_Y2}));
        $self->addSeparator($pointVector);
}


# throws Exception
sub addCircle {
    my ($self, $pointVector, $circle) = @_;
        my $cx = $self->readInt($circle, $self->{KEY_CX});
        my $cy = $self->readInt($circle, $self->{KEY_CY});
        my $radius = $self->readInt($circle, $self->{KEY_R});
        for (my $index = 0; $index <= $self->{CIRCLE_SEGMENTS}; $index++) {
            my $angle = (3.141592653589793 * 2.0 * $index) / $self->{CIRCLE_SEGMENTS};
            my $x = int(java::lang::Object::jround_long($cx + (cos($angle) * $radius)));
            my $y = int(java::lang::Object::jround_long($cy + (sin($angle) * $radius)));
            $self->addPoint($pointVector, $x, $y);
        }
        $self->addSeparator($pointVector);
}


# throws Exception
sub addRectangle {
    my ($self, $pointVector, $rectangle) = @_;
        my $x = $self->readInt($rectangle, $self->{KEY_X}, 0);
        my $y = $self->readInt($rectangle, $self->{KEY_Y}, 0);
        my $width = $self->readInt($rectangle, $self->{graphicsStrings}->{WIDTH});
        my $height = $self->readInt($rectangle, $self->{graphicsStrings}->{HEIGHT});
        $self->addPoint($pointVector, $x, $y);
        $self->addPoint($pointVector, (((($x + $width) & 4294967295) ^ 2147483648) - 2147483648), $y);
        $self->addPoint($pointVector, (((($x + $width) & 4294967295) ^ 2147483648) - 2147483648), (((($y + $height) & 4294967295) ^ 2147483648) - 2147483648));
        $self->addPoint($pointVector, $x, (((($y + $height) & 4294967295) ^ 2147483648) - 2147483648));
        $self->addPoint($pointVector, $x, $y);
        $self->addSeparator($pointVector);
}


sub addPoint {
    my ($self, $pointVector, $x, $y) = @_;
        $pointVector->add([$x, $y]);
}


sub addSeparator {
    my ($self, $pointVector) = @_;
        $pointVector->add([$self->{SHAPE_SEPARATOR}->[0], $self->{SHAPE_SEPARATOR}->[1]]);
}


# throws Exception
sub readInt_j2 {
    my ($self, $anyType, $key) = @_;
        my $value = $anyType->get($key);
        if (!defined($value)) {
            die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', ($self->{ERROR_MISSING_KEY_PREFIX} // 'null') . ($key // 'null'));
        }
        return $self->toInt($value, $key);
}


sub readInt_j3 {
    my ($self, $anyType, $key, $defaultValue) = @_;
        try {
            if ($anyType->has($key)) {
                my $value = $anyType->get($key);
                return $self->toInt($value, $key);
            }
        } catch ($jexception) {
            $jexception = java::lang::Throwable::jwrap($jexception);
            if ($jexception->isa('java::lang::Exception')) { my $e = $jexception;
            java::lang::Throwable::jwrap($e)->printStackTrace();
            } else { die $jexception; }}
        return $defaultValue;
}

sub readInt {
    my ($invocant, @arguments) = @_;
    return readInt_j2($invocant, @arguments) if scalar(@arguments) == 2;
    return readInt_j3($invocant, @arguments) if scalar(@arguments) == 3;
    die "No method readInt takes " . scalar(@arguments) . " arguments";
}


sub toInt {
    my ($self, $value, $key) = @_;
        if ((Scalar::Util::blessed($value) && $value->isa('org::allbinary::animation::Number'))) {
            return int(java::lang::Object::jround_long((($value) // java::lang::Object::jnpe())));
        }
        if ((Scalar::Util::blessed($value) && $value->isa('String'))) {
            return int(java::lang::Object::jround_long(($value + 0)));
        }
        die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', ($self->{ERROR_INVALID_NUMBER_PREFIX} // 'null') . ($key // 'null'));
}


sub asObject {
    my ($self, $value, $name) = @_;
        if ((Scalar::Util::blessed($value) && $value->isa('org::json::me::JSONObject'))) {
            return $value;
        }
        die java::lang::Throwable::jnew('java::lang::IllegalArgumentException', ($self->{ERROR_EXPECTED_OBJECT_PREFIX} // 'null') . ($name // 'null'));
}


sub toPoints {
    my ($self, $pointVector) = @_;
        if ($pointVector->size() == 0) {
            return $self->{EMPTY_POINTS};
        }
        my $points = [map { [(0) x (2)] } 1 .. ($pointVector->size())];
        for (my $index = 0; $index < $pointVector->size(); $index++) {
            my $point = $pointVector->get($index);
            $points->[$index] = $point;
        }
        return $points;
}


# throws Exception
sub main {
    my ($class, $args) = @_;
        my $svgAsJson = "{\"svg\": {\n" . "    \"rect\": {\n" . "        \"width\": 20,\n" . "        \"fill\": \"#008c00\",\n" . "        \"height\": 20\n" . "    },\n" . "    \"xmlns\": \"http://www.w3.org/2000/svg\",\n" . "    \"width\": 20,\n" . "    \"height\": 20\n" . "}}\n";
        my $points = 'org::allbinary::animation::SVGAsJSONSimpleLoader'->getInstance()->load($svgAsJson);
        my $stringBuilder = ($java::lang::Object::jloaded{'org::allbinary::logic::string::StringMaker'} // java::lang::Object::jload('org::allbinary::logic::string::StringMaker'))->new();
        my $size = scalar(@{$points});
        for (my $index = 0; $index < $size; $index++) {
            my $size2 = scalar(@{$points->[$index]});
            for (my $index2 = 0; $index2 < $size2; $index2++) {
                $stringBuilder->appendint(int($points->[$index]->[$index2]));
                $stringBuilder->append(($java::lang::Object::jloaded{'org::allbinary::string::CommonSeps'} // java::lang::Object::jload('org::allbinary::string::CommonSeps'))->getInstance()->{COMMA});
            }
        }
        print(java::lang::Object::jstring($stringBuilder), "\n");
}

use java::lang::Object ();
use java::lang::LazyStatic ();
# lazy: use org::allbinary::graphics::GraphicsStrings ();
# lazy: use org::allbinary::logic::math::PrimitiveIntUtil ();
# lazy: use org::allbinary::logic::string::StringMaker ();
# lazy: use org::allbinary::math::PositionStrings ();
# lazy: use org::allbinary::string::CommonSeps ();
# lazy: use org::allbinary::util::BasicArrayList ();
# lazy: use org::allbinary::util::BasicArrayListD ();
# lazy: use org::json::me::JSONArray ();
# lazy: use org::json::me::JSONException ();
# lazy: use org::json::me::JSONObject ();
# lazy: use org::allbinary::animation::ShapeTypeFactory ();
use java::lang::System ();

1;

