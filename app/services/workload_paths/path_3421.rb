# frozen_string_literal: true

module WorkloadPaths
  class Path3421
    INDEX = 3421
    MODEL_OFFSETS = [97, 96, 20, 48, 102, 147, 82, 36].freeze
    SALT = 50377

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
