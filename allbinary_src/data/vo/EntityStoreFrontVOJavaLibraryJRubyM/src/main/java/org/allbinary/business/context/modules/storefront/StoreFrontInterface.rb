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
# package org.allbinary.business.context.modules.storefront

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/data/tables/TableMappingInterface"

module ::Org; module Allbinary; module Business; module Context; module Modules; module Storefront

module StoreFrontInterface
    include ::Org::Allbinary::DataPackage::Tables::TableMappingInterface
    

    def isNameValid()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :isNameValid, 0
    

    def isValid()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :isValid, 0
    

    def nameValidationInfo()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :nameValidationInfo, 0
    

    def validationInfo()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :validationInfo, 0
    

    def getTestHtmlPath()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getTestHtmlPath, 0
    

    def getCurrentHostName()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getCurrentHostName, 0
    

    def getCurrentHostNamePath()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getCurrentHostNamePath, 0
    

    def getCurrentHomeHostName()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getCurrentHomeHostName, 0
    

    def getCurrentHomeHostNamePath()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getCurrentHomeHostNamePath, 0
    

    def getName()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getName, 0
    

    def getBasketName()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getBasketName, 0
    

    def getHomeHostName()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getHomeHostName, 0
    

    def getHomeHostNamePath()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getHomeHostNamePath, 0
    

    def getHostName()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getHostName, 0
    

    def getHostNamePath()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getHostNamePath, 0
    

    def getTestHomeHostName()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getTestHomeHostName, 0
    

    def getTestHomeHostNamePath()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getTestHomeHostNamePath, 0
    

    def getTestHostName()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getTestHostName, 0
    

    def getTestHostNamePath()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getTestHostNamePath, 0
    

    def getStaticPath()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getStaticPath, 0
    

    def getCategoryPath()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getCategoryPath, 0
    

    # throws Exception
    def getSubStores()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getSubStores, 0
    

    def getTagLocation()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getTagLocation, 0
    

    def getPackageLocation()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getPackageLocation, 0
    

    def getInventoryControl()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getInventoryControl, 0
    

    def getContextConfigurationInterface()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getContextConfigurationInterface, 0
    

    def setContextConfigurationInterface(contextConfigurationInterface)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setContextConfigurationInterface, 1, -> { [::Org::Allbinary::Business::Context::Configuration::ContextConfigurationInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Business::Context::Configuration::ContextConfigurationInterface)) end
    

    def getFtp()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getFtp, 0
    

    def getFtpPath()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getFtpPath, 0
    

    def getFtpUserName()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getFtpUserName, 0
    

    def getFtpPassword()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getFtpPassword, 0
    

    def getTestFtp()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getTestFtp, 0
    

    def getTestFtpPath()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getTestFtpPath, 0
    

    def getTestFtpUserName()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getTestFtpUserName, 0
    

    def getTestFtpPassword()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getTestFtpPassword, 0
    

    def getTimeCreated()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getTimeCreated, 0
    

    def getLastModified()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getLastModified, 0
    

    def setName(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setName, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setBasketName(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setBasketName, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setHomeHostName(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setHomeHostName, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    # throws Exception
    def setHomeHostNamePath(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setHomeHostNamePath, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setHostName(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setHostName, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    # throws Exception
    def setHostNamePath(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setHostNamePath, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setTestHomeHostName(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setTestHomeHostName, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    # throws Exception
    def setTestHomeHostNamePath(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setTestHomeHostNamePath, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setTestHostName(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setTestHostName, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    # throws Exception
    def setTestHostNamePath(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setTestHostNamePath, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    # throws Exception
    def setImagePath(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setImagePath, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    # throws Exception
    def setStaticPath(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setStaticPath, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    # throws Exception
    def setCategoryPath(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setCategoryPath, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setPackageLocation(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setPackageLocation, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setInventoryControl(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setInventoryControl, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setFtp(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setFtp, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    # throws Exception
    def setFtpPath(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setFtpPath, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setFtpUserName(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setFtpUserName, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setFtpPassword(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setFtpPassword, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setTestFtp(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setTestFtp, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    # throws Exception
    def setTestFtpPath(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setTestFtpPath, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setTestFtpUserName(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setTestFtpUserName, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setTestFtpPassword(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setTestFtpPassword, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setTimeCreated(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setTimeCreated, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setLastModified(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setLastModified, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    # throws Exception
    def install(current, total)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :install, 2, -> { [nil, nil] } do |java_overload_args| true && java_overload_args[0].is_a?(::Integer) && java_overload_args[1].is_a?(::Integer) end
end

module ::Org; module Allbinary; module Business; module Context; module Configuration; autoload :ContextConfigurationInterface, "org/allbinary/business/context/configuration/ContextConfigurationInterface" unless const_defined?(:ContextConfigurationInterface, false); end; end; end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end

end; end; end; end; end; end

