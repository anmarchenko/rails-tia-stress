# frozen_string_literal: true

module WorkloadPaths
  class Path6148
    INDEX = 6148
    MODEL_OFFSETS = [152, 151, 82, 58, 110, 106, 116, 176, 33, 147].freeze
    SALT = 25862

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
