# frozen_string_literal: true

module WorkloadPaths
  class Path1508
    INDEX = 1508
    MODEL_OFFSETS = [114, 120, 97, 107, 148, 178].freeze
    SALT = 58595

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
