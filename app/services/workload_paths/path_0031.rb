# frozen_string_literal: true

module WorkloadPaths
  class Path0031
    INDEX = 31
    MODEL_OFFSETS = [190, 92, 134, 169, 97, 43, 30, 167].freeze
    SALT = 41167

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
