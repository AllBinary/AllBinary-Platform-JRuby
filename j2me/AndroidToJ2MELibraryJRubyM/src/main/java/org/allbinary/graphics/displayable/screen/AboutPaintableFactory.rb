#
# AllBinary Open License Version 1
# Copyright (c) 2022 AllBinary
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
# package org.allbinary.graphics.displayable.screen

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module Displayable; module Screen

class AboutPaintableFactory
    attr_accessor :paintableArray

    def jfields_org_allbinary_graphics_displayable_screen_AboutPaintableFactory
        @paintableArray = [::Org::Allbinary::Graphics::Paint::NullPaintable.getInstance()]
    end

    def initialize
        jfields_org_allbinary_graphics_displayable_screen_AboutPaintableFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_displayable_screen_AboutPaintableFactory_instance
    end

    def self.instance()
        AboutPaintableFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_displayable_screen_AboutPaintableFactory_instance) ? @@jfields_org_allbinary_graphics_displayable_screen_AboutPaintableFactory_instance : nil
    end

    def self.instance=(value)
        AboutPaintableFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_displayable_screen_AboutPaintableFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_displayable_screen_AboutPaintableFactory_instance = AboutPaintableFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            AboutPaintableFactory.java_static_fields
            return AboutPaintableFactory.const_get(name, false) if AboutPaintableFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Graphics; module Paint; autoload :NullPaintable, "org/allbinary/graphics/paint/NullPaintable" unless const_defined?(:NullPaintable, false); end; end; end; end
module ::Org; module Allbinary; module Graphics; module Paint; autoload :Paintable, "org/allbinary/graphics/paint/Paintable" unless const_defined?(:Paintable, false); end; end; end; end

begin
    AboutPaintableFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

