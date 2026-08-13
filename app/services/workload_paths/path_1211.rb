# frozen_string_literal: true

module WorkloadPaths
  class Path1211
    INDEX = 1211
    MODEL_OFFSETS = [135, 163, 104, 10, 195, 146, 173, 70, 148, 138, 37, 162].freeze
    SALT = 23634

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
