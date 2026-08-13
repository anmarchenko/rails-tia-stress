# frozen_string_literal: true

module WorkloadPaths
  class Path0446
    INDEX = 446
    MODEL_OFFSETS = [125, 195, 117, 158, 149, 47, 45, 105, 190, 184].freeze
    SALT = 26575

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
