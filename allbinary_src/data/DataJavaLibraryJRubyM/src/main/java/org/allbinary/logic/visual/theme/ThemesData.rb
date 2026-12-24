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
# package org.allbinary.logic.visual.theme

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Visual; module Theme

class ThemesData
    attr_accessor :NAME

    def jfields_org_allbinary_logic_visual_theme_ThemesData
        @NAME = "THEMES_NAME"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_visual_theme_ThemesData_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_visual_theme_ThemesData
    end

    def self.instance()
        ThemesData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_visual_theme_ThemesData_instance) ? @@jfields_org_allbinary_logic_visual_theme_ThemesData_instance : nil
    end

    def self.instance=(value)
        ThemesData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_visual_theme_ThemesData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_visual_theme_ThemesData_instance = ThemesData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            ThemesData.java_static_fields
            return ThemesData.const_get(name, false) if ThemesData.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    ThemesData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

