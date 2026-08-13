# frozen_string_literal: true

module WorkloadPaths
  class Path5965
    INDEX = 5965
    MODEL_OFFSETS = [101, 86, 139, 164, 163, 151, 4, 81, 51, 166].freeze
    SALT = 74490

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
