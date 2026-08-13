# frozen_string_literal: true

module WorkloadPaths
  class Path3114
    INDEX = 3114
    MODEL_OFFSETS = [177, 95, 199, 20, 180, 113, 53, 197, 181, 84, 145, 104].freeze
    SALT = 90389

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
