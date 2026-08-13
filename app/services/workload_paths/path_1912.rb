# frozen_string_literal: true

module WorkloadPaths
  class Path1912
    INDEX = 1912
    MODEL_OFFSETS = [106, 171, 98, 28, 111, 117, 93, 159, 194].freeze
    SALT = 87324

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
