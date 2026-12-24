# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.logic.communication.log.config.type

require "java/lang/Object"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Logic; module Communication; module Log; module Config; module Type

class LogConfigTypeFactory
    attr_accessor :NO_DESCRIPTION, :AUTHENTICATION, :AUTHENTICATIONERROR, :CATEGORY, :CATEGORYERROR, :CRYPT, :CRYPTERROR, :EMAILLOGGING, :EMAILLOGGINGERROR, :ENTITYFACTORYERROR, :NETBEANS_MODULE, :NETBEANS_MODULE_ERROR, :FACTORYERROR, :FILE, :FILEERROR, :HTTP, :HTTPERROR, :HTTPREQUEST, :HTTPREQUESTERROR, :IDLOGGING, :JSPEXTRAOUTPUT, :JSPTAGEXTRAOUTPUT, :JSPTAG, :JSPTAGERROR, :LICENSING, :LICENSINGERROR, :LOADER, :LOADERERROR, :OS, :OSERROR, :PAYMENT, :PAYMENTERROR, :PRELOADER, :PRELOADERERROR, :PRODUCTSEARCHLOGGING, :PRODUCTSEARCHLOGGINGERROR, :SERVLET, :SERVLETERROR, :SHIPPINGERROR, :SQLLOGGINGERROR, :SQLLOGGING, :SQLTAGS, :SQLTAGSERROR, :STYLE, :STYLEERROR, :TAGHELPER, :TAGHELPERERROR, :TAGHELPERFACTORY, :TAGHELPERFACTORYERROR, :TAX, :TAXERROR, :VALIDATION, :VALIDATIONERROR, :VIEW, :VIEWERROR, :VIEWFACTORYERROR, :WORKFLOW, :WORKFLOWERROR, :XMLLOGGING, :XMLLOGGINGERROR, :XSLLOGGING, :XSLLOGGINGERROR, :REPLACE, :REPLACE_INFO, :REPLACEERROR, :SQLLOGGINGPOOL, :SQLLOGGINGPOOLERROR, :STATICPAGEGENERATIONLOGGING, :STATICPAGEGENERATIONLOGGINGERROR

    def jfields_org_allbinary_logic_communication_log_config_type_LogConfigTypeFactory
        @NO_DESCRIPTION = "No Description"
        @AUTHENTICATION = LogConfigType.new("Authentication", @NO_DESCRIPTION)
        @AUTHENTICATIONERROR = LogConfigType.new("Authentication Error", @NO_DESCRIPTION)
        @CATEGORY = LogConfigType.new("Category", @NO_DESCRIPTION)
        @CATEGORYERROR = LogConfigType.new("Category Error", @NO_DESCRIPTION)
        @CRYPT = LogConfigType.new("Crypt", @NO_DESCRIPTION)
        @CRYPTERROR = LogConfigType.new("Crypt Error", @NO_DESCRIPTION)
        @EMAILLOGGING = LogConfigType.new("Email", @NO_DESCRIPTION)
        @EMAILLOGGINGERROR = LogConfigType.new("Email Error", @NO_DESCRIPTION)
        @ENTITYFACTORYERROR = LogConfigType.new("Entity Factory Error", @NO_DESCRIPTION)
        @NETBEANS_MODULE = LogConfigType.new("NetBeans Module", @NO_DESCRIPTION)
        @NETBEANS_MODULE_ERROR = LogConfigType.new("NetBeans Module Error", @NO_DESCRIPTION)
        @FACTORYERROR = LogConfigType.new("General Factory Error", @NO_DESCRIPTION)
        @FILE = LogConfigType.new("File", @NO_DESCRIPTION)
        @FILEERROR = LogConfigType.new("File Error", @NO_DESCRIPTION)
        @HTTP = LogConfigType.new("HTTP", @NO_DESCRIPTION)
        @HTTPERROR = LogConfigType.new("HTTP Error", @NO_DESCRIPTION)
        @HTTPREQUEST = LogConfigType.new("Http Request", @NO_DESCRIPTION)
        @HTTPREQUESTERROR = LogConfigType.new("Http Request Error", @NO_DESCRIPTION)
        @IDLOGGING = LogConfigType.new("ID Logging", @NO_DESCRIPTION)
        @JSPEXTRAOUTPUT = LogConfigType.new("JSP Extra Output", @NO_DESCRIPTION)
        @JSPTAGEXTRAOUTPUT = LogConfigType.new("JSP Tag Extra Output", @NO_DESCRIPTION)
        @JSPTAG = LogConfigType.new("JSP Tag", @NO_DESCRIPTION)
        @JSPTAGERROR = LogConfigType.new("JSP Tag Error", @NO_DESCRIPTION)
        @LICENSING = LogConfigType.new("Licensing", @NO_DESCRIPTION)
        @LICENSINGERROR = LogConfigType.new("Licensing Error", @NO_DESCRIPTION)
        @LOADER = LogConfigType.new("Loader", @NO_DESCRIPTION)
        @LOADERERROR = LogConfigType.new("Loader Error", @NO_DESCRIPTION)
        @OS = LogConfigType.new("OS", @NO_DESCRIPTION)
        @OSERROR = LogConfigType.new("OS Error", @NO_DESCRIPTION)
        @PAYMENT = LogConfigType.new("Payment", @NO_DESCRIPTION)
        @PAYMENTERROR = LogConfigType.new("Payment Error", @NO_DESCRIPTION)
        @PRELOADER = LogConfigType.new("PreLoader", @NO_DESCRIPTION)
        @PRELOADERERROR = LogConfigType.new("PreLoader Error", @NO_DESCRIPTION)
        @PRODUCTSEARCHLOGGING = LogConfigType.new("Product Search Logging", @NO_DESCRIPTION)
        @PRODUCTSEARCHLOGGINGERROR = LogConfigType.new("Product Search Logging Error", @NO_DESCRIPTION)
        @SERVLET = LogConfigType.new("Servlet", @NO_DESCRIPTION)
        @SERVLETERROR = LogConfigType.new("Servlet Error", @NO_DESCRIPTION)
        @SHIPPINGERROR = LogConfigType.new("Shipping Error", @NO_DESCRIPTION)
        @SQLLOGGINGERROR = LogConfigType.new("SQL Error", @NO_DESCRIPTION)
        @SQLLOGGING = LogConfigType.new("SQL Logging", @NO_DESCRIPTION)
        @SQLTAGS = LogConfigType.new("SQL Tag Logging", @NO_DESCRIPTION)
        @SQLTAGSERROR = LogConfigType.new("SQL Tag Error", @NO_DESCRIPTION)
        @STYLE = LogConfigType.new("Style", @NO_DESCRIPTION)
        @STYLEERROR = LogConfigType.new("Style Error", @NO_DESCRIPTION)
        @TAGHELPER = LogConfigType.new("Tag Helper", @NO_DESCRIPTION)
        @TAGHELPERERROR = LogConfigType.new("Tag Helper Error", @NO_DESCRIPTION)
        @TAGHELPERFACTORY = LogConfigType.new("Tag Helper Factory", @NO_DESCRIPTION)
        @TAGHELPERFACTORYERROR = LogConfigType.new("Tag Helper Factory Error", @NO_DESCRIPTION)
        @TAX = LogConfigType.new("Tax", @NO_DESCRIPTION)
        @TAXERROR = LogConfigType.new("Tax Error", @NO_DESCRIPTION)
        @VALIDATION = LogConfigType.new("Validation", @NO_DESCRIPTION)
        @VALIDATIONERROR = LogConfigType.new("Validation Error", @NO_DESCRIPTION)
        @VIEW = LogConfigType.new("View", @NO_DESCRIPTION)
        @VIEWERROR = LogConfigType.new("View Error", @NO_DESCRIPTION)
        @VIEWFACTORYERROR = LogConfigType.new("View Factory Error", @NO_DESCRIPTION)
        @WORKFLOW = LogConfigType.new("Workflow", @NO_DESCRIPTION)
        @WORKFLOWERROR = LogConfigType.new("Workflow Error", @NO_DESCRIPTION)
        @XMLLOGGING = LogConfigType.new("XML Logging", @NO_DESCRIPTION)
        @XMLLOGGINGERROR = LogConfigType.new("XML Logging Error", @NO_DESCRIPTION)
        @XSLLOGGING = LogConfigType.new("XSL Logging", @NO_DESCRIPTION)
        @XSLLOGGINGERROR = LogConfigType.new("XSL Logging Error", @NO_DESCRIPTION)
        @REPLACE = LogConfigType.new("Replace", @NO_DESCRIPTION)
        @REPLACE_INFO = LogConfigType.new("Replace Info", @NO_DESCRIPTION)
        @REPLACEERROR = LogConfigType.new("Replace Error", @NO_DESCRIPTION)
        @SQLLOGGINGPOOL = LogConfigType.new("SQL Pool", @NO_DESCRIPTION)
        @SQLLOGGINGPOOLERROR = LogConfigType.new("SQL Pool Error", @NO_DESCRIPTION)
        @STATICPAGEGENERATIONLOGGING = LogConfigType.new("Static Page Generation Logging", @NO_DESCRIPTION)
        @STATICPAGEGENERATIONLOGGINGERROR = LogConfigType.new("Static Page Generation Logging Error", @NO_DESCRIPTION)
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_logic_communication_log_config_type_LogConfigTypeFactory_instance
    end
    

    def initialize()
        jfields_org_allbinary_logic_communication_log_config_type_LogConfigTypeFactory
        ::Org::Allbinary::Logic::Communication::Log::PreLogUtil.put("FreeBlisket", self, ::Org::Allbinary::StringPackage::CommonStrings.getInstance().CONSTRUCTOR)
    end

    def self.instance()
        LogConfigTypeFactory.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_logic_communication_log_config_type_LogConfigTypeFactory_instance) ? @@jfields_org_allbinary_logic_communication_log_config_type_LogConfigTypeFactory_instance : nil
    end

    def self.instance=(value)
        LogConfigTypeFactory.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_logic_communication_log_config_type_LogConfigTypeFactory_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_logic_communication_log_config_type_LogConfigTypeFactory_instance = LogConfigTypeFactory.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            LogConfigTypeFactory.java_static_fields
            return LogConfigTypeFactory.const_get(name, false) if LogConfigTypeFactory.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :PreLogUtil, "org/allbinary/logic/communication/log/PreLogUtil" unless const_defined?(:PreLogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonStrings, "org/allbinary/string/CommonStrings" unless const_defined?(:CommonStrings, false); end; end; end
autoload :LogConfigType, "org/allbinary/logic/communication/log/config/type/LogConfigType" unless const_defined?(:LogConfigType, false)

begin
    LogConfigTypeFactory.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end; end; end

