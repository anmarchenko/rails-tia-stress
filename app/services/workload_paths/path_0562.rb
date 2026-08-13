# frozen_string_literal: true

module WorkloadPaths
  class Path0562
    INDEX = 562
    MODEL_OFFSETS = [67, 161, 146, 188, 136].freeze
    SALT = 62050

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
