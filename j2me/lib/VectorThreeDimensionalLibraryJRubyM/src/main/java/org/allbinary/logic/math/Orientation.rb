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

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module MathPackage

class Orientation
    attr_accessor :yaw, :pitch, :roll

    def jfields_org_allbinary_logic_math_Orientation
        @yaw = BasicDecimal.new(0)
        @pitch = BasicDecimal.new(0)
        @roll = BasicDecimal.new(0)
    end
    

    def self.getInstance(yaw, pitch, roll)
        SINGLETON.yaw.setint(yaw)
        SINGLETON.pitch.setint(pitch)
        SINGLETON.roll.setint(roll)
        return SINGLETON
    end
    

    def initialize(yaw, pitch, roll)
        jfields_org_allbinary_logic_math_Orientation
        @yaw.setint(yaw)
        @pitch.setint(pitch)
        @roll.setint(roll)
    end
    

    def toString()
        stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        stringBuffer.append("Y: ")
        stringBuffer.append(@yaw.to_s)
        stringBuffer.append(" P: ")
        stringBuffer.append(@pitch.to_s)
        stringBuffer.append(" R: ")
        stringBuffer.append(@roll.to_s)
        return stringBuffer.to_s
    end
    alias_method :to_s, :toString

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            const_set(:NONE, Orientation.new(0, 0, 0))
            const_set(:SINGLETON, Orientation.new(0, 0, 0))
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:NONE, :SINGLETON].include?(name)
            Orientation.java_static_fields
            return Orientation.const_get(name, false) if Orientation.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
autoload :BasicDecimal, "org/allbinary/logic/math/BasicDecimal" unless const_defined?(:BasicDecimal, false)

begin
    Orientation.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

