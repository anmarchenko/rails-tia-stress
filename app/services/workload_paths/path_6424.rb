# frozen_string_literal: true

module WorkloadPaths
  class Path6424
    INDEX = 6424
    MODEL_OFFSETS = [23, 83, 24, 118, 22, 67, 75, 49].freeze
    SALT = 89538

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
