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
# package org.allbinary.logic.visual.dhtml.html.head.meta

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Visual; module Dhtml; module Html; module Head; module Meta

class HtmlMetaAttributeValuesData
    attr_accessor :ABSTRACT, :DESCRIPTION, :KEYWORDS

    def jfields_org_allbinary_logic_visual_dhtml_html_head_meta_HtmlMetaAttributeValuesData
        @ABSTRACT = "abstract"
        @DESCRIPTION = "description"
        @KEYWORDS = "keywords"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_visual_dhtml_html_head_meta_HtmlMetaAttributeValuesData_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_visual_dhtml_html_head_meta_HtmlMetaAttributeValuesData
    end

    def self.instance()
        HtmlMetaAttributeValuesData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_visual_dhtml_html_head_meta_HtmlMetaAttributeValuesData_instance) ? @@jfields_org_allbinary_logic_visual_dhtml_html_head_meta_HtmlMetaAttributeValuesData_instance : nil
    end

    def self.instance=(value)
        HtmlMetaAttributeValuesData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_visual_dhtml_html_head_meta_HtmlMetaAttributeValuesData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_visual_dhtml_html_head_meta_HtmlMetaAttributeValuesData_instance = HtmlMetaAttributeValuesData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            HtmlMetaAttributeValuesData.java_static_fields
            return HtmlMetaAttributeValuesData.const_get(name, false) if HtmlMetaAttributeValuesData.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    HtmlMetaAttributeValuesData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end; end

