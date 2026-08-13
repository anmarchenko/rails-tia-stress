# frozen_string_literal: true

module WorkloadPaths
  class Path4899
    INDEX = 4899
    MODEL_OFFSETS = [87, 191, 163, 113, 145, 98, 37, 92, 33].freeze
    SALT = 73574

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
