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
# package org.allbinary.business.user

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/data/tables/TableMappingInterface"
require "org/allbinary/logic/control/validate/ValidationInterface"

module ::Org; module Allbinary; module Business; module User

module UserInterface
    include ::Org::Allbinary::DataPackage::Tables::TableMappingInterface
    include ::Org::Allbinary::Logic::ControlPackage::Validate::ValidationInterface
    

    def setUserName(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setUserName, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setPrefixName(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setPrefixName, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setFirstName(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setFirstName, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setLastName(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setLastName, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setMiddleName(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setMiddleName, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setSuffixName(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setSuffixName, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setCompany(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setCompany, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setPositionAtCompany(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setPositionAtCompany, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setMainEmail(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setMainEmail, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setSecondaryEmail(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setSecondaryEmail, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setHomePhone(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setHomePhone, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setCellPhone(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setCellPhone, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setWorkPhone(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setWorkPhone, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setOtherContact(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setOtherContact, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setElectronicContact(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setElectronicContact, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setFax(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setFax, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setRole(aRole)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setRole, 1, -> { [::Org::Allbinary::Business::User::Role::UserRole] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Business::User::Role::UserRole)) end
    

    def setEncryption(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setEncryption, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setSecret(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setSecret, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setPassword(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setPassword, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setPermissions(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setPermissions, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def enable()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :enable, 0
    

    def setEnable(enable)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setEnable, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def getUserName()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getUserName, 0
    

    def getPrefixName()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getPrefixName, 0
    

    def getFirstName()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getFirstName, 0
    

    def getLastName()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getLastName, 0
    

    def getMiddleName()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getMiddleName, 0
    

    def getSuffixName()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getSuffixName, 0
    

    def getCompany()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getCompany, 0
    

    def getPositionAtCompany()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getPositionAtCompany, 0
    

    def getMainEmail()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getMainEmail, 0
    

    def getSecondaryEmail()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getSecondaryEmail, 0
    

    def getHomePhone()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getHomePhone, 0
    

    def getCellPhone()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getCellPhone, 0
    

    def getWorkPhone()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getWorkPhone, 0
    

    def getOtherContact()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getOtherContact, 0
    

    def getElectronicContact()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getElectronicContact, 0
    

    def getFax()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getFax, 0
    

    def getRole()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getRole, 0
    

    def getEncryption()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getEncryption, 0
    

    def getSecret()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getSecret, 0
    

    def getPassword()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getPassword, 0
    

    def getPermissions()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getPermissions, 0
    

    def getUserConfigurationInterface()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getUserConfigurationInterface, 0
    

    def setUserConfigurationInterface(userConfigurationInterface)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setUserConfigurationInterface, 1, -> { [::Org::Allbinary::Business::User::Modules::Configuration::UserConfigurationInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Business::User::Modules::Configuration::UserConfigurationInterface)) end
    

    def toPasswordHashMap()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :toPasswordHashMap, 0
    

    def validateSession(weblisketSession)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :validateSession, 1, -> { [::Org::Allbinary::Logic::Communication::Http::Request::Session::WeblisketSessionInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::Communication::Http::Request::Session::WeblisketSessionInterface)) end
    

    def updateSession(weblisketSession)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :updateSession, 1, -> { [::Org::Allbinary::Logic::Communication::Http::Request::Session::WeblisketSessionInterface] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Logic::Communication::Http::Request::Session::WeblisketSessionInterface)) end
    

    def isSessionValid()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :isSessionValid, 0
end

module ::JavaRuntime; module Util; autoload :HashMap, "java/util/HashMap" unless const_defined?(:HashMap, false); end; end
module ::Org; module Allbinary; module Business; module User; module Modules; module Configuration; autoload :UserConfigurationInterface, "org/allbinary/business/user/modules/configuration/UserConfigurationInterface" unless const_defined?(:UserConfigurationInterface, false); end; end; end; end; end; end
module ::Org; module Allbinary; module Business; module User; module Role; autoload :UserRole, "org/allbinary/business/user/role/UserRole" unless const_defined?(:UserRole, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module Communication; module Http; module Request; module Session; autoload :WeblisketSessionInterface, "org/allbinary/logic/communication/http/request/session/WeblisketSessionInterface" unless const_defined?(:WeblisketSessionInterface, false); end; end; end; end; end; end; end

end; end; end; end

