# frozen_string_literal: true

module WorkloadPaths
  class Path1266
    INDEX = 1266
    MODEL_OFFSETS = [24, 159, 196, 65, 128, 91, 173].freeze
    SALT = 11087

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
