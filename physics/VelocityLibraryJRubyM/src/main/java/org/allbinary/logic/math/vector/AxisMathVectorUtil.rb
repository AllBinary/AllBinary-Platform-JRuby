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
# package org.allbinary.logic.math.vector

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module MathPackage; module Vector

class AxisMathVectorUtil
    attr_accessor :noDecimalTrigTable

    def jfields_org_allbinary_logic_math_vector_AxisMathVectorUtil
        @noDecimalTrigTable = ::Org::Allbinary::MathPackage::NoDecimalTrigTable.getInstance()
    end

    def initialize
        jfields_org_allbinary_logic_math_vector_AxisMathVectorUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_math_vector_AxisMathVectorUtil_instance
    end
    

    def calculateX(magnitude, angle)
        return (magnitude * @noDecimalTrigTable.cos(angle)).java_div(10)
    end
    

    def calculateY(magnitude, angle)
        return (magnitude * @noDecimalTrigTable.sin(angle)).java_div(10)
    end
    

    def calculateZ(magnitude, otherAngle)
        return (magnitude * @noDecimalTrigTable.sin(otherAngle)).java_div(10)
    end

    def self.instance()
        AxisMathVectorUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_math_vector_AxisMathVectorUtil_instance) ? @@jfields_org_allbinary_logic_math_vector_AxisMathVectorUtil_instance : nil
    end

    def self.instance=(value)
        AxisMathVectorUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_math_vector_AxisMathVectorUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_math_vector_AxisMathVectorUtil_instance = AxisMathVectorUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AxisMathVectorUtil.java_static_fields
            return AxisMathVectorUtil.const_get(name, false) if AxisMathVectorUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module MathPackage; autoload :NoDecimalTrigTable, "org/allbinary/math/NoDecimalTrigTable" unless const_defined?(:NoDecimalTrigTable, false); end; end; end

begin
    AxisMathVectorUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

