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
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/logic/visual/dhtml/html/HtmlTag"

module ::Org; module Allbinary; module Logic; module Visual; module Dhtml; module Html; module Input

class HtmlInput < ::Org::Allbinary::Logic::Visual::Dhtml::Html::HtmlTag
    attr_accessor :END, :STARTINPUT, :ENDINPUT, :TYPE, :NAME, :before, :type, :name, :after
    alias_method :END_, :END
    alias_method :END_=, :END=

    def jfields_org_allbinary_logic_visual_dhtml_html_input_HtmlInput
        @END = ">"
        @STARTINPUT = "<INPUT "
        @ENDINPUT = "</INPUT>"
        @TYPE = "TYPE=\""
        @NAME = "NAME=\""
        @before = nil unless instance_variable_defined?(:@before)
        @type = nil unless instance_variable_defined?(:@type)
        @name = nil unless instance_variable_defined?(:@name)
        @after = nil unless instance_variable_defined?(:@after)
    end
    

    def initialize(before, type, name, after)
        super()
        jfields_org_allbinary_logic_visual_dhtml_html_input_HtmlInput
        @before = before
        @type = type
        @name = name
        @after = after
    end
    

    def toString()
        stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        result = stringUtil.EMPTY_STRING
        attributeKeys = @otherAttributes.keySet().toArray()
        attributeSize = attributeKeys.length
        result = @before
        result = (result).java_text + (@STARTINPUT).java_text
        result = (result).java_text + (@TYPE).java_text
        result = (result).java_text + (@type).java_text
        result = (result).java_text + ("\" ").java_text
        result = (result).java_text + (@NAME).java_text
        result = (result).java_text + (@name).java_text
        result = (result).java_text + ("\" ").java_text
        i = 0
        while i < attributeSize
            key = attributeKeys[i]
            value = @otherAttributes.get(key)
            if value != nil && (value <=> stringUtil.EMPTY_STRING) != 0
                result = (result).java_text + (key).java_text
                result = (result).java_text + ("=\"").java_text
                result = (result).java_text + (value).java_text
                result = (result).java_text + ("\" ").java_text
            end
            i += 1
        end
        result = (result).java_text + (@END).java_text
        result = (result).java_text + (@ENDINPUT).java_text
        result = (result).java_text + (@after).java_text
        return result
    end
    java_overload :toString, 0
    alias_method :to_s, :toString
end

module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end

end; end; end; end; end; end; end

