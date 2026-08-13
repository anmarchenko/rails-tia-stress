# frozen_string_literal: true

module WorkloadPaths
  class Path0087
    INDEX = 87
    MODEL_OFFSETS = [157, 140, 124, 129, 9, 54, 188, 146, 86, 97, 133, 154].freeze
    SALT = 11939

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
