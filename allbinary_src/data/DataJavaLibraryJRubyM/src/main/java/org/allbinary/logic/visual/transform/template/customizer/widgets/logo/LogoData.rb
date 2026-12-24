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
# package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Visual; module Transform; module Template; module Customizer; module Widgets; module Logo

class LogoData
    attr_accessor :NAME, :IMAGEPATH, :IMAGEFILENAME, :IMAGE

    def jfields_org_allbinary_logic_visual_transform_template_customizer_widgets_logo_LogoData
        @NAME = "LOGO_NAME"
        @IMAGEPATH = "LOGO_IMAGE_PATH"
        @IMAGEFILENAME = "LOGO_IMAGE_FILE_NAME"
        @IMAGE = "LOGO_IMAGE"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_visual_transform_template_customizer_widgets_logo_LogoData_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_visual_transform_template_customizer_widgets_logo_LogoData
    end

    def self.instance()
        LogoData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_visual_transform_template_customizer_widgets_logo_LogoData_instance) ? @@jfields_org_allbinary_logic_visual_transform_template_customizer_widgets_logo_LogoData_instance : nil
    end

    def self.instance=(value)
        LogoData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_visual_transform_template_customizer_widgets_logo_LogoData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_visual_transform_template_customizer_widgets_logo_LogoData_instance = LogoData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            LogoData.java_static_fields
            return LogoData.const_get(name, false) if LogoData.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    LogoData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end; end; end

