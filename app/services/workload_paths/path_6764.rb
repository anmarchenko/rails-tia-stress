# frozen_string_literal: true

module WorkloadPaths
  class Path6764
    INDEX = 6764
    MODEL_OFFSETS = [0, 14, 99, 28, 163, 159].freeze
    SALT = 42255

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
