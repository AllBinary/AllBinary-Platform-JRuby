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
# package org.allbinary.logic.math


module ::Org; module Allbinary; module Logic; module MathPackage

class SmallLongFactory
    attr_accessor :NEGATIVE_MAX, :POSITIVE_MAX, :INTEGER_ARRAY, :STRING_ARRAY, :MIN, :lastMin, :lastNegativeMin

    def jfields_org_allbinary_logic_math_SmallLongFactory
        @NEGATIVE_MAX = 500
        @POSITIVE_MAX = 0x2D1
        @INTEGER_ARRAY = Array.new(@NEGATIVE_MAX + @POSITIVE_MAX, nil)
        @STRING_ARRAY = Array.new(@NEGATIVE_MAX + @POSITIVE_MAX, nil)
        @MIN = 0
        @lastMin = 0
        @lastNegativeMin = 0
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_math_SmallLongFactory_instance
    end
    

    def initWithRange(value, negativeValue)
        (value - 1).step(@lastMin, -(1)) do |index|
            @INTEGER_ARRAY[index + @NEGATIVE_MAX] = index
        end
        (negativeValue - 1).step(@lastNegativeMin, -(1)) do |index|
            @INTEGER_ARRAY[index] = -index
        end
        if @lastMin < value
            @lastMin = value
            @MIN = value
        end
        if @lastNegativeMin < negativeValue
            @lastNegativeMin = negativeValue
        end
    end
    

    def init()
        if @INTEGER_ARRAY[0] == nil
            if @lastMin < @POSITIVE_MAX || @lastNegativeMin < @NEGATIVE_MAX
                (@POSITIVE_MAX - 1).step(@lastMin, -(1)) do |index|
                    @INTEGER_ARRAY[index + @NEGATIVE_MAX] = index
                end
                (@NEGATIVE_MAX - 1).step(@lastNegativeMin, -(1)) do |index|
                    @INTEGER_ARRAY[index] = -index
                end
                @lastMin = @POSITIVE_MAX
                @lastNegativeMin = @NEGATIVE_MAX
            end
        end
    end
    

    def initialize()
        jfields_org_allbinary_logic_math_SmallLongFactory
    end
    

    def getInstanceNoThrow(index)
        if index + @NEGATIVE_MAX > @INTEGER_ARRAY.length - 1
            return @INTEGER_ARRAY[-1 + @NEGATIVE_MAX]
        end
        return @INTEGER_ARRAY[(index) + @NEGATIVE_MAX]
    end
    

    def getString(index)
        i = index + @NEGATIVE_MAX
        if @STRING_ARRAY[i] == nil
            @STRING_ARRAY[i] = @INTEGER_ARRAY[i].to_s
        end
        return @STRING_ARRAY[i]
    end

    def self.instance()
        SmallLongFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_math_SmallLongFactory_instance) ? @@jfields_org_allbinary_logic_math_SmallLongFactory_instance : nil
    end

    def self.instance=(value)
        SmallLongFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_math_SmallLongFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_math_SmallLongFactory_instance = SmallLongFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            SmallLongFactory.java_static_fields
            return SmallLongFactory.const_get(name, false) if SmallLongFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    SmallLongFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

