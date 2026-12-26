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
# frozen_string_literal: false
# package org.allbinary.direction

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Direction

class DirectionUtil
    attr_accessor :directionArray, :directionArray2

    def jfields_org_allbinary_direction_DirectionUtil
        @directionArray = Array.new(10, nil)
        @directionArray2 = Array.new(10, nil)
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_direction_DirectionUtil_instance
    end
    

    def initialize()
        jfields_org_allbinary_direction_DirectionUtil
        angleFactory = ::Org::Allbinary::MathPackage::AngleFactory.getInstance()
        directionFactory = DirectionFactory.getInstance()
        @directionArray[directionFactory.LEFT.getValue()] = angleFactory.LEFT
        @directionArray[directionFactory.RIGHT.getValue()] = angleFactory.RIGHT
        @directionArray[directionFactory.UP.getValue()] = angleFactory.UP
        @directionArray[directionFactory.DOWN.getValue()] = angleFactory.DOWN
        @directionArray2[directionFactory.LEFT.getValue()] = angleFactory.LEFT
        @directionArray2[directionFactory.RIGHT.getValue()] = angleFactory.RIGHT
        @directionArray2[directionFactory.UP.getValue()] = angleFactory.UP
        @directionArray2[directionFactory.DOWN.getValue()] = angleFactory.DOWN
    end
    

    def getAngle(direction)
        return @directionArray2[direction.getValue()]
    end
    

    def getFrameAngle(direction)
        return @directionArray[direction.getValue()]
    end

    def self.instance()
        DirectionUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_direction_DirectionUtil_instance) ? @@jfields_org_allbinary_direction_DirectionUtil_instance : nil
    end

    def self.instance=(value)
        DirectionUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_direction_DirectionUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_direction_DirectionUtil_instance = DirectionUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            DirectionUtil.java_static_fields
            return DirectionUtil.const_get(name, false) if DirectionUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module MathPackage; autoload :Angle, "org/allbinary/math/Angle" unless const_defined?(:Angle, false); end; end; end
module ::Org; module Allbinary; module MathPackage; autoload :AngleFactory, "org/allbinary/math/AngleFactory" unless const_defined?(:AngleFactory, false); end; end; end
autoload :Direction, "org/allbinary/direction/Direction" unless const_defined?(:Direction, false)
autoload :DirectionFactory, "org/allbinary/direction/DirectionFactory" unless const_defined?(:DirectionFactory, false)

begin
    DirectionUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

