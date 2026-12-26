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
# package org.allbinary.game.configuration.feature

require "java/lang/Object"
require "java/lang/JavaOverload"
require "java/lang/JavaArithmetic"

module ::Org; module Allbinary; module Game; module Configuration; module Feature

class GameFeatureUtil
    attr_accessor :logUtil, :tsUtil, :enumerationUtil, :ON_GAME_FEATURE_CHANGE, :GAME_FEATURE_CHANGED

    def jfields_org_allbinary_game_configuration_feature_GameFeatureUtil
        @logUtil = ::Org::Allbinary::Logic::Communication::Log::LogUtil.getInstance()
        @tsUtil = ::Org::Allbinary::TsUtil.getInstance()
        @enumerationUtil = ::Org::Allbinary::Util::EnumerationUtil.getInstance()
        @ON_GAME_FEATURE_CHANGE = "onGameFeatureChange"
        @GAME_FEATURE_CHANGED = "Game Feature Changed: "
    end

    def initialize
        jfields_org_allbinary_game_configuration_feature_GameFeatureUtil
    end
    

    def self.getInstance()
        return @@jfields_org_allbinary_game_configuration_feature_GameFeatureUtil_instance
    end
    

    # throws Exception
    def setDefault(choiceGroup)
        stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        _METHOD_NAME = "setDefault"
        _SELECTED_ARRAY_RETURN = "selectedArray_return["
        _SELECTED_SEP = "] = "
        selectedArray_return = (Array.new(choiceGroup.size(), false)).tap { |java_array| java_array.instance_variable_set(:@java_component, :Z) }
        total = choiceGroup.getSelectedFlags(selectedArray_return)
        stringBuffer.append("Multiple Total Choices: ")
        stringBuffer.appendint(total)
        @logUtil.putF(stringBuffer.to_s, self, _METHOD_NAME)
        features = Features.getInstance()
        index = 0
        while index < selectedArray_return.length
            isSelected = selectedArray_return[index]
            stringBuffer.delete(0, stringBuffer.length())
            stringBuffer.append(_SELECTED_ARRAY_RETURN)
            stringBuffer.appendint(index)
            stringBuffer.append(_SELECTED_SEP)
            stringBuffer.appendboolean(isSelected)
            @logUtil.putF(stringBuffer.to_s, self, _METHOD_NAME)
            selectedChoiceLabel = choiceGroup.getString(index)
            gameFeature = Feature.getInstance(selectedChoiceLabel)
            if features.isDefault(gameFeature)
                features.add(gameFeature)
                choiceGroup.setSelectedIndex(index, true)
            else
                features.remove(gameFeature)
                choiceGroup.setSelectedIndex(index, false)
            end
            index += 1
        end
    end
    

    # throws Exception
    def updateMultiple(choiceGroup)
        stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        _METHOD_NAME = "updateMultiple"
        _SELECTED_ARRAY_RETURN = "selectedArray_return["
        _SELECTED_SEP = "] = "
        selectedArray_return = (Array.new(choiceGroup.size(), false)).tap { |java_array| java_array.instance_variable_set(:@java_component, :Z) }
        total = choiceGroup.getSelectedFlags(selectedArray_return)
        stringBuffer.append("Multiple Total Choices: ")
        stringBuffer.appendint(total)
        @logUtil.putF(stringBuffer.to_s, self, _METHOD_NAME)
        features = Features.getInstance()
        index = 0
        while index < selectedArray_return.length
            isSelected = selectedArray_return[index]
            stringBuffer.delete(0, stringBuffer.length())
            stringBuffer.append(_SELECTED_ARRAY_RETURN)
            stringBuffer.appendint(index)
            stringBuffer.append(_SELECTED_SEP)
            stringBuffer.appendboolean(isSelected)
            @logUtil.putF(stringBuffer.to_s, self, _METHOD_NAME)
            selectedChoiceLabel = choiceGroup.getString(index)
            gameFeature = Feature.getInstance(selectedChoiceLabel)
            if !(isSelected) && features.isFeature(gameFeature)
                features.remove(gameFeature)
            elsif isSelected && !(features.isFeature(gameFeature))
                features.add(gameFeature)
            end
            index += 1
        end
    end
    

    # throws Exception
    def updateExclusiveForChoiceGroup(choiceGroup)
        stringBuffer = ::Org::Allbinary::Logic::StringPackage::StringMaker.new()
        _METHOD_NAME = "updateExclusive"
        _SELECTED_ARRAY_RETURN = "selectedArray_return["
        _SELECTED_SEP = "] = "
        selectedArray_return = (Array.new(choiceGroup.size(), false)).tap { |java_array| java_array.instance_variable_set(:@java_component, :Z) }
        total = choiceGroup.getSelectedFlags(selectedArray_return)
        stringBuffer.append("Exclusive Total Choices: 1==")
        stringBuffer.appendint(total)
        @logUtil.putF(stringBuffer.to_s, self, _METHOD_NAME)
        index = 0
        while index < selectedArray_return.length
            isSelected = selectedArray_return[index]
            stringBuffer.delete(0, stringBuffer.length())
            stringBuffer.append(_SELECTED_ARRAY_RETURN)
            stringBuffer.appendint(index)
            stringBuffer.append(_SELECTED_SEP)
            stringBuffer.appendboolean(isSelected)
            @logUtil.putF(stringBuffer.to_s, self, _METHOD_NAME)
            if isSelected
                selectedChoiceLabel = choiceGroup.getString(index)
                self.updateExclusive(selectedChoiceLabel)
            end
            index += 1
        end
    end
    

    def isExclusive(itemLabel)
        enumeration = GameFeatureChoiceGroups.getExclusiveInstance().get().keys()
        name = nil
        while @enumerationUtil.hasMoreElements(enumeration)
            name = @enumerationUtil.nextElement(enumeration)
            if @tsUtil.compareTo(itemLabel, name) == 0
                return true
            end
        end
        return false
    end
    

    # throws Exception
    def updateExclusive(selectedChoiceLabel)
        @logUtil.putF(::Org::Allbinary::Logic::StringPackage::StringMaker.new().append(::Org::Allbinary::StringPackage::CommonLabels.getInstance().ITEM_LABEL).append(selectedChoiceLabel).to_s, self, "updateExclusive")
        gameFeature = Feature.getInstance(selectedChoiceLabel)
        hashtable = GameFeatureChoiceGroups.getExclusiveInstance().get()
        objectArray = ::Org::Allbinary::Util::HashtableUtil.getInstance().getKeysAsArray(hashtable)
        basicArrayList = nil
        anyType = nil
        size = objectArray.length
        index = 0
        while index < size
            anyType = objectArray[index]
            basicArrayList = hashtable.get(anyType)
            self.updateExclusiveList(gameFeature, basicArrayList)
            index += 1
        end
    end
    

    # throws Exception
    def updateExclusiveList(gameFeature, list)
        if list.contains(gameFeature)
            features = Features.getInstance()
            addIndex = list.indexOf(gameFeature)
            size = list.size()
            index = 0
            while index < size
                if addIndex != index
                    features.remove(list.objectArray[index])
                else
                    features.add(list.objectArray[index])
                end
                index += 1
            end
        end
    end

    def self.instance()
        GameFeatureUtil.java_static_fields unless @java_static_fields_started
        return defined?(@@jfields_org_allbinary_game_configuration_feature_GameFeatureUtil_instance) ? @@jfields_org_allbinary_game_configuration_feature_GameFeatureUtil_instance : nil
    end

    def self.instance=(value)
        GameFeatureUtil.java_static_fields unless @java_static_fields_started
        @@jfields_org_allbinary_game_configuration_feature_GameFeatureUtil_instance = value
    end

    def self.java_static_fields
        return if @java_static_fields_started
        @java_static_fields_started = true
        begin
            @@jfields_org_allbinary_game_configuration_feature_GameFeatureUtil_instance = GameFeatureUtil.new()
        rescue StandardError
            @java_static_fields_started = false
            raise
        end
    end

    def self.const_missing(name)
        if [].include?(name)
            GameFeatureUtil.java_static_fields
            return GameFeatureUtil.const_get(name, false) if GameFeatureUtil.const_defined?(name, false)
            return nil
        end
        super
    end
