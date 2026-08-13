# frozen_string_literal: true

module WorkloadPaths
  class Path1194
    INDEX = 1194
    MODEL_OFFSETS = [97, 193, 197, 53, 196, 181, 153, 91, 13].freeze
    SALT = 59530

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
