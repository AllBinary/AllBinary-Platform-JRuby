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
# package org.allbinary.logic.visual.dhtml.html.input

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Visual; module Dhtml; module Html; module Input

class HtmlInputData
    attr_accessor :TEXT, :RADIO, :CHECKBOX, :HIDDEN, :IMAGE, :PASSWORD, :RESET, :SUBMIT, :TYPES

    def jfields_org_allbinary_logic_visual_dhtml_html_input_HtmlInputData
        @TEXT = "text"
        @RADIO = "radio"
        @CHECKBOX = "checkbox"
        @HIDDEN = "hidden"
        @IMAGE = "image"
        @PASSWORD = "password"
        @RESET = "reset"
        @SUBMIT = "submit"
        @TYPES = [@TEXT, @RADIO, @CHECKBOX, @HIDDEN, @IMAGE, @PASSWORD, @RADIO, @RESET, @SUBMIT]
    end

    def initialize
        jfields_org_allbinary_logic_visual_dhtml_html_input_HtmlInputData
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_visual_dhtml_html_input_HtmlInputData_instance
    end

    def self.instance()
        HtmlInputData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_visual_dhtml_html_input_HtmlInputData_instance) ? @@jfields_org_allbinary_logic_visual_dhtml_html_input_HtmlInputData_instance : nil
    end

    def self.instance=(value)
        HtmlInputData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_visual_dhtml_html_input_HtmlInputData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_visual_dhtml_html_input_HtmlInputData_instance = HtmlInputData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            HtmlInputData.java_static_fields
            return HtmlInputData.const_get(name, false) if HtmlInputData.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    HtmlInputData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end

