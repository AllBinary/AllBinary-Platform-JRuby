# Generated Code Do Not Modify
# frozen_string_literal: false
# package org.allbinary.graphics.form

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Graphics; module Form

class ScreenInfo
    attr_accessor :SMALL_WIDTH, :SMALL_HEIGHT, :MEDIUM_WIDTH, :MEDIUM_HEIGHT

    def jfields_org_allbinary_graphics_form_ScreenInfo
        @SMALL_WIDTH = 320
        @SMALL_HEIGHT = 240
        @MEDIUM_WIDTH = 800
        @MEDIUM_HEIGHT = 600
    end

    def initialize
        jfields_org_allbinary_graphics_form_ScreenInfo
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_graphics_form_ScreenInfo_instance
    end

    def self.instance()
        ScreenInfo.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_graphics_form_ScreenInfo_instance) ? @@jfields_org_allbinary_graphics_form_ScreenInfo_instance : nil
    end

    def self.instance=(value)
        ScreenInfo.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_graphics_form_ScreenInfo_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_graphics_form_ScreenInfo_instance = ScreenInfo.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ScreenInfo.java_static_fields
            return ScreenInfo.const_get(name, false) if ScreenInfo.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    ScreenInfo.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

