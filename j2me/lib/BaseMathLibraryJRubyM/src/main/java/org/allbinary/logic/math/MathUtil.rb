# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.logic.math

# require "jsinterop/annotations/JsType"

module ::Org; module Allbinary; module Logic; module MathPackage

class MathUtil
    attr_accessor :ACCURACY

    def jfields_org_allbinary_logic_math_MathUtil
        @ACCURACY = 100
    end

    def initialize
        jfields_org_allbinary_logic_math_MathUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_math_MathUtil_instance
    end
    

    def getTotalDigits(digits)
        total = 0
        while digits > 0
            digits = digits / 10
            total += 1
        end
        return total
    end
    

    def sqrt(value)
        if value <= 1
            return value
        end
        accumulated = value >> 1
        result = (accumulated + (value / accumulated)) >> 1
        loop do
            accumulated = result
            result = (accumulated + (value / accumulated)) >> 1
            break unless accumulated > result
        end
        return accumulated
    end
    

    def sqrtd(x)
        if x == 0
            return 0.0
        end
        if x < 0
            return -1.0
        end
        result = (x).to_f
        (0...@ACCURACY).each do |index|
            result = (result + ((x).to_f / result)) / 2.0
        end
        return result
    end
    

    def abs(value)
        return ((value < 0) ? -value : value)
    end
    

    def abslong(value)
        return ((value < 0) ? -value : value)
    end
    

    def min(value, value2)
        return ((value <= value2) ? value : value2)
    end
    

    def max(value, value2)
        return ((value >= value2) ? value : value2)
    end

    def self.instance()
        MathUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_math_MathUtil_instance) ? @@jfields_org_allbinary_logic_math_MathUtil_instance : nil
    end

    def self.instance=(value)
        MathUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_math_MathUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_math_MathUtil_instance = MathUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            MathUtil.java_static_fields
            return MathUtil.const_get(name, false) if MathUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    MathUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

