# frozen_string_literal: true

module WorkloadPaths
  class Path5167
    INDEX = 5167
    MODEL_OFFSETS = [84, 156, 196, 76, 137, 15, 166, 59, 118, 62, 61].freeze
    SALT = 50636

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
