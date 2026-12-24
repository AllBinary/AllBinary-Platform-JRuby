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
# package org.allbinary.string

require "java/lang/Object"
require "java/lang/JavaArithmetic"
# require "jsinterop/annotations/JsType"
# require "jsinterop/annotations/JsMethod"
# require "jsinterop/annotations/JsProperty"

module ::Org; module Allbinary; module StringPackage

class CommonSeps
    attr_accessor :NEW_LINE, :SEMICOLON, :EQUALS, :SPACE, :COMMA, :COLON, :PERIOD, :UNDERSCORE, :COLON_SEP, :COMMA_SEP, :PARENTHESIS_OPEN, :PARENTHESIS_CLOSE, :BRACE_OPEN, :BRACE_CLOSE, :BRACKET_OPEN, :BRACKET_CLOSE, :DASH, :PERCENT, :AMPERSAND, :FORWARD_SLASH, :BACK_SLASH, :QUESTION, :QUOTE, :QUOTE_END, :COMMENT, :INDENT

    def jfields_org_allbinary_string_CommonSeps
        @NEW_LINE = "\n"
        @SEMICOLON = ";"
        @EQUALS = "="
        @SPACE = " "
        @COMMA = ","
        @COLON = ":"
        @PERIOD = "."
        @UNDERSCORE = "_"
        @COLON_SEP = ::Org::Allbinary::Logic::StringPackage::StringMaker.new().append(@COLON).append(@SPACE).to_s
        @COMMA_SEP = ::Org::Allbinary::Logic::StringPackage::StringMaker.new().append(@COMMA).append(@SPACE).to_s
        @PARENTHESIS_OPEN = "("
        @PARENTHESIS_CLOSE = ")"
        @BRACE_OPEN = "{"
        @BRACE_CLOSE = "}"
        @BRACKET_OPEN = "["
        @BRACKET_CLOSE = "]"
        @DASH = "-"
        @PERCENT = "%"
        @AMPERSAND = "&"
        @FORWARD_SLASH = "/"
        @BACK_SLASH = "\\"
        @QUESTION = "?"
        @QUOTE = "\""
        @QUOTE_END = "\","
        @COMMENT = "//"
        @INDENT = "    "
    end

    def initialize
        jfields_org_allbinary_string_CommonSeps
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_string_CommonSeps_instance
    end

    def self.instance()
        CommonSeps.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_string_CommonSeps_instance) ? @@jfields_org_allbinary_string_CommonSeps_instance : nil
    end

    def self.instance=(value)
        CommonSeps.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_string_CommonSeps_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_string_CommonSeps_instance = CommonSeps.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            CommonSeps.java_static_fields
            return CommonSeps.const_get(name, false) if CommonSeps.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end

begin
    CommonSeps.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

