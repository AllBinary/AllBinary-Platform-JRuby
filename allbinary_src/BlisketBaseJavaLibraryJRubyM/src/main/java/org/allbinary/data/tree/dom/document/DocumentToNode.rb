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
# package org.allbinary.data.tree.dom.document

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module DataPackage; module Tree; module Dom; module Document

class DocumentToNode
    

    def initialize()
    end
    

    # throws Exception
    def self.convertDocumentToNodeString(documentString)
        documentString = DocumentToNode.remove(documentString, XMLJSPROOTSTART, XMLEND)
        documentString = DocumentToNode.remove(documentString, XMLJSPROOTENDSTART, XMLEND)
        replaceXmlRoot = ::Org::Allbinary::Logic::StringPackage::Regex::Replace::Replace.new(XMLROOT, ::Org::Allbinary::Logic::StringPackage::StringUtil.getInstance().EMPTY_STRING)
        return replaceXmlRoot.all(documentString)
    end
    

    def self.removeXmlDefinitionFromDocumentString(documentString)
        return DocumentToNode.remove(documentString, XMLROOTSTART, XMLROOTEND)
    end
    

    def self.remove(documentString, start, end_)
        startIndex = 0
        while ((startIndex = documentString.indexOf(start))) != -1
            if startIndex >= 0
                endIndex = documentString.indexOf(end_, startIndex)
                if endIndex >= 0
                    startString = documentString[0...startIndex]
                    resultString = documentString[((((endIndex + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)..]
                    return (startString).java_text + (resultString).java_text
                end
            end
        end
        return documentString
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        const_set(:XMLROOT, "<?xml version=\"1.0\" encoding=\"UTF-8\"?>")
        const_set(:XMLROOTSTART, "<?xml")
        const_set(:XMLROOTEND, "?>")
        const_set(:XMLJSPROOTSTART, "<jsp:root")
        const_set(:XMLEND, ">")
        const_set(:XMLJSPROOTENDSTART, "</jsp:root")
        begin
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [:XMLROOT, :XMLROOTSTART, :XMLROOTEND, :XMLJSPROOTSTART, :XMLEND, :XMLJSPROOTENDSTART].include?(name)
            DocumentToNode.java_static_fields
            return DocumentToNode.const_get(name, false) if DocumentToNode.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringUtil, "org/allbinary/logic/string/StringUtil" unless const_defined?(:StringUtil, false); end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; module Regex; module Replace; autoload :Replace, "org/allbinary/logic/string/regex/replace/Replace" unless const_defined?(:Replace, false); end; end; end; end; end; end

begin
    DocumentToNode.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end

