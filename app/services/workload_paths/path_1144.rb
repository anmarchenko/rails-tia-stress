# frozen_string_literal: true

module WorkloadPaths
  class Path1144
    INDEX = 1144
    MODEL_OFFSETS = [180, 143, 154, 109, 96].freeze
    SALT = 62614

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
