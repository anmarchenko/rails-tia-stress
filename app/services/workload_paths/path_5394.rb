# frozen_string_literal: true

module WorkloadPaths
  class Path5394
    INDEX = 5394
    MODEL_OFFSETS = [79, 193, 113, 180, 197, 195].freeze
    SALT = 25817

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
