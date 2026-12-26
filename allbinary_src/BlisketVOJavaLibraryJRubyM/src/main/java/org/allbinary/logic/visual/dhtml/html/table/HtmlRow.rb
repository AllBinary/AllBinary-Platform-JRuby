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

class HtmlRow < ::Org::Allbinary::Logic::Visual::Dhtml::Html::HtmlTag
    attr_accessor :END, :START, :ENDTAG, :numberOfColumns, :before, :after, :htmlCellsVector
    alias_method :END_, :END
    alias_method :END_=, :END=

    def jfields_org_allbinary_logic_visual_dhtml_html_table_HtmlRow
        @END = ">"
        @START = "<tr "
        @ENDTAG = "</tr>"
        @numberOfColumns = 0
        @before = nil unless instance_variable_defined?(:@before)
        @after = nil unless instance_variable_defined?(:@after)
        @htmlCellsVector = nil unless instance_variable_defined?(:@htmlCellsVector)
    end
    

    def initialize(before, after)
        super()
        jfields_org_allbinary_logic_visual_dhtml_html_table_HtmlRow
        @before = JavaSemanticsText.new_string(before)
        @after = JavaSemanticsText.new_string(after)
        @htmlCellsVector = ::Org::Allbinary::Util::BasicArrayListD.new()
    end
    

    def addCell(htmlCell)
        @htmlCellsVector.add(htmlCell)
        @numberOfColumns = ((((@numberOfColumns + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    end
    java_overload :addCell, 1, -> { [HtmlCell] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(HtmlCell)) end
    

    def getNumberOfColumns()
        return @numberOfColumns
    end
    java_overload :getNumberOfColumns, 0
    

    def toString()
        stringUtil = ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance()
        result = stringUtil.EMPTY_STRING
        attributeKeys = @otherAttributes.keySet().toArray()
        attributeSize = attributeKeys.length
        cellSize = @htmlCellsVector.size()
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
        i = 0
        while i < cellSize
            result = (result).java_text + (@htmlCellsVector.get(i).to_s).java_text
            result = (result).java_text + (" ").java_text
            i += 1
        end
        result = (result).java_text + (@ENDTAG).java_text
        result = (result).java_text + (@after).java_text
        return result
    end
    java_overload :toString, 0
    alias_method :to_s, :toString
end

module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayListD, "org/allbinary/util/BasicArrayListD" unless const_defined?(:BasicArrayListD, false); end; end; end
module ::Org; module Allbinary; module Logic; autoload :StdUtil, "org/allbinary/logic/StdUtil" unless const_defined?(:StdUtil, false); end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
autoload :HtmlCell, "org/allbinary/logic/visual/dhtml/html/table/HtmlCell" unless const_defined?(:HtmlCell, false)

end; end; end; end; end; end; end

