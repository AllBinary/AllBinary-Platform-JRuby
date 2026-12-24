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
# package org.allbinary.logic.visual.dhtml.html.table

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Visual; module Dhtml; module Html; module Table

class HtmlTableData
    attr_accessor :LEFT, :RIGHT, :NONE, :TOP, :BOTTOM, :TOPBOT, :SIDES, :ALL, :BORDERED, :BASIC, :ROWS, :FRAMES

    def jfields_org_allbinary_logic_visual_dhtml_html_table_HtmlTableData
        @LEFT = ::Org::Allbinary::StringPackage::CommonStrings.getInstance().LEFT
        @RIGHT = ::Org::Allbinary::StringPackage::CommonStrings.getInstance().RIGHT
        @NONE = "none"
        @TOP = "top"
        @BOTTOM = "bottom"
        @TOPBOT = "topbot"
        @SIDES = "sides"
        @ALL = "all"
        @BORDERED = "border"
        @BASIC = "basic"
        @ROWS = "rows"
        @FRAMES = [@NONE, @TOP, @BOTTOM, @TOPBOT, @SIDES, @ALL, @BORDERED]
    end

    def initialize
        jfields_org_allbinary_logic_visual_dhtml_html_table_HtmlTableData
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_visual_dhtml_html_table_HtmlTableData_instance
    end

    def self.instance()
        HtmlTableData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_visual_dhtml_html_table_HtmlTableData_instance) ? @@jfields_org_allbinary_logic_visual_dhtml_html_table_HtmlTableData_instance : nil
    end

    def self.instance=(value)
        HtmlTableData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_visual_dhtml_html_table_HtmlTableData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_visual_dhtml_html_table_HtmlTableData_instance = HtmlTableData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            HtmlTableData.java_static_fields
            return HtmlTableData.const_get(name, false) if HtmlTableData.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end

begin
    HtmlTableData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end

