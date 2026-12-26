# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module MathPackage

class J2SEMath
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_math_J2SEMath_instance
    end
    

    def round(value)
        value = value.to_f
        return (value).java_round_i
    end
    

    def abs(value)
        value = value.to_f
        return ((value < 0.0) ? -value : value)
    end
    

    def absdouble(value)
        value = value.to_f
        return ((value < 0.0) ? -value : value)
    end

    def self.instance()
        J2SEMath.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_math_J2SEMath_instance) ? @@jfields_org_allbinary_logic_math_J2SEMath_instance : nil
    end

    def self.instance=(value)
        J2SEMath.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_math_J2SEMath_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_math_J2SEMath_instance = J2SEMath.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            J2SEMath.java_static_fields
            return J2SEMath.const_get(name, false) if J2SEMath.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    J2SEMath.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