end

module ::JavaRuntime; module Util; autoload :Enumeration, "java/util/Enumeration" unless const_defined?(:Enumeration, false); end; end
module ::Javax; module Microedition; module Lcdui; autoload :ChoiceGroup, "javax/microedition/lcdui/ChoiceGroup" unless const_defined?(:ChoiceGroup, false); end; end; end
module ::Org; module Allbinary; autoload :TsUtil, "org/allbinary/TsUtil" unless const_defined?(:TsUtil, false); end; end
module ::Org; module Allbinary; module Logic; module Communication; module Log; autoload :LogUtil, "org/allbinary/logic/communication/log/LogUtil" unless const_defined?(:LogUtil, false); end; end; end; end; end
module ::Org; module Allbinary; module Logic; module StringPackage; autoload :StringMaker, "org/allbinary/logic/string/StringMaker" unless const_defined?(:StringMaker, false); end; end; end; end
module ::Org; module Allbinary; module StringPackage; autoload :CommonLabels, "org/allbinary/string/CommonLabels" unless const_defined?(:CommonLabels, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :ABHashtable, "org/allbinary/util/ABHashtable" unless const_defined?(:ABHashtable, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :BasicArrayList, "org/allbinary/util/BasicArrayList" unless const_defined?(:BasicArrayList, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :EnumerationUtil, "org/allbinary/util/EnumerationUtil" unless const_defined?(:EnumerationUtil, false); end; end; end
module ::Org; module Allbinary; module Util; autoload :HashtableUtil, "org/allbinary/util/HashtableUtil" unless const_defined?(:HashtableUtil, false); end; end; end
autoload :Feature, "org/allbinary/game/configuration/feature/Feature" unless const_defined?(:Feature, false)
autoload :Features, "org/allbinary/game/configuration/feature/Features" unless const_defined?(:Features, false)
autoload :GameFeatureChoiceGroups, "org/allbinary/game/configuration/feature/GameFeatureChoiceGroups" unless const_defined?(:GameFeatureChoiceGroups, false)

begin
    GameFeatureUtil.java_static_fields
rescue StandardError
    # Like Java the class is initialized again when it is used
end

end; end; end; end; end

