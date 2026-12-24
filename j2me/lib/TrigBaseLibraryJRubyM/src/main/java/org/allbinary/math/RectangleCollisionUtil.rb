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
# require "jsinterop/annotations/JsConstructor"

module ::Org; module Allbinary; module MathPackage

class RectangleCollisionUtil
    

    def self.getInstance()
        return @@jfields_org_allbinary_math_RectangleCollisionUtil_instance
    end
    

    def initialize()
    end
    

    def isCollision(rectX1, rectY1, rectX2, rectY2, rect2X1, rect2Y1, rect2X2, rect2Y2)
        if rect2X1 >= rectX2 || rect2Y1 >= rectY2 || rect2X2 <= rectX1 || rect2Y2 <= rectY1
            return false
        else
            return true
        end
    end
    

    def isInside(rectX1, rectY1, rectX2, rectY2, x, y)
        if x >= rectX2 || y >= rectY2 || x <= rectX1 || y <= rectY1
            return false
        else
            return true
        end
    end

    def self.instance()
        RectangleCollisionUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_math_RectangleCollisionUtil_instance) ? @@jfields_org_allbinary_math_RectangleCollisionUtil_instance : nil
    end

    def self.instance=(value)
        RectangleCollisionUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_math_RectangleCollisionUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_math_RectangleCollisionUtil_instance = RectangleCollisionUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            RectangleCollisionUtil.java_static_fields
            return RectangleCollisionUtil.const_get(name, false) if RectangleCollisionUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    RectangleCollisionUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

