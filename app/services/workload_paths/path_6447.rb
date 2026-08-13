# frozen_string_literal: true

module WorkloadPaths
  class Path6447
    INDEX = 6447
    MODEL_OFFSETS = [46, 185, 2, 65].freeze
    SALT = 10560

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
