# 
# AllBinary Open License Version 1 
# Copyright (c) 2026 AllBinary 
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
# package org.allbinary.logic

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic

class PropertyInitUtil
    

    def self.getInstance(value)
        commonStrings = ::Org::Allbinary::StringPackage::CommonStrings.getInstance()
        logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        logUtil.putF(::Org::Allbinary::Logic::StringPackage::StringMaker.new().append("PropertyInitUtil: ").appendint(value).to_s, logUtil, commonStrings.CONSTRUCTOR)
        return @@jfields_org_allbinary_logic_PropertyInitUtil_instance
    end

    def self.instance()
        PropertyInitUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_PropertyInitUtil_instance) ? @@jfields_org_allbinary_logic_PropertyInitUtil_instance : nil
    end

    def self.instance=(value)
        PropertyInitUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_PropertyInitUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_PropertyInitUtil_instance = PropertyInitUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            PropertyInitUtil.java_static_fields
            return PropertyInitUtil.const_get(name, false) if PropertyInitUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end

begin
    PropertyInitUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end

