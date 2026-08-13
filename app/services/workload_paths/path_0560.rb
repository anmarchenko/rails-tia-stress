# frozen_string_literal: true

module WorkloadPaths
  class Path0560
    INDEX = 560
    MODEL_OFFSETS = [93, 163, 196, 154, 192, 159, 104].freeze
    SALT = 42278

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
