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
# package org.allbinary.graphics.paint

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/graphics/paint/LocationPaintable"

module ::Org; module Allbinary; module Graphics; module Paint

class NullLocationPaintable < LocationPaintable
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_paint_NullLocationPaintable_instanceC
    end

    def self.instanceC()
        NullLocationPaintable.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_paint_NullLocationPaintable_instanceC) ? @@jfields_org_allbinary_graphics_paint_NullLocationPaintable_instanceC : nil
    end

    def self.instanceC=(value)
        NullLocationPaintable.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_paint_NullLocationPaintable_instanceC = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_paint_NullLocationPaintable_instanceC = NullLocationPaintable.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            NullLocationPaintable.java_static_fields
            return NullLocationPaintable.const_get(name, false) if NullLocationPaintable.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    NullLocationPaintable.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

