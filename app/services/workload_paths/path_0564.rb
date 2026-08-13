# frozen_string_literal: true

module WorkloadPaths
  class Path0564
    INDEX = 564
    MODEL_OFFSETS = [173, 182, 163].freeze
    SALT = 74627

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
