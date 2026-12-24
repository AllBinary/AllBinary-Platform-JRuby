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
# package org.allbinary.data.tables

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module DataPackage; module Tables

class TableDataFactory
    attr_accessor :INTEGER_MAX_VALUE_STRING, :ZERO_STRING

    def jfields_org_allbinary_data_tables_TableDataFactory
        @INTEGER_MAX_VALUE_STRING = (2147483647).to_s
        @ZERO_STRING = ::Org::Allbinary::StringPackage::CommonPhoneStrings.getInstance().ZERO
    end

    def initialize
        jfields_org_allbinary_data_tables_TableDataFactory
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_data_tables_TableDataFactory_instance
    end

    def self.instance()
        TableDataFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_data_tables_TableDataFactory_instance) ? @@jfields_org_allbinary_data_tables_TableDataFactory_instance : nil
    end

    def self.instance=(value)
        TableDataFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_data_tables_TableDataFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_data_tables_TableDataFactory_instance = TableDataFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            TableDataFactory.java_static_fields
            return TableDataFactory.const_get(name, false) if TableDataFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module StringPackage; autoload :CommonPhoneStrings, "org/allbinary/string/CommonPhoneStrings" unless const_defined?(:CommonPhoneStrings, false); end; end; end

begin
    TableDataFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

