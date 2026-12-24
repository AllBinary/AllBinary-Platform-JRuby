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
# package org.allbinary.math

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module MathPackage

class DistanceUtil
    attr_accessor :mathUtil

    def jfields_org_allbinary_math_DistanceUtil
        @mathUtil = ::Org::Allbinary::Logic::MathPackage::MathUtil.getInstance()
    end

    def initialize
        jfields_org_allbinary_math_DistanceUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_math_DistanceUtil_instance
    end
    

    def getDistance(x1, y1, x2, y2)
        dx = ((((x1 - x2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        dy = ((((y1 - y2) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        return ((@mathUtil.sqrt((((((dx * dx) + (dy * dy)) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.java_d2i })
    end

    def self.instance()
        DistanceUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_math_DistanceUtil_instance) ? @@jfields_org_allbinary_math_DistanceUtil_instance : nil
    end

    def self.instance=(value)
        DistanceUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_math_DistanceUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_math_DistanceUtil_instance = DistanceUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            DistanceUtil.java_static_fields
            return DistanceUtil.const_get(name, false) if DistanceUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module MathPackage; autoload :MathUtil, "org/allbinary/logic/math/MathUtil" unless const_defined?(:MathUtil, false); end; end; end; end

begin
    DistanceUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

