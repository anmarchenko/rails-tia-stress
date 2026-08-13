# frozen_string_literal: true

module WorkloadPaths
  class Path1093
    INDEX = 1093
    MODEL_OFFSETS = [11, 183, 175, 97, 92, 143, 50, 109, 21].freeze
    SALT = 99343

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
