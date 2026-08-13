# frozen_string_literal: true

module WorkloadPaths
  class Path3749
    INDEX = 3749
    MODEL_OFFSETS = [115, 181, 2, 167, 148, 117, 36, 114, 174, 189, 180, 156].freeze
    SALT = 59952

    def self.call(records_by_model, seed)
      score = MODEL_OFFSETS.sum do |model_offset|
        candidates = records_by_model.fetch(model_offset)
        record = candidates[(seed + SALT + model_offset) % candidates.length]
        record.sequence + record.name.length + record.category.length
      end
      score + (seed * INDEX + SALT) % 997
    end

  end
end
