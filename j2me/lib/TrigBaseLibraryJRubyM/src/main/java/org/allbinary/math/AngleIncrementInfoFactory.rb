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


module ::Org; module Allbinary; module MathPackage

class AngleIncrementInfoFactory
    attr_accessor :angleIncrementInfo

    def jfields_org_allbinary_math_AngleIncrementInfoFactory
        @angleIncrementInfo = Array.new(((AngleFactory.getInstance().TOTAL_ANGLE).then { |java_value| java_value.is_a?(::String) ? java_value.ord : java_value.to_i }), nil)
    end

    def initialize
        jfields_org_allbinary_math_AngleIncrementInfoFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_math_AngleIncrementInfoFactory_instance
    end
    

    def getAt(angleIncrement)
        halfAngleIncrement = (angleIncrement >> 1)
        angleIncrementInfo = nil
        angleIncrementInfoCanBeNull = @angleIncrementInfo[halfAngleIncrement]
        if angleIncrementInfoCanBeNull == nil
            angleIncrementInfo = AngleIncrementInfo.new(angleIncrement)
            @angleIncrementInfo[halfAngleIncrement] = angleIncrementInfo
            return angleIncrementInfo
        else
            angleIncrementInfo = angleIncrementInfoCanBeNull
        end
        return angleIncrementInfo
    end

    def self.instance()
        AngleIncrementInfoFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_math_AngleIncrementInfoFactory_instance) ? @@jfields_org_allbinary_math_AngleIncrementInfoFactory_instance : nil
    end

    def self.instance=(value)
        AngleIncrementInfoFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_math_AngleIncrementInfoFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_math_AngleIncrementInfoFactory_instance = AngleIncrementInfoFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AngleIncrementInfoFactory.java_static_fields
            return AngleIncrementInfoFactory.const_get(name, false) if AngleIncrementInfoFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

autoload :AngleFactory, "org/allbinary/math/AngleFactory" unless const_defined?(:AngleFactory, false)
autoload :AngleIncrementInfo, "org/allbinary/math/AngleIncrementInfo" unless const_defined?(:AngleIncrementInfo, false)

begin
    AngleIncrementInfoFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

