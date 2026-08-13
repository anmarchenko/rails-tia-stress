# frozen_string_literal: true

module WorkloadPaths
  class Path6556
    INDEX = 6556
    MODEL_OFFSETS = [130, 27, 42, 145, 16, 39, 29, 61, 178, 155].freeze
    SALT = 14398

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
