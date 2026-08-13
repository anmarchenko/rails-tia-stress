# frozen_string_literal: true

module WorkloadPaths
  class Path6118
    INDEX = 6118
    MODEL_OFFSETS = [169, 64, 56, 94, 117, 1, 163].freeze
    SALT = 58355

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
