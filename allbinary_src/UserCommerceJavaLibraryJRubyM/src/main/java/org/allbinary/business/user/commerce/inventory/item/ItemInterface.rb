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
# package org.allbinary.business.user.commerce.inventory.item

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"
require "org/allbinary/data/tables/TableMappingInterface"

module ::Org; module Allbinary; module Business; module User; module Commerce; module Inventory; module Item

module ItemInterface
    include ::Org::Allbinary::DataPackage::Tables::TableMappingInterface
    

    def setId(itemId)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setId, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setNumber(number)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setNumber, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setInBaskets(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setInBaskets, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setWeight(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setWeight, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setEnabled(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setEnabled, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setNewOrUsed(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setNewOrUsed, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setSummary(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setSummary, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setDistributor(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setDistributor, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setIdUsedByDistributor(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setIdUsedByDistributor, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setProducedBy(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setProducedBy, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setProductionDate(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setProductionDate, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setStartProductionDate(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setStartProductionDate, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setDescription(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setDescription, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setKeywords(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setKeywords, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setCategory(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setCategory, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setType(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setType, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setSmallImage(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setSmallImage, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setMediumImage(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setMediumImage, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setLargeImage(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setLargeImage, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setTimeEntered(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setTimeEntered, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setLastModified(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setLastModified, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setPrice(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setPrice, 1, -> { [::Org::Allbinary::Business::User::Commerce::Money::Money] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::Org::Allbinary::Business::User::Commerce::Money::Money)) end
    

    def setComment(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setComment, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setCustoms(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setCustoms, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setDownloads(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setDownloads, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setGroups(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setGroups, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setOptions(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setOptions, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setPermissions(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setPermissions, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def setSpecials(value)
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :setSpecials, 1, -> { [nil] } do |java_overload_args| true && (java_overload_args[0].nil? || java_overload_args[0].is_a?(::String)) end
    

    def getId()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getId, 0
    

    def getNumber()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getNumber, 0
    

    def getInBaskets()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getInBaskets, 0
    

    def getWeight()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getWeight, 0
    

    def getEnabled()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getEnabled, 0
    

    def getNewOrUsed()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getNewOrUsed, 0
    

    def getSummary()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getSummary, 0
    

    def getDistributor()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getDistributor, 0
    

    def getIdUsedByDistributor()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getIdUsedByDistributor, 0
    

    def getProducedBy()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getProducedBy, 0
    

    def getProductionDate()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getProductionDate, 0
    

    def getStartProductionDate()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getStartProductionDate, 0
    

    def getDescription()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getDescription, 0
    

    def getKeywords()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getKeywords, 0
    

    def getCategory()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getCategory, 0
    

    def getType()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getType, 0
    

    def getSmallImage()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getSmallImage, 0
    

    def getMediumImage()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getMediumImage, 0
    

    def getLargeImage()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getLargeImage, 0
    

    def getTimeEntered()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getTimeEntered, 0
    

    def getLastModified()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getLastModified, 0
    

    def getPrice()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getPrice, 0
    

    def getComment()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getComment, 0
    

    def getCustoms()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getCustoms, 0
    

    def getDownloads()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getDownloads, 0
    

    def getGroups()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getGroups, 0
    

    def getOptions()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getOptions, 0
    

    def getPermissions()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getPermissions, 0
    

    def getSpecials()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getSpecials, 0
    

    def getTotal()
        return super if defined?(super)
        raise NotImplementedError
    end
    java_overload :getTotal, 0
end

module ::Org; module Allbinary; module Business; module User; module Commerce; module Money; autoload :Money, "org/allbinary/business/user/commerce/money/Money" unless const_defined?(:Money, false); end; end; end; end; end; end

end; end; end; end; end; end; end

