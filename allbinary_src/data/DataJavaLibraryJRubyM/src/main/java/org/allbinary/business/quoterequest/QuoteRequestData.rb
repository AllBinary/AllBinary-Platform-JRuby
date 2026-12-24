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
# package org.allbinary.business.quoterequest

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Business; module Quoterequest

class QuoteRequestData
    attr_accessor :ID, :PROJECT_INFO, :CUSTOMER_COMMENTS, :BUDGET, :TIMEFRAME, :COMMENTS

    def jfields_org_allbinary_business_quoterequest_QuoteRequestData
        @ID = "QUOTEREQUEST_ID"
        @PROJECT_INFO = "QUOTEREQUEST_PROJECT_INFO"
        @CUSTOMER_COMMENTS = "QUOTEREQUEST_CUSTOMER_COMMENTS"
        @BUDGET = "QUOTEREQUEST_BUDGET"
        @TIMEFRAME = "QUOTEREQUEST_TIMEFRAME"
        @COMMENTS = "QUOTEREQUEST_COMMENTS"
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_business_quoterequest_QuoteRequestData_instance
    end
    

    def initialize()
        jfields_org_allbinary_business_quoterequest_QuoteRequestData
    end

    def self.instance()
        QuoteRequestData.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_business_quoterequest_QuoteRequestData_instance) ? @@jfields_org_allbinary_business_quoterequest_QuoteRequestData_instance : nil
    end

    def self.instance=(value)
        QuoteRequestData.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_business_quoterequest_QuoteRequestData_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_business_quoterequest_QuoteRequestData_instance = QuoteRequestData.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            QuoteRequestData.java_static_fields
            return QuoteRequestData.const_get(name, false) if QuoteRequestData.const_defined?(name, false)
            return nil
        end
        super
    end
end

begin
    QuoteRequestData.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end

