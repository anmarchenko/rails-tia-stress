# frozen_string_literal: true

module WorkloadPaths
  class Path0821
    INDEX = 821
    MODEL_OFFSETS = [195, 20, 4, 193, 163].freeze
    SALT = 53785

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
