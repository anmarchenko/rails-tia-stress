# frozen_string_literal: true

module WorkloadPaths
  class Path0827
    INDEX = 827
    MODEL_OFFSETS = [142, 96, 105, 26].freeze
    SALT = 32869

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
