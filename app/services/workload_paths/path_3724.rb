# frozen_string_literal: true

module WorkloadPaths
  class Path3724
    INDEX = 3724
    MODEL_OFFSETS = [123, 76, 101, 174, 3, 80, 163, 191, 118].freeze
    SALT = 30164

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
