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
# package org.allbinary.logic.visual.dhtml.style.css.property

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Visual; module Dhtml; module Style; module Css; module Property

class CssPropertyValueData
    attr_accessor :NAME

    def jfields_org_allbinary_logic_visual_dhtml_style_css_property_CssPropertyValueData
        @NAME = "CSS_PROPERTY_VALUE"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_visual_dhtml_style_css_property_CssPropertyValueData_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_visual_dhtml_style_css_property_CssPropertyValueData
    end

    def self.instance()
        CssPropertyValueData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_visual_dhtml_style_css_property_CssPropertyValueData_instance) ? @@jfields_org_allbinary_logic_visual_dhtml_style_css_property_CssPropertyValueData_instance : nil
    end

    def self.instance=(value)
        CssPropertyValueData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_visual_dhtml_style_css_property_CssPropertyValueData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_visual_dhtml_style_css_property_CssPropertyValueData_instance = CssPropertyValueData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            CssPropertyValueData.java_static_fields
            return CssPropertyValueData.const_get(name, false) if CssPropertyValueData.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    CssPropertyValueData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end; end

