# frozen_string_literal: true

module WorkloadPaths
  class Path0774
    INDEX = 774
    MODEL_OFFSETS = [185, 198, 13, 147, 186, 141, 173].freeze
    SALT = 41421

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
