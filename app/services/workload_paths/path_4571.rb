# frozen_string_literal: true

module WorkloadPaths
  class Path4571
    INDEX = 4571
    MODEL_OFFSETS = [199, 65, 21, 57, 87, 147, 126, 170].freeze
    SALT = 11387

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
