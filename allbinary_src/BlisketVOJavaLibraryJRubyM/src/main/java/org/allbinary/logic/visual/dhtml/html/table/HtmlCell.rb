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
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/logic/visual/dhtml/html/HtmlTag"

module ::Org; module Allbinary; module Logic; module Visual; module Dhtml; module Html; module Table

class HtmlCell < ::Org::Allbinary::Logic::Visual::Dhtml::Html::HtmlTag
    attr_accessor :END, :START, :ENDTAG, :HEIGHT, :WIDTH, :height, :width, :before, :body, :after
    alias_method :END_, :END
    alias_method :END_=, :END=

    def jfields_org_allbinary_logic_visual_dhtml_html_table_HtmlCell
        @END = ">"
        @START = "<td "
        @ENDTAG = "</td>"
        @HEIGHT = "height"
        @WIDTH = "width"
        @height = nil unless instance_variable_defined?(:@height)
        @width = nil unless instance_variable_defined?(:@width)
        @before = nil unless instance_variable_defined?(:@before)
        @body = nil unless instance_variable_defined?(:@body)
        @after = nil unless instance_variable_defined?(:@after)
    end
    

    def initialize(before, width, height, after)
        super()
        jfields_org_allbinary_logic_visual_dhtml_html_table_HtmlCell
        @before = JavaSemanticsText.new_string(before)
        @after = JavaSemanticsText.new_string(after)
        @height = JavaSemanticsText.new_string(height)
        @width = JavaSemanticsText.new_string(width)
        addAttribute(@HEIGHT, @height)
        addAttribute(@WIDTH, @width)
    end
    

    def addText(body)
        @body = body
    end
    java_overload :addText, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def toString()
        stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        result = stringUtil.EMPTY_STRING
        attributeKeys = @otherAttributes.keySet().toArray()
        attributeSize = attributeKeys.length
        result = @before
        result = (result).java_text + (@START).java_text
        result = (result).java_text + (" ").java_text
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
        result = (result).java_text + (@body).java_text
        result = (result).java_text + (@ENDTAG).java_text
        result = (result).java_text + (@after).java_text
        return result
    end
    java_overload :toString, 0
    alias_method :to_s, :toString
end

module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end

end; end; end; end; end; end; end

