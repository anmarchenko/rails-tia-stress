# frozen_string_literal: true

module WorkloadPaths
  class Path0777
    INDEX = 777
    MODEL_OFFSETS = [5, 84, 87, 101, 147, 117, 16, 176, 9].freeze
    SALT = 65549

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
