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
# require "jsinterop/annotations/JsType"
# require "jsinterop/annotations/JsMethod"
# require "jsinterop/annotations/JsProperty"

module ::Org; module Allbinary; module MathPackage

class PositionStrings
    attr_accessor :X, :Y, :X_LABEL, :Y_LABEL, :Z_LABEL, :DX_LABEL, :DY_LABEL, :DZ_LABEL

    def jfields_org_allbinary_math_PositionStrings
        @X = "x"
        @Y = "y"
        @X_LABEL = "x: "
        @Y_LABEL = "y: "
        @Z_LABEL = "z: "
        @DX_LABEL = "dx: "
        @DY_LABEL = "dy: "
        @DZ_LABEL = "dz: "
    end

    def initialize
        jfields_org_allbinary_math_PositionStrings
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_math_PositionStrings_instance
    end

    def self.instance()
        PositionStrings.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_math_PositionStrings_instance) ? @@jfields_org_allbinary_math_PositionStrings_instance : nil
    end

    def self.instance=(value)
        PositionStrings.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_math_PositionStrings_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_math_PositionStrings_instance = PositionStrings.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            PositionStrings.java_static_fields
            return PositionStrings.const_get(name, false) if PositionStrings.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    PositionStrings.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

