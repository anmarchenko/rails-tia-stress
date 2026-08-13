# frozen_string_literal: true

module WorkloadPaths
  class Path1594
    INDEX = 1594
    MODEL_OFFSETS = [171, 151, 143, 53, 16, 155, 193, 108, 106, 138].freeze
    SALT = 18862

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
