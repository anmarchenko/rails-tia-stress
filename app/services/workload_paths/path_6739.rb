# frozen_string_literal: true

module WorkloadPaths
  class Path6739
    INDEX = 6739
    MODEL_OFFSETS = [138, 69, 32, 10, 120, 193, 133, 126].freeze
    SALT = 75329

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
