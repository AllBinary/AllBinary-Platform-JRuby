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
# package org.allbinary.graphics.color

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module Color

class ColorLevel
    

    def initialize()
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:COLOR_MASK, 0x00FFFFFF)
        const_set(:MIN, 0x44)
        const_set(:AVG, 0x77)
        const_set(:LIGHT, 0xAA)
        const_set(:HIGH, 0xEE)
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:COLOR_MASK, :MIN, :AVG, :LIGHT, :HIGH].include?(name)
            ColorLevel.java_static_fields
            return ColorLevel.const_get(name, false) if ColorLevel.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    ColorLevel.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

