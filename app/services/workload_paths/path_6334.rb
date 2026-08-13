# frozen_string_literal: true

module WorkloadPaths
  class Path6334
    INDEX = 6334
    MODEL_OFFSETS = [99, 158, 77, 72, 151, 126, 62, 133].freeze
    SALT = 72200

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
