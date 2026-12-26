# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.animation

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Animation

class FixedPoint
    attr_accessor :ONE

    def jfields_org_allbinary_animation_FixedPoint
        @ONE = ((((1) << ((16) & 31)) + 0x80000000) % 0x100000000 - 0x80000000)
    end

    def initialize
        jfields_org_allbinary_animation_FixedPoint
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_animation_FixedPoint_instance
    end
    

    def toFixed_j1_1(val)
        val = val.to_f
        return ((val * 65536.0)).java_d2i
    end
    

    def toFixed_j1_2(val)
        val = val.to_f
        return ((val * 65536.0)).java_d2i
    end

    def toFixed(*java_overload_args)
        return toFixed_j1(*java_overload_args) if java_overload_args.length == 1
        raise ArgumentError, "No method toFixed takes #{java_overload_args.length} arguments"
    end

    def toFixed_j1(*java_overload_args)
        return toFixed_j1_1(*java_overload_args) if true && java_overload_args[0].is_a?(::Numeric)
        return toFixed_j1_2(*java_overload_args)
    end
    

    def mul(a, b)
        return (((((((((jw = (a * b)) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808))) >> ((16) & 63))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def div(a, b)
        return (((((((((jw = (((a)) << ((16) & 63))) >= -9223372036854775808 && jw <= 9223372036854775807 ? jw : ((jw + 9223372036854775808) & 18446744073709551615) - 9223372036854775808))).java_div(b))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    

    def toInt(fixed)
        return (fixed) >> ((16) & 31)
    end

    def self.instance()
        FixedPoint.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_animation_FixedPoint_instance) ? @@jfields_org_allbinary_animation_FixedPoint_instance : nil
    end

    def self.instance=(value)
        FixedPoint.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_animation_FixedPoint_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_animation_FixedPoint_instance = FixedPoint.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            FixedPoint.java_static_fields
            return FixedPoint.const_get(name, false) if FixedPoint.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    FixedPoint.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

